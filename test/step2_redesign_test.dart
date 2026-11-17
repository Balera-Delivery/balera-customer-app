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

/// Step 2 of Request delivery: route card (automatic restaurant pickup, drop-off with
/// My location / Pick on map), "Who receives it?" with its edit sheet, and the rider note.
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

  testWidgets('Step 2: route, drop-off actions, receiver row and sheet, rider note', (tester) async {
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
    // Put two dishes in the order, then go to step 2
    await tester.tap(find.text('Add').first);
    await settle();
    await tester.tap(find.text('Add').first);
    await settle();
    await tester.tap(find.text('Continue').last);
    await settle();

    expect(tester.takeException(), isNull);
    expect(find.text('Route'), findsOneWidget);
    expect(find.text('PICKUP'), findsOneWidget);
    expect(find.text('All Seasons Hotel'), findsOneWidget);
    expect(find.text('Restaurant pickup · set automatically'), findsOneWidget);
    expect(find.text('DROP-OFF'), findsOneWidget);
    expect(find.text('My location'), findsOneWidget);
    expect(find.text('Pick on map'), findsOneWidget);
    expect(find.text('Who receives it?'), findsOneWidget);
    expect(find.text('Test User'), findsNothing); // name is shown with "(you)" in one rich text
    expect(find.textContaining('0911223344', findRichText: true), findsOneWidget);
    expect(find.text('Review order'), findsOneWidget);
    await shot('step2_top');

    // Empty drop-off is refused
    await tester.tap(find.text('Review order'));
    await settle();
    expect(find.text('Route'), findsOneWidget);

    // Change the receiver from the sheet
    await tester.tap(find.text('Change'));
    await settle();
    final fields = find.descendant(of: find.byType(BottomSheet), matching: find.byType(TextFormField));
    await tester.enterText(fields.at(0), 'Abebe Kebede');
    await tester.enterText(fields.at(1), '0911 555 666');
    await tester.tap(find.descendant(of: find.byType(BottomSheet), matching: find.text('Save')));
    await settle();
    expect(find.textContaining('Abebe Kebede', findRichText: true), findsOneWidget);
    expect(find.text('0911 555 666'), findsOneWidget);

    await tester.drag(find.byType(SingleChildScrollView).first, const Offset(0, -600));
    await settle();
    expect(tester.takeException(), isNull);
    await shot('step2_bottom');

    await tester.pumpWidget(const SizedBox());
    await tester.pump(const Duration(seconds: 20));
  });
}
