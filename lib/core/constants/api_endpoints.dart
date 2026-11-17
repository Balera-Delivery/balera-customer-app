import 'dart:io' show Platform;
import 'package:flutter/foundation.dart' show kIsWeb;

class ApiEndpoints {
  // Optional runtime override (e.g. set by the localhost fallback in ApiInterceptor)
  static String? customBaseUrl;

  // Build-time server address. There is no production backend yet, so every build
  // (debug AND release) uses the local backend unless this is passed:
  //   flutter run   --dart-define=API_BASE_URL=http://192.168.1.50:5000
  //   flutter build appbundle --dart-define=API_BASE_URL=https://<production-server>
  // TODO(before Play Store release): always build with API_BASE_URL set to the
  // production backend, otherwise the published app will try to reach localhost.
  static const String _envBaseUrl = String.fromEnvironment('API_BASE_URL');

  // Resolution order:
  // 1. customBaseUrl (runtime override)
  // 2. --dart-define=API_BASE_URL
  // 3. Local backend:
  //    - Physical Android device via USB: http://127.0.0.1:5000 (after `adb reverse tcp:5000 tcp:5000`)
  //    - Android emulator: works with both 127.0.0.1 (via adb reverse) and 10.0.2.2
  //    - Windows / macOS / Linux / Web: http://localhost:5000
  static String get baseUrl {
    if (customBaseUrl != null) return customBaseUrl!;
    if (_envBaseUrl.isNotEmpty) return _envBaseUrl;
    if (kIsWeb) return 'http://localhost:5000';
    try {
      if (Platform.isAndroid) return 'http://127.0.0.1:5000';
    } catch (_) {}
    return 'http://localhost:5000';
  }

  // Auth Endpoints (/api/v1/auth)
  static const String register = '/api/v1/auth/register';
  static const String login = '/api/v1/auth/login';
  static const String me = '/api/v1/auth/me';
  static const String changePassword = '/api/v1/auth/change-password';
  static const String deleteAccount = '/api/v1/auth/account/delete';
  static const String fcmToken = '/api/v1/auth/fcm-token';
  static const String logout = '/api/v1/auth/logout';

  // Customer Deliveries & Profile (/api/v1/customer)
  static const String customerDeliveries = '/api/v1/customer/deliveries';
  static const String checkoutQuote = '/api/v1/customer/quote';
  static const String customerProfile = '/api/v1/customer/profile';
  static const String customerNotifications = '/api/v1/customer/notifications';

  // General Notification Endpoints (/api/v1/notifications)
  static const String notifications = '/api/v1/notifications';
  static const String markAllNotificationsRead = '/api/v1/notifications/read-all';

  // Restaurant & Food Menu Endpoints (/api/v1/restaurants, /api/v1/foods)
  static const String restaurants = '/api/v1/restaurants';
  static String restaurantDetails(String id) => '/api/v1/restaurants/$id';
  static const String foods = '/api/v1/foods';
  static const String customerFoodOrders = '/api/v1/customer/orders';
  static String customerFoodOrderDetails(String id) => '/api/v1/customer/orders/$id';

  // Promotions & Discounts (/api/v1/promotions)
  static const String validatePromotion = '/api/v1/promotions/validate';
  static const String promotions = '/api/v1/promotions';
}

