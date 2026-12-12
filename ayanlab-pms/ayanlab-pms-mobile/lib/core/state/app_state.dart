import 'dart:async';

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../mock/pms_mock.dart';

/// Mock session: no API, login just flips a flag and stores a display name.
class SessionNotifier extends ChangeNotifier {
  SessionNotifier(this._prefs);

  final SharedPreferences _prefs;

  static const _keyLoggedIn = 'mock.logged_in';
  static const _keyName = 'mock.user_name';
  static const _keyEmail = 'mock.user_email';
  static const _keyPersona = 'mock.persona.v2';

  bool _loggedIn = false;
  String _name = '';
  String _email = '';
  PmsPersona _persona = PmsPersona.propertyManager;

  bool get isLoggedIn => _loggedIn;
  String get name => _name;
  String get email => _email;
  PmsPersona get persona => _persona;

  void restore() {
    _loggedIn = _prefs.getBool(_keyLoggedIn) ?? false;
    _name = _prefs.getString(_keyName) ?? 'Demo PM';
    _email = _prefs.getString(_keyEmail) ?? 'pm@demo.ayanlab';
    final stored = _prefs.getString(_keyPersona);
    _persona = PmsPersona.values.asNameMap()[stored] ?? personaFromEmail(_email);
    notifyListeners();
  }

  void login({String email = 'pm@demo.ayanlab'}) {
    _loggedIn = true;
    _email = email;
    _name = _displayName(email);
    _persona = personaFromEmail(email);
    _prefs.setBool(_keyLoggedIn, true);
    _prefs.setString(_keyName, _name);
    _prefs.setString(_keyEmail, _email);
    _prefs.setString(_keyPersona, _persona.name);
    notifyListeners();
  }

  void setPersona(PmsPersona persona) {
    _persona = persona;
    _prefs.setString(_keyPersona, persona.name);
    notifyListeners();
  }

  static String _displayName(String email) {
    final e = email.toLowerCase();
    for (final d in demoLogins) {
      if (d.email == e) return d.label;
    }
  return email.split('@').first;
  }

  void logout() {
    _loggedIn = false;
    _prefs.setBool(_keyLoggedIn, false);
    notifyListeners();
  }
}

/// Active app locale; null means "follow the system".
class LocaleNotifier extends ChangeNotifier {
  LocaleNotifier(this._prefs);

  final SharedPreferences _prefs;

  static const _keyLanguage = 'ayanlab.language';
  static const _legacyKeyLanguage = 'app.language';

  /// Supported language tags (matches the ARB files).
  static const supportedTags = <String>[
    'en', 'zh', 'hi', 'es', 'ar', 'fr', 'bn', 'pt', 'id', 'ur', 'ru', 'de', 'ja', 'pcm', 'mr', 'vi', 'te', 'sw', 'ha', 'it', 'pl', 'uk', 'ro', 'nl', 'tr',
  ];

  static const displayNames = <String, String>{
    'en': 'English',
    'zh': '中文 (Mandarin Chinese)',
    'hi': 'हिन्दी (Hindi)',
    'es': 'Español (Spanish)',
    'ar': 'العربية (Standard Arabic)',
    'fr': 'Français (French)',
    'bn': 'বাংলা (Bengali)',
    'pt': 'Português (Portuguese)',
    'id': 'Bahasa Indonesia (Indonesian)',
    'ur': 'اردو (Urdu)',
    'ru': 'Русский (Russian)',
    'de': 'Deutsch (German)',
    'ja': '日本語 (Japanese)',
    'pcm': 'Nigerian Pidgin',
    'mr': 'मराठी (Marathi)',
    'vi': 'Tiếng Việt (Vietnamese)',
    'te': 'తెలుగు (Telugu)',
    'sw': 'Kiswahili (Swahili)',
    'ha': 'Hausa',
    'it': 'Italiano (Italian)',
    'pl': 'Polski (Polish)',
    'uk': 'Українська (Ukrainian)',
    'ro': 'Română (Romanian)',
    'nl': 'Nederlands (Dutch)',
    'tr': 'Türkçe (Turkish)',
  };

  String? _tag;

  String? get tag => _tag;

  Locale? get locale => _tag == null ? null : Locale(_tag!);

  void restore() {
    var stored = _prefs.getString(_keyLanguage);
    if (stored == null || stored.isEmpty) {
      final legacy = _prefs.getString(_legacyKeyLanguage);
      if (legacy != null && legacy.isNotEmpty) {
        stored = legacy;
        _prefs.setString(_keyLanguage, legacy);
        _prefs.remove(_legacyKeyLanguage);
      }
    }
    _tag = stored;
    notifyListeners();
  }

  void setTag(String? tag) {
    _tag = tag;
    if (tag == null) {
      _prefs.remove(_keyLanguage);
      _prefs.remove(_legacyKeyLanguage);
    } else {
      _prefs.setString(_keyLanguage, tag);
      _prefs.remove(_legacyKeyLanguage);
    }
    notifyListeners();
  }
}

/// Light/dark theme selection; null means "follow the system".
class ThemeNotifier extends ChangeNotifier {
  ThemeNotifier(this._prefs);

  final SharedPreferences _prefs;

  static const _keyTheme = 'app.theme';

  String? _mode; // 'light' | 'dark' | null (system)

  ThemeMode get mode {
    switch (_mode) {
      case 'light':
        return ThemeMode.light;
      case 'dark':
        return ThemeMode.dark;
      default:
        return ThemeMode.system;
    }
  }

  String? get modeTag => _mode;

  void restore() {
    _mode = _prefs.getString(_keyTheme);
    notifyListeners();
  }

  void setMode(String? mode) {
    _mode = mode == 'system' ? null : mode;
    if (_mode == null) {
      _prefs.remove(_keyTheme);
    } else {
      _prefs.setString(_keyTheme, _mode!);
    }
    notifyListeners();
  }
}

/// Restores persisted state once at startup.
Future<void> restoreAppState({
  required SessionNotifier session,
  required LocaleNotifier locale,
  required ThemeNotifier theme,
}) async {
  session.restore();
  locale.restore();
  theme.restore();
}
