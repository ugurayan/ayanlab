import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'app_theme.dart';

/// Light or dark appearance. Until the user picks one, the app follows the device setting.
///
/// Widgets read palette colours through [AppColors], which are plain getters rather than theme
/// lookups. When the appearance changes, [_refreshTree] marks every element dirty so each screen
/// repaints in the new palette without losing its navigation stack or scroll position.
class ThemeController extends ChangeNotifier with WidgetsBindingObserver {
  ThemeController(this._prefs) {
    _stored = _prefs.getString(_key);
    _platform = WidgetsBinding.instance.platformDispatcher.platformBrightness;
    WidgetsBinding.instance.addObserver(this);
    AppColors.dark = isDark;
  }

  final SharedPreferences _prefs;

  static const _key = 'ayanlab.crm.theme';

  String? _stored; // 'light' | 'dark' | null (follow the device)
  late Brightness _platform;

  /// True when the dark palette is active.
  bool get isDark => _stored == null ? _platform == Brightness.dark : _stored == 'dark';

  /// Explicit user choice, or null when following the device.
  String? get choice => _stored;

  ThemeMode get themeMode {
    if (_stored == null) return ThemeMode.system;
    return _stored == 'dark' ? ThemeMode.dark : ThemeMode.light;
  }

  void setDark(bool dark) {
    _stored = dark ? 'dark' : 'light';
    _prefs.setString(_key, _stored!);
    _apply();
  }

  @override
  void didChangePlatformBrightness() {
    _platform = WidgetsBinding.instance.platformDispatcher.platformBrightness;
    if (_stored == null) _apply();
  }

  void _apply() {
    AppColors.dark = isDark;
    notifyListeners();
    _refreshTree();
  }

  /// Rebuilds the element tree so widgets that read [AppColors] pick up the new palette.
  void _refreshTree() {
    SchedulerBinding.instance.addPostFrameCallback((_) {
      final root = WidgetsBinding.instance.rootElement;
      if (root == null) return;
      void mark(Element element) {
        element.markNeedsBuild();
        element.visitChildren(mark);
      }

      mark(root);
    });
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }
}
