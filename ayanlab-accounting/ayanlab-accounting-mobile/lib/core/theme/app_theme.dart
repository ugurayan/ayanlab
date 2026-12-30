import 'package:flutter/material.dart';

/// The Stitch design tokens, the same values as the web app's theme.css.
/// Teal is the primary colour, rose marks overdue and failed states, amber marks pending ones.
abstract final class AppColors {
  static const primary = Color(0xFF005C55);
  static const primaryContainer = Color(0xFF0F766E);
  static const onPrimary = Color(0xFFFFFFFF);
  static const secondary = Color(0xFFBA0035);
  static const roseTint = Color(0xFFFFE4E8);

  static const success = Color(0xFF0D9488);
  static const successContainer = Color(0xFFCCFBF1);
  static const onSuccessContainer = Color(0xFF0F524C);
  static const warning = Color(0xFFD97706);
  static const warningContainer = Color(0xFFFEF3C7);
  static const onWarningContainer = Color(0xFF78350F);

  static const surface = Color(0xFFF7FAF8);
  static const surfaceLowest = Color(0xFFFFFFFF);
  static const surfaceLow = Color(0xFFF1F4F3);
  static const surfaceContainer = Color(0xFFEBEFED);
  static const surfaceVariant = Color(0xFFD9E5E2);
  static const onSurface = Color(0xFF181C1C);
  static const onSurfaceVariant = Color(0xFF3E4947);
  static const outline = Color(0xFF6E7977);
  static const outlineVariant = Color(0xFFBDC9C6);
}

/// Radii from the design system: 8 / 12 / 14 / 20 / 24 / pill.
abstract final class AppRadii {
  static const sm = 8.0;
  static const md = 12.0;
  static const lg = 20.0;
  static const xl = 24.0;
  static const pill = 999.0;
}

ThemeData buildAppTheme() {
  const scheme = ColorScheme(
    brightness: Brightness.light,
    primary: AppColors.primary,
    onPrimary: AppColors.onPrimary,
    primaryContainer: AppColors.successContainer,
    onPrimaryContainer: AppColors.onSuccessContainer,
    secondary: AppColors.secondary,
    onSecondary: Colors.white,
    secondaryContainer: AppColors.roseTint,
    onSecondaryContainer: AppColors.secondary,
    tertiary: AppColors.warning,
    onTertiary: Colors.white,
    tertiaryContainer: AppColors.warningContainer,
    onTertiaryContainer: AppColors.onWarningContainer,
    error: AppColors.secondary,
    onError: Colors.white,
    errorContainer: AppColors.roseTint,
    onErrorContainer: AppColors.secondary,
    surface: AppColors.surfaceLowest,
    onSurface: AppColors.onSurface,
    onSurfaceVariant: AppColors.onSurfaceVariant,
    surfaceContainerLowest: AppColors.surfaceLowest,
    surfaceContainerLow: AppColors.surface,
    surfaceContainer: AppColors.surfaceLow,
    surfaceContainerHigh: AppColors.surfaceContainer,
    surfaceContainerHighest: AppColors.surfaceVariant,
    outline: AppColors.outline,
    outlineVariant: AppColors.outlineVariant,
  );
  final pill = RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppRadii.pill));
  OutlineInputBorder border(Color c, [double w = 1]) => OutlineInputBorder(
        borderRadius: BorderRadius.circular(AppRadii.md),
        borderSide: BorderSide(color: c, width: w),
      );
  return ThemeData(
    useMaterial3: true,
    colorScheme: scheme,
    scaffoldBackgroundColor: AppColors.surface,
    appBarTheme: const AppBarTheme(
      backgroundColor: AppColors.surface,
      foregroundColor: AppColors.onSurface,
      elevation: 0,
      scrolledUnderElevation: 0,
    ),
    cardTheme: CardThemeData(
      color: AppColors.surfaceLowest,
      elevation: 0,
      margin: EdgeInsets.zero,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppRadii.lg),
        side: const BorderSide(color: Color(0x1F6E7977)),
      ),
    ),
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        minimumSize: const Size(0, 48),
        shape: pill,
        textStyle: const TextStyle(fontWeight: FontWeight.w600, fontSize: 15),
      ),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        minimumSize: const Size(0, 48),
        shape: pill,
        foregroundColor: AppColors.onSurface,
        side: const BorderSide(color: AppColors.outlineVariant),
      ),
    ),
    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(foregroundColor: AppColors.primary, shape: pill),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: AppColors.surfaceLowest,
      contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
      border: border(AppColors.outlineVariant),
      enabledBorder: border(AppColors.outlineVariant),
      focusedBorder: border(AppColors.primary, 2),
      errorBorder: border(AppColors.secondary),
      focusedErrorBorder: border(AppColors.secondary, 2),
    ),
    checkboxTheme: CheckboxThemeData(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
    ),
    navigationBarTheme: NavigationBarThemeData(
      backgroundColor: AppColors.surfaceLowest,
      indicatorColor: AppColors.surfaceVariant,
      labelTextStyle: WidgetStatePropertyAll(
        const TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
      ),
    ),
    dividerTheme: const DividerThemeData(color: AppColors.surfaceContainer),
  );
}
