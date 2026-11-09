import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:balera_customer_app/core/localization/app_localizations.dart';
import 'package:balera_customer_app/core/localization/fallback_localizations_delegates.dart';

void main() {
  group('Localization Support Tests', () {
    for (final locale in AppLocalizations.supportedLocales) {
      testWidgets('Renders TextField and RefreshIndicator under locale: ${locale.languageCode}', (tester) async {
        await tester.pumpWidget(
          MaterialApp(
            locale: locale,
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
            home: Scaffold(
              body: RefreshIndicator(
                onRefresh: () async {},
                child: ListView(
                  children: [
                    Builder(
                      builder: (context) {
                        final l10n = AppLocalizations.of(context);
                        return Text('Title: ${l10n.home}');
                      },
                    ),
                    const TextField(),
                  ],
                ),
              ),
            ),
          ),
        );

        await tester.pumpAndSettle();

        // Verify no crash and TextField is present
        expect(find.byType(TextField), findsOneWidget);
        expect(find.byType(RefreshIndicator), findsOneWidget);

        // Verify Afaan Oromoo translations load correctly
        if (locale.languageCode == 'om') {
          expect(find.text('Title: Fuula Duraa'), findsOneWidget);
        } else if (locale.languageCode == 'am') {
          expect(find.text('Title: መነሻ'), findsOneWidget);
        } else {
          expect(find.text('Title: Home'), findsOneWidget);
        }
      });
    }
  });
}
