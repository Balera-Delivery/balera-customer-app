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

    test('Checkout modal transfer instruction getters return correct locale strings', () {
      final l10nEn = AppLocalizations(const Locale('en'));
      final l10nOm = AppLocalizations(const Locale('om'));
      final l10nAm = AppLocalizations(const Locale('am'));

      expect(l10nEn.transferInstructionPrefix, 'Please send ');
      expect(l10nEn.accountHolderNameLabel, 'Name:');
      expect(l10nEn.transferInstructionTo, ' to ');
      expect(l10nEn.transferInstructionSuffix, ' and upload the transaction receipt below.');

      expect(l10nOm.transferInstructionPrefix, 'Mee ');
      expect(l10nOm.accountHolderNameLabel, 'Maqaa:');
      expect(l10nOm.transferInstructionTo, ' gara ');
      expect(l10nOm.transferInstructionSuffix, ' tti dabarsaa, sana booda nagahee kaffaltichaa armaan gaditti olkaa\'aa.');

      expect(l10nAm.transferInstructionPrefix, 'እባክዎ ');
      expect(l10nAm.accountHolderNameLabel, 'ስም፡');
      expect(l10nAm.transferInstructionTo, ' ወደ ');
      expect(l10nAm.transferInstructionSuffix, ' ያስተላልፉ እና የግብይት ደረሰኙን ከታች ያያይዙ።');
    });
  });
}
