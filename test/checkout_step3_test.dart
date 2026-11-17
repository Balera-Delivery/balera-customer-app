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
import 'package:balera_customer_app/models/food_item_model.dart';
import 'package:balera_customer_app/providers/auth_provider.dart';
import 'package:balera_customer_app/providers/delivery_provider.dart';
import 'package:balera_customer_app/providers/language_provider.dart';
import 'package:balera_customer_app/providers/location_provider.dart';
import 'package:balera_customer_app/providers/notification_provider.dart';
import 'package:balera_customer_app/providers/restaurant_provider.dart';
import 'package:balera_customer_app/services/storage_service.dart';
import 'package:balera_customer_app/views/delivery/create_delivery_screen.dart';

/// Regression test: step 3 ("Checkout & Payment") must lay out without errors and always show
/// the payment accounts and the receipt upload, even when the price quote can't be loaded.
/// (A full-width themed "Apply" button inside a Row once broke the layout and hid them.)
void main() {
  testWidgets('Checkout step 3 shows price box, promo, payment accounts and receipt upload', (tester) async {
    // A saved menu with one hotel and one dish (the cart's dish must belong to a known hotel)
    final catalog = jsonEncode({
      'restaurants': [
        {
          'id': 'r-1',
          'name': 'All Seasons Hotel',
          'address': 'Bale Robe',
          'status': 'Active',
          'isPartner': true,
          'deliveryFee': 60,
          'foods': [
            {'id': 'food-1', 'restaurantId': 'r-1', 'name': 'Special Fetira', 'price': 390, 'isAvailable': true},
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

    tester.view.physicalSize = const Size(1080, 2400);
    tester.view.devicePixelRatio = 2.625;
    addTearDown(tester.view.reset);

    final restaurants = RestaurantProvider();
    final FoodItemModel dish = restaurants.foods.firstWhere((f) => f.id == 'food-1');
    restaurants.addToCart(dish);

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
          theme: AppTheme.lightTheme, // the real theme (full-width buttons) is what caught the bug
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
      for (var i = 0; i < 15; i++) {
        await tester.pump(const Duration(milliseconds: 100));
      }
    }

    // Optional screenshots for design review: set SCREENSHOT_DIR (and MATERIAL_FONTS for icons).
    final shotDir = Platform.environment['SCREENSHOT_DIR'];
    if (shotDir != null) {
      await tester.runAsync(() async {
        Future<void> load(String family, List<String> files) async {
          final loader = FontLoader(family);
          for (final f in files) {
            loader.addFont(Future.value(ByteData.view(File(f).readAsBytesSync().buffer)));
          }
          await loader.load();
        }

        await load('Inter', [
          for (final w in ['Regular', 'Medium', 'SemiBold', 'Bold', 'ExtraBold']) 'assets/google_fonts/Inter-$w.ttf',
        ]);
        final fonts = Platform.environment['MATERIAL_FONTS'];
        if (fonts != null) await load('MaterialIcons', ['$fonts/materialicons-regular.otf']);
      });
    }
    Future<void> shot(String name) async {
      if (shotDir == null) return;
      await expectLater(find.byType(CreateDeliveryScreen), matchesGoldenFile('$shotDir/$name.png'));
    }

    await settle();
    await tester.tap(find.text('Continue').last);
    await settle();

    final destination = find.byWidgetPredicate(
        (w) => w is TextField && (w.decoration?.hintText ?? '').startsWith('Enter destination'));
    await tester.enterText(destination, 'Robe, near Bale Robe University');
    await tester.tap(find.text('Review order').last);
    await settle();

    // No layout/render errors on the checkout step
    expect(tester.takeException(), isNull);

    // Every section of the checkout is present
    expect(find.text('Order summary'), findsOneWidget);
    expect(find.text('Pay with'), findsOneWidget);
    expect(find.text('Telebirr'), findsOneWidget);
    expect(find.text('Commercial Bank of Ethiopia (CBE)'), findsOneWidget);
    expect(find.text('Awash Bank'), findsOneWidget);
    expect(find.text('Camera'), findsOneWidget);
    expect(find.text('Gallery'), findsOneWidget);
    expect(find.text('Place order'), findsOneWidget);
    await shot('step3_top');

    // The promo row opens the code field with its (content-sized) Apply button
    await tester.tap(find.text('Add promo code'));
    await settle();
    expect(tester.takeException(), isNull);
    expect(find.text('Apply'), findsOneWidget);

    // Without a server price, choosing a method doesn't show any amount
    await tester.tap(find.text('Telebirr'));
    await settle();
    expect(find.text('Copy'), findsNothing);
    await tester.drag(find.byType(SingleChildScrollView).first, const Offset(0, -700));
    await settle();
    await shot('step3_bottom');

    await tester.pumpWidget(const SizedBox());
    await tester.pump(const Duration(seconds: 20));
  });
}
