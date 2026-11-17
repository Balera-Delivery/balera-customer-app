import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:balera_customer_app/core/localization/app_localizations.dart';
import 'package:balera_customer_app/core/localization/fallback_localizations_delegates.dart';
import 'package:balera_customer_app/core/theme/app_theme.dart';
import 'package:balera_customer_app/providers/auth_provider.dart';
import 'package:balera_customer_app/providers/delivery_provider.dart';
import 'package:balera_customer_app/providers/language_provider.dart';
import 'package:balera_customer_app/providers/location_provider.dart';
import 'package:balera_customer_app/providers/notification_provider.dart';
import 'package:balera_customer_app/providers/restaurant_provider.dart';
import 'package:balera_customer_app/services/storage_service.dart';
import 'package:balera_customer_app/views/delivery/create_delivery_screen.dart';

/// Step 1 of Request delivery: Food/Package switch, restaurant row, a horizontal menu where
/// "Add" turns into a − qty + stepper, "Your order" and the cart summary in the bottom bar.
/// Set SCREENSHOT_DIR to also save screenshots (used for design review).
void main() {
  Future<void> loadFonts() async {
    final dir = Platform.environment['SCREENSHOT_DIR'];
    if (dir == null) return;
    Future<void> load(String family, List<String> files) async {
      final loader = FontLoader(family);
      for (final f in files) {
        final bytes = File(f).readAsBytesSync();
        loader.addFont(Future.value(ByteData.view(bytes.buffer)));
      }
      await loader.load();
    }

    const weights = ['Regular', 'Medium', 'SemiBold', 'Bold', 'ExtraBold', 'Black'];
    await load('Inter', [for (final w in weights) 'assets/google_fonts/Inter-$w.ttf']);
    final fonts = Platform.environment['MATERIAL_FONTS'];
    if (fonts != null) {
      await load('MaterialIcons', ['$fonts/materialicons-regular.otf']);
      await load('Roboto', ['$fonts/roboto-regular.ttf', '$fonts/roboto-bold.ttf']);
    }
  }

  testWidgets('Step 1: horizontal menu, Add -> stepper, your order and cart summary', (tester) async {
    final catalog = jsonEncode({
      'restaurants': [
        {
          'id': 'r-1',
          'name': 'All Seasons Hotel',
          'address': 'Bale Robe Bypass Highway',
          'deliveryTime': '25-40 min',
          'status': 'Active',
          'isPartner': true,
          'deliveryFee': 60,
          'foods': [
            {'id': 'f-1', 'restaurantId': 'r-1', 'restaurantName': 'All Seasons Hotel', 'name': 'Special Fetira', 'price': 390, 'isAvailable': true},
            {'id': 'f-2', 'restaurantId': 'r-1', 'restaurantName': 'All Seasons Hotel', 'name': 'Shiro', 'price': 450, 'isAvailable': true},
            {'id': 'f-3', 'restaurantId': 'r-1', 'restaurantName': 'All Seasons Hotel', 'name': 'Special Tibs', 'price': 720, 'isAvailable': true},
          ],
        },
      ],
      'foods': [],
    });
    SharedPreferences.setMockInitialValues({
      'auth_token': 'test-token',
      'user_data': '{"id":"u1","fullName":"Test User","phoneNumber":"0911223344","role":"CUSTOMER"}',
      'cached_restaurant_catalog_v1': catalog,
    });
    await StorageService.init();
    await tester.runAsync(loadFonts);

    tester.view.physicalSize = const Size(1080, 2400);
    tester.view.devicePixelRatio = 2.625;
    addTearDown(tester.view.reset);

    final restaurants = RestaurantProvider();
    await restaurants.selectRestaurant(restaurants.restaurants.first);

    await tester.pumpWidget(
      MultiProvider(
        providers: [
          ChangeNotifierProvider(create: (_) => LanguageProvider()),
          ChangeNotifierProvider(create: (_) => AuthProvider()),
          ChangeNotifierProvider(create: (_) => DeliveryProvider()),
          ChangeNotifierProvider.value(value: restaurants),
          ChangeNotifierProvider(create: (_) => NotificationProvider()),
          ChangeNotifierProvider(create: (_) => LocationProvider()),
        ],
        child: MaterialApp(
          debugShowCheckedModeBanner: false,
          theme: AppTheme.lightTheme,
          locale: const Locale('en'),
          supportedLocales: AppLocalizations.supportedLocales,
          localizationsDelegates: const [
            AppLocalizations.delegate,
            FallbackMaterialLocalizationsDelegate(),
            FallbackCupertinoLocalizationsDelegate(),
            FallbackWidgetsLocalizationsDelegate(),
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
          ],
          home: const CreateDeliveryScreen(initialCategory: DeliveryCategory.food),
        ),
      ),
    );

    Future<void> settle() async {
      for (var i = 0; i < 10; i++) {
        await tester.pump(const Duration(milliseconds: 100));
      }
    }

    final shotDir = Platform.environment['SCREENSHOT_DIR'];
    Future<void> shot(String name) async {
      if (shotDir == null) return;
      await expectLater(find.byType(CreateDeliveryScreen), matchesGoldenFile('$shotDir/$name.png'));
    }

    await settle();
    expect(tester.takeException(), isNull);

    // Header, switch, restaurant row and menu
    expect(find.text('Request Delivery'), findsOneWidget);
    expect(find.text('Food'), findsOneWidget);
    expect(find.text('Package'), findsOneWidget);
    expect(find.text('All Seasons Hotel'), findsOneWidget);
    expect(find.text('Change'), findsOneWidget);
    expect(find.text('Add'), findsNWidgets(3));
    expect(find.text('Your order selection'), findsNothing);
    await shot('step1_empty');

    // Add two dishes: their cards switch to steppers, "Your order" and the summary appear
    await tester.tap(find.text('Add').first);
    await settle();
    await tester.tap(find.text('Add').first);
    await settle();
    await tester.tap(find.bySemanticsLabel('Add one Special Fetira').first);
    await settle();

    expect(tester.takeException(), isNull);
    expect(restaurants.totalCartCount, 3);
    expect(find.text('Add'), findsOneWidget);
    expect(find.text('Your order selection'), findsOneWidget);
    expect(find.text('3 items · 1 restaurant'), findsOneWidget);
    expect(find.text('ETB 1,230'), findsNWidgets(2)); // restaurant subtotal + bottom bar
    expect(find.text('Add dishes from another restaurant'), findsOneWidget);
    await shot('step1_cart');

    await tester.drag(find.byType(SingleChildScrollView).first, const Offset(0, -600));
    await settle();
    await shot('step1_cart_scrolled');

    await tester.pumpWidget(const SizedBox());
    await tester.pump(const Duration(seconds: 20));
  });
}
