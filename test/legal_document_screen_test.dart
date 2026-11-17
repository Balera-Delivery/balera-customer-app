import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:balera_customer_app/core/legal/legal_content.dart';
import 'package:balera_customer_app/core/localization/app_localizations.dart';
import 'package:balera_customer_app/core/localization/fallback_localizations_delegates.dart';
import 'package:balera_customer_app/views/profile/legal_document_screen.dart';

Widget _wrap(Locale locale, Widget child) {
  return MaterialApp(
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
    home: child,
  );
}

void main() {
  group('Legal documents', () {
    for (final locale in AppLocalizations.supportedLocales) {
      for (final type in LegalDocumentType.values) {
        testWidgets('${type.name} renders in ${locale.languageCode} with every section and contact details',
            (tester) async {
          await tester.pumpWidget(_wrap(locale, LegalDocumentScreen(type: type)));
          await tester.pumpAndSettle();

          final doc = LegalContent.get(type, locale.languageCode);
          expect(doc.sections, isNotEmpty);
          // Title appears in the app bar and the header card
          expect(find.text(doc.title), findsNWidgets(2));

          // Scroll to the end: the contact card and support email must be reachable
          await tester.scrollUntilVisible(find.text(LegalInfo.supportEmail), 400);
          expect(find.text(LegalInfo.supportEmail), findsOneWidget);
          expect(find.text(doc.sections.last.title), findsOneWidget);
          expect(tester.takeException(), isNull);
        });
      }
    }

    test('Privacy policy covers the topics Google Play reviews', () {
      final en = LegalContent.get(LegalDocumentType.privacyPolicy, 'en');
      final text = [en.intro, ...en.sections.expand((s) => [s.title, ...s.paragraphs])].join(' ').toLowerCase();
      for (final topic in ['location', 'receipt', 'share', 'delete your account', 'children', 'keep']) {
        expect(text.contains(topic), isTrue, reason: 'Privacy policy should mention "$topic"');
      }
    });

    test('Every language has the same number of sections as English', () {
      for (final type in LegalDocumentType.values) {
        final en = LegalContent.get(type, 'en').sections.length;
        expect(LegalContent.get(type, 'om').sections.length, en);
        expect(LegalContent.get(type, 'am').sections.length, en);
      }
    });
  });
}
