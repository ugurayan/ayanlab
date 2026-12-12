import 'dart:async';

import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../i18n/locale_catalog.dart';

/// Mock session: no API, login just flips a flag and stores a display name.
class SessionNotifier extends ChangeNotifier {
  SessionNotifier(this._prefs);

  final SharedPreferences _prefs;

  static const _keyLoggedIn = 'mock.logged_in';
  static const _keyName = 'mock.user_name';
  static const _keyEmail = 'mock.user_email';

  bool _loggedIn = false;
  String _name = '';
  String _email = '';

  bool get isLoggedIn => _loggedIn;
  String get name => _name;
  String get email => _email;

  void restore() {
    _loggedIn = _prefs.getBool(_keyLoggedIn) ?? false;
    _name = _prefs.getString(_keyName) ?? 'Alex Demo';
    _email = _prefs.getString(_keyEmail) ?? 'alex.demo@example.com';
    notifyListeners();
  }

  void login({String email = 'alex.demo@example.com'}) {
    _loggedIn = true;
    _email = email;
    _name = email.split('@').first;
    _prefs.setBool(_keyLoggedIn, true);
    _prefs.setString(_keyName, _name);
    _prefs.setString(_keyEmail, _email);
    notifyListeners();
  }

  void logout() {
    _loggedIn = false;
    _prefs.setBool(_keyLoggedIn, false);
    notifyListeners();
  }
}

/// Keeps intl date/number formatting (DateFormat without an explicit locale) in step with the UI language.
void _applyIntlLocale(String? tag) {
  Intl.defaultLocale = tag ?? WidgetsBinding.instance.platformDispatcher.locale.toLanguageTag();
}

/// Active app locale; null means "follow the system".
class LocaleNotifier extends ChangeNotifier {
  LocaleNotifier(this._prefs);

  final SharedPreferences _prefs;

  static const _keyLanguage = 'ayanlab.language';
  static const _legacyKeyLanguage = 'app.language';

  /// Same 25 codes as HRM UI / `locales/ayanlab-locales.json`.
  static const supportedTags = appLanguageCodes;

  /// English UI labels; picker uses [localeOptionLabel] for the active UI language.
  static final displayNames = localeDisplayNames();

  String? _tag;

  String? get tag => _tag;

  Locale? get locale => _tag == null ? null : Locale(_tag!);

  void restore() {
    var stored = _prefs.getString(_keyLanguage);
    if (stored == null || !isAppLanguage(stored)) {
      final legacy = _prefs.getString(_legacyKeyLanguage);
      if (legacy != null && isAppLanguage(legacy)) {
        stored = legacy;
        _prefs.setString(_keyLanguage, legacy);
        _prefs.remove(_legacyKeyLanguage);
      } else {
        stored = null;
      }
    }
    _tag = stored;
    _applyIntlLocale(stored);
    notifyListeners();
  }

  void setTag(String? tag) {
    if (tag != null && !isAppLanguage(tag)) return;
    _tag = tag;
    _applyIntlLocale(tag);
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
