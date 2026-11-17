import 'dart:async';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:provider/provider.dart';
import '../providers/delivery_provider.dart';
import '../providers/notification_provider.dart';
import '../views/delivery/delivery_tracking_screen.dart';
import 'auth_service.dart';
import 'storage_service.dart';

/// Push received while the app is in the background or closed. The backend sends data-only
/// messages, so the app builds the notification itself (with the Balera logo).
/// Must be a top-level function; it runs in a separate background isolate.
@pragma('vm:entry-point')
Future<void> firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  await BrandedNotifications.init();
  await BrandedNotifications.showFromMessage(message);
}

/// Shows notifications with the Balera branding:
/// - small status-bar icon: one-color delivery truck (Android requires a silhouette icon);
/// - large picture: the full-color Balera Delivery logo;
/// - "Order updates" channel with high importance, so updates pop up at the top of the screen.
class BrandedNotifications {
  static final FlutterLocalNotificationsPlugin _plugin = FlutterLocalNotificationsPlugin();
  static bool _ready = false;

  static const AndroidNotificationChannel _channel = AndroidNotificationChannel(
    'balera_order_updates',
    'Order updates',
    description: 'Rider assignment, pickup, arrival and delivery updates for your orders',
    importance: Importance.high,
  );

  /// Called when the user taps a notification while the app process is running.
  static void Function(String? deliveryId)? onTap;

  static Future<void> init() async {
    if (_ready || kIsWeb) return;
    await _plugin.initialize(
      settings: const InitializationSettings(
        android: AndroidInitializationSettings('ic_stat_notification'),
      ),
      onDidReceiveNotificationResponse: (response) => onTap?.call(response.payload),
    );
    await _plugin
        .resolvePlatformSpecificImplementation<AndroidFlutterLocalNotificationsPlugin>()
        ?.createNotificationChannel(_channel);
    _ready = true;
  }

  /// Delivery ID of the notification that launched the app (tapped while the app was closed).
  static Future<String?> launchDeliveryId() async {
    if (kIsWeb) return null;
    final details = await _plugin.getNotificationAppLaunchDetails();
    if (details?.didNotificationLaunchApp ?? false) {
      return details?.notificationResponse?.payload;
    }
    return null;
  }

  static Future<void> showFromMessage(RemoteMessage message) async {
    if (!_ready) return;
    // Data-only messages carry title/body in data; older notification messages in `notification`.
    final title = message.data['title'] ?? message.notification?.title ?? '';
    final body = message.data['body'] ?? message.notification?.body ?? '';
    if (title.isEmpty && body.isEmpty) return;
    final deliveryId = message.data['deliveryId'];

    await _plugin.show(
      id: DateTime.now().millisecondsSinceEpoch.remainder(1 << 31),
      title: title,
      body: body,
      payload: (deliveryId is String && deliveryId.isNotEmpty) ? deliveryId : null,
      notificationDetails: NotificationDetails(
        android: AndroidNotificationDetails(
          _channel.id,
          _channel.name,
          channelDescription: _channel.description,
          importance: Importance.high,
          priority: Priority.high,
          icon: 'ic_stat_notification',
          largeIcon: const DrawableResourceAndroidBitmap('ic_notification_logo'),
          color: const Color(0xFF0062FF),
          styleInformation: BigTextStyleInformation(body),
        ),
      ),
    );
  }
}

/// Push notifications via Firebase Cloud Messaging (FCM).
///
/// - Registers this phone's push token with the backend after login (and when it changes).
/// - Every update is shown as a branded notification (Balera logo), also while the app is open,
///   and the app's orders/notifications refresh immediately.
/// - Tapping a notification opens that order's tracking screen.
///
/// Safe by design: if Firebase isn't configured (e.g. web, or google-services.json missing),
/// every method quietly does nothing and the app works without push.
class PushNotificationService {
  static final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();
  static final GlobalKey<ScaffoldMessengerState> messengerKey = GlobalKey<ScaffoldMessengerState>();

  static bool _available = false;
  static bool _listening = false;
  static StreamSubscription<String>? _tokenRefreshSub;

  /// Call once in main() before runApp.
  static Future<void> initialize() async {
    if (kIsWeb) return; // Web push is not configured for this app
    try {
      await Firebase.initializeApp();
      FirebaseMessaging.onBackgroundMessage(firebaseMessagingBackgroundHandler);
      await BrandedNotifications.init();
      BrandedNotifications.onTap = _openDeliveryById;
      _available = true;
    } catch (e) {
      _available = false;
      debugPrint('[Push] Firebase not available: $e');
    }
  }

  /// Asks for notification permission (Android 13+ shows a system prompt), then sends this
  /// phone's push token to the backend. Call after login/registration and on app start when
  /// the user is already logged in.
  static Future<void> registerDevice(AuthService authService) async {
    if (!_available) return;
    final token = StorageService.getToken();
    if (token == null || token.isEmpty) return; // only for logged-in customers

    try {
      final messaging = FirebaseMessaging.instance;
      final settings = await messaging.requestPermission(alert: true, badge: true, sound: true);
      if (settings.authorizationStatus == AuthorizationStatus.denied) return;

      final fcmToken = await messaging.getToken();
      if (fcmToken != null && fcmToken.isNotEmpty) {
        await authService.updateFcmToken(fcmToken);
      }

      _tokenRefreshSub ??= messaging.onTokenRefresh.listen((newToken) {
        final loggedIn = StorageService.getToken()?.isNotEmpty ?? false;
        if (loggedIn) authService.updateFcmToken(newToken);
      });

      _startListening();
    } catch (e) {
      debugPrint('[Push] Could not register device: $e');
    }
  }

  static void _startListening() {
    if (_listening) return;
    _listening = true;

    // App open: show the same branded notification (pops up at the top) and refresh data.
    FirebaseMessaging.onMessage.listen((message) {
      _refreshData();
      BrandedNotifications.showFromMessage(message);
    });

    // Older-style notification messages tapped while the app was in the background
    FirebaseMessaging.onMessageOpenedApp.listen((m) => _openDeliveryById(m.data['deliveryId']));

    // App launched by tapping a notification while it was closed
    Future.delayed(const Duration(milliseconds: 600), () async {
      final fromLocal = await BrandedNotifications.launchDeliveryId();
      final fromFcm = (await FirebaseMessaging.instance.getInitialMessage())?.data['deliveryId'];
      _openDeliveryById(fromLocal ?? fromFcm);
    });
  }

  static void _refreshData() {
    final context = navigatorKey.currentContext;
    if (context == null) return;
    context.read<DeliveryProvider>().fetchDeliveries(silent: true);
    context.read<NotificationProvider>().fetchNotifications();
  }

  static void _openDeliveryById(String? deliveryId) {
    _refreshData();
    final navigator = navigatorKey.currentState;
    final loggedIn = StorageService.getToken()?.isNotEmpty ?? false;
    if (deliveryId == null || deliveryId.isEmpty || navigator == null || !loggedIn) return;
    navigator.push(
      MaterialPageRoute(builder: (_) => DeliveryTrackingScreen(deliveryId: deliveryId)),
    );
  }
}
