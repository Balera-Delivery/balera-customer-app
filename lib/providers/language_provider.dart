import 'package:flutter/material.dart';
import '../services/storage_service.dart';

class LanguageProvider extends ChangeNotifier {
  Locale _locale = const Locale('en');

  Locale get locale => _locale;
  String get languageCode => _locale.languageCode;

  LanguageProvider() {
    _loadSavedLanguage();
  }

  void _loadSavedLanguage() {
    final savedCode = StorageService.getLanguage();
    if (savedCode != null && ['en', 'om', 'am'].contains(savedCode)) {
      _locale = Locale(savedCode);
      notifyListeners();
    }
  }

  Future<void> setLocale(Locale newLocale) async {
    if (_locale.languageCode == newLocale.languageCode) return;
    _locale = newLocale;
    await StorageService.saveLanguage(newLocale.languageCode);
    notifyListeners();
  }

  Future<void> setLanguageCode(String code) async {
    await setLocale(Locale(code));
  }

  String get currentLanguageName {
    switch (_locale.languageCode) {
      case 'om':
        return 'Afaan Oromoo';
      case 'am':
        return 'አማርኛ';
      case 'en':
      default:
        return 'English';
    }
  }

  String get currentLanguageNativeName {
    switch (_locale.languageCode) {
      case 'om':
        return 'Afaan Oromoo';
      case 'am':
        return 'አማርኛ (Amharic)';
      case 'en':
      default:
        return 'English';
    }
  }

  String get currentLanguageShortCode {
    return _locale.languageCode.toUpperCase();
  }
}
