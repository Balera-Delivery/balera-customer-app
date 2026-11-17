import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:balera_customer_app/core/localization/app_localizations.dart';
import 'package:balera_customer_app/core/localization/fallback_localizations_delegates.dart';
import 'package:balera_customer_app/providers/auth_provider.dart';
import 'package:balera_customer_app/services/storage_service.dart';
import 'package:balera_customer_app/views/profile/delete_account_screen.dart';

void main() {
  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    await StorageService.init();
  });

  for (final locale in AppLocalizations.supportedLocales) {
    testWidgets('Delete account screen (${locale.languageCode}) explains deletion and requires a password',
        (tester) async {
      await tester.pumpWidget(
        ChangeNotifierProvider(
          create: (_) => AuthProvider(),
          child: MaterialApp(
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
            home: const DeleteAccountScreen(),
          ),
        ),
      );
      await tester.pumpAndSettle();

      final l10n = AppLocalizations.of(tester.element(find.byType(DeleteAccountScreen)));
      // What is deleted and what is kept are both explained
      expect(find.text(l10n.t('deleteAccountRemovedTitle')), findsOneWidget);
      expect(find.text(l10n.t('deleteAccountKeptTitle')), findsOneWidget);
      // Every translation exists (no raw keys shown)
      expect(find.textContaining('deleteAccount'), findsNothing);

      // Tapping delete with an empty password shows the validation message, no confirm dialog
      final deleteButton = find.text(l10n.t('deleteAccountButton'));
      await tester.ensureVisible(deleteButton);
      await tester.tap(deleteButton);
      await tester.pumpAndSettle();
      expect(find.text(l10n.t('deleteAccountPasswordRequired')), findsOneWidget);
      expect(find.byType(AlertDialog), findsNothing);

      // With a password, the final confirmation dialog opens and lays out without errors
      // (guards against full-width theme buttons breaking the dialog's action row).
      await tester.enterText(find.byType(TextFormField), 'secret123');
      await tester.tap(deleteButton);
      await tester.pumpAndSettle();
      expect(find.byType(AlertDialog), findsOneWidget);
      expect(find.text(l10n.t('deleteAccountConfirmTitle')), findsOneWidget);
      expect(tester.takeException(), isNull);
    });
  }
}
