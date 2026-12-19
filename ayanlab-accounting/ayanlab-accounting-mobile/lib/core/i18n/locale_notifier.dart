import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Active app language. Persists the choice; defaults to the device language when supported, else English.
class LocaleNotifier extends ChangeNotifier {
  LocaleNotifier(this._prefs);

  final SharedPreferences _prefs;

  static const _key = 'ayanlab.accounting.locale';

  /// Same 25 languages as locales/ayanlab-locales.json, in catalog order.
  static const supportedTags = <String>[
    'en', 'zh', 'hi', 'es', 'ar', 'fr', 'bn', 'pt', 'id', 'ur', 'ru', 'de', 'ja', 'pcm', 'mr', 'vi', 'te', 'sw', 'ha',
    'it', 'pl', 'uk', 'ro', 'nl', 'tr',
  ];

  /// Each language written in its own script, for the picker.
  static const displayNames = <String, String>{
    'en': 'English', 'zh': '中文', 'hi': 'हिन्दी', 'es': 'Español', 'ar': 'العربية', 'fr': 'Français',
    'bn': 'বাংলা', 'pt': 'Português', 'id': 'Bahasa Indonesia', 'ur': 'اردو', 'ru': 'Русский', 'de': 'Deutsch',
    'ja': '日本語', 'pcm': 'Naijá (Pidgin)', 'mr': 'मराठी', 'vi': 'Tiếng Việt', 'te': 'తెలుగు', 'sw': 'Kiswahili',
    'ha': 'Hausa', 'it': 'Italiano', 'pl': 'Polski', 'uk': 'Українська', 'ro': 'Română', 'nl': 'Nederlands',
    'tr': 'Türkçe',
  };

  Locale _locale = const Locale('en');
  Locale get locale => _locale;

  /// Load the saved language, or pick one from the device language.
  void restore() {
    final saved = _prefs.getString(_key);
    if (saved != null && supportedTags.contains(saved)) {
      _locale = Locale(saved);
    } else {
      final device = WidgetsBinding.instance.platformDispatcher.locale.languageCode;
      _locale = Locale(supportedTags.contains(device) ? device : 'en');
    }
    notifyListeners();
  }

  void setLanguage(String tag) {
    if (!supportedTags.contains(tag)) return;
    _prefs.setString(_key, tag);
    _locale = Locale(tag);
    notifyListeners();
  }
}
