import 'package:flutter/material.dart';

/// ayanlab CRM palette: one teal brand on cool neutrals, shared with the web app.
///
/// Every colour is a getter that answers for the active theme. [dark] is set by ThemeController
/// before each rebuild, so widgets that read these values pick up the right palette.
class AppColors {
  AppColors._();

  static bool dark = false;

  static Color _p(Color light, Color night) => dark ? night : light;

  // Brand and feedback
  static Color get brand => _p(const Color(0xFF0F766E), const Color(0xFF2DD4BF));
  static Color get brandSoft => _p(const Color(0xFFD5EEEA), const Color(0xFF13403B));
  /// Foreground placed on a brand-filled surface.
  static Color get onBrand => _p(Colors.white, const Color(0xFF04211D));
  static Color get danger => _p(const Color(0xFFB42318), const Color(0xFFF87171));
  static Color get success => _p(const Color(0xFF15803D), const Color(0xFF4ADE80));

  // Text and structure
  static Color get ink => _p(const Color(0xFF14202A), const Color(0xFFE4EDED));
  static Color get muted => _p(const Color(0xFF5B6876), const Color(0xFF93A6A9));
  static Color get page => _p(const Color(0xFFF5F7F7), const Color(0xFF0A1113));
  static Color get card => _p(const Color(0xFFFFFFFF), const Color(0xFF111C1F));
  /// Quiet fills: chips, tiles, read-only blocks.
  static Color get surface => _p(const Color(0xFFEEF3F3), const Color(0xFF172629));
  static Color get divider => _p(const Color(0xFFE0E7E8), const Color(0xFF1F3034));

  /// Left navigation drawer. It stays dark in both themes; only the selected entry is highlighted.
  static const navBackground = Color(0xFF0B1F24);
  static const navIcon = Color(0xFF9FB7BC);
  static const navText = Color(0xFFE6EEF0);
  static const navSelected = Color(0xFF5EEAD4);
  static const navSelectedFill = Color(0x2A2DD4BF);
  static const navDivider = Color(0x1FFFFFFF);

  // Module accents. All modules use the brand colour; admin areas use slate.
  static Color get quotes => brand;
  static Color get orders => brand;
  static Color get contacts => brand;
  static Color get companies => brand;
  static Color get products => brand;
  static Color get attachments => brand;
  static Color get tags => brand;
  static Color get opportunities => brand;
  static Color get leads => brand;
  static Color get activities => brand;
  static Color get tickets => brand;
  static Color get forms => brand;
  static Color get feed => brand;
  static Color get goals => brand;
  static Color get contracts => brand;
  static Color get dashboard => brand;
  static Color get admin => _p(const Color(0xFF475569), const Color(0xFF9FB0B4));
  static Color get access => _p(const Color(0xFF475569), const Color(0xFF9FB0B4));
}

ThemeData buildLightTheme() => _buildTheme(Brightness.light);

ThemeData buildDarkTheme() => _buildTheme(Brightness.dark);

/// Builds a theme with the palette for that brightness, then restores the active palette.
ThemeData _buildTheme(Brightness brightness) {
  final previous = AppColors.dark;
  AppColors.dark = brightness == Brightness.dark;
  try {
    return _composeTheme(brightness);
  } finally {
    AppColors.dark = previous;
  }
}

ThemeData _composeTheme(Brightness brightness) {
  final dark = brightness == Brightness.dark;
  final scheme = ColorScheme.fromSeed(
    seedColor: AppColors.brand,
    brightness: brightness,
    primary: AppColors.brand,
    onPrimary: AppColors.onBrand,
    surface: AppColors.card,
    onSurface: AppColors.ink,
    outline: AppColors.divider,
    error: AppColors.danger,
  );
  final base = ThemeData(
    useMaterial3: true,
    brightness: brightness,
    colorScheme: scheme,
    scaffoldBackgroundColor: AppColors.page,
  );
  return base.copyWith(
    textTheme: base.textTheme.apply(bodyColor: AppColors.ink, displayColor: AppColors.ink),
    appBarTheme: AppBarTheme(
      backgroundColor: AppColors.card,
      foregroundColor: AppColors.ink,
      iconTheme: IconThemeData(color: AppColors.brand),
      actionsIconTheme: IconThemeData(color: AppColors.brand),
      elevation: 0,
      scrolledUnderElevation: 0.5,
      centerTitle: true,
      titleTextStyle: TextStyle(color: AppColors.ink, fontSize: 18, fontWeight: FontWeight.w700),
    ),
    cardColor: AppColors.card,
    dividerTheme: DividerThemeData(color: AppColors.divider, space: 1, thickness: 1),
    inputDecorationTheme: InputDecorationTheme(
      border: InputBorder.none,
      contentPadding: const EdgeInsets.symmetric(vertical: 14),
      labelStyle: TextStyle(color: AppColors.muted),
    ),
    listTileTheme: ListTileThemeData(iconColor: AppColors.muted),
    snackBarTheme: const SnackBarThemeData(behavior: SnackBarBehavior.floating),
    dialogTheme: DialogThemeData(backgroundColor: AppColors.card),
    bottomSheetTheme: BottomSheetThemeData(backgroundColor: AppColors.card),
    switchTheme: SwitchThemeData(
      thumbColor: WidgetStatePropertyAll(dark ? const Color(0xFF04211D) : Colors.white),
      trackColor: WidgetStateProperty.resolveWith(
        (s) => s.contains(WidgetState.selected) ? AppColors.brand : AppColors.divider,
      ),
      trackOutlineColor: const WidgetStatePropertyAll(Colors.transparent),
    ),
  );
}
