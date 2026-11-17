import 'package:flutter/material.dart';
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

/// Package flow through the 3 steps of Request delivery:
/// describe the item -> pickup + drop-off (both required) -> review & pay, and back again.
void main() {
  testWidgets('Package delivery: step 1 -> 2 -> 3 with validation and back navigation', (tester) async {
    SharedPreferences.setMockInitialValues({
      'auth_token': 'test-token',
      'user_data': '{"id":"u1","fullName":"Test User","phoneNumber":"0911223344","role":"CUSTOMER"}',
    });
    await StorageService.init();

    tester.view.physicalSize = const Size(1080, 2400);
    tester.view.devicePixelRatio = 2.625;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(
      MultiProvider(
        providers: [
          ChangeNotifierProvider(create: (_) => LanguageProvider()),
          ChangeNotifierProvider(create: (_) => AuthProvider()),
          ChangeNotifierProvider(create: (_) => DeliveryProvider()),
          ChangeNotifierProvider(create: (_) => RestaurantProvider()),
          ChangeNotifierProvider(create: (_) => NotificationProvider()),
          ChangeNotifierProvider(create: (_) => LocationProvider()),
        ],
        child: MaterialApp(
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
          home: const CreateDeliveryScreen(initialCategory: DeliveryCategory.other),
        ),
      ),
    );

    Future<void> settle() async {
      for (var i = 0; i < 10; i++) {
        await tester.pump(const Duration(milliseconds: 100));
      }
    }

    // Let an error SnackBar (which covers the bottom bar) go away before tapping again.
    Future<void> dismissSnack() async {
      ScaffoldMessenger.of(tester.element(find.byType(CreateDeliveryScreen))).removeCurrentSnackBar();
      await settle();
    }

    await settle();
    expect(tester.takeException(), isNull);

    // ---- Step 1: Package is selected; a description is required ----
    expect(find.textContaining('Step 1 of 3'), findsOneWidget);
    expect(find.text('Package'), findsOneWidget);
    await tester.tap(find.text('Continue'));
    await settle();
    expect(find.textContaining('Step 1 of 3'), findsOneWidget); // blocked without a description
    await dismissSnack();

    final description = find.byWidgetPredicate(
        (w) => w is TextField && (w.decoration?.hintText ?? '').isNotEmpty && w.maxLines == 2);
    await tester.enterText(description, 'Important office documents');
    await tester.tap(find.text('Continue'));
    await settle();

    // ---- Step 2: pickup and drop-off are both required ----
    expect(find.textContaining('Step 2 of 3'), findsOneWidget);
    expect(find.text('PICKUP'), findsOneWidget);
    expect(find.text('DROP-OFF'), findsOneWidget);
    await tester.tap(find.text('Review order'));
    await settle();
    expect(find.textContaining('Step 2 of 3'), findsOneWidget); // blocked without a pickup
    await dismissSnack();

    await tester.enterText(
      find.byWidgetPredicate((w) => w is TextField && w.decoration?.hintText == 'Where should the rider pick it up?'),
      'Market Square, Bale Robe',
    );
    await tester.enterText(
      find.byWidgetPredicate((w) => w is TextField && (w.decoration?.hintText ?? '').startsWith('Enter destination')),
      'Bale Robe Central Hospital',
    );
    await tester.tap(find.text('Review order'));
    await settle();

    // ---- Step 3: review & pay ----
    expect(tester.takeException(), isNull);
    expect(find.textContaining('Step 3 of 3'), findsOneWidget);
    expect(find.text('Order summary'), findsOneWidget);
    expect(find.text('Pay with'), findsOneWidget);
    expect(find.text('Place order'), findsOneWidget);

    // Header back button returns to step 2 with the addresses kept
    await tester.tap(find.byIcon(Icons.arrow_back_rounded));
    await settle();
    expect(find.textContaining('Step 2 of 3'), findsOneWidget);
    expect(find.text('Market Square, Bale Robe'), findsOneWidget);

    await tester.pumpWidget(const SizedBox());
    await tester.pump(const Duration(seconds: 20));
  });
}
