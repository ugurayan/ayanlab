import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../features/staffing/staffing_theme.dart';

/// App-wide light and dark themes (Material 3), aligned with Stitch
/// "VardiyaPro" Cobalt Crisp tokens.
class AppTheme {
  AppTheme._();

  static const Color accent = S.accent;
  static const Color ink = Color(0xFF1A1B23);
  static const Color muted = Color(0xFF434655);
  static const Color line = Color(0xFFCBD5E1);
  static const Color surface = S.surfaceToken;

  static ThemeData get light => _theme(Brightness.light);

  static ThemeData get dark => _theme(Brightness.dark);

  static ThemeData _theme(Brightness brightness) {
    final dark = brightness == Brightness.dark;
    final scheme = ColorScheme(
      brightness: brightness,
      primary: accent,
      onPrimary: Colors.white,
      primaryContainer: S.accentContainer,
      onPrimaryContainer: Colors.white,
      secondary: dark ? const Color(0xFFB7C4FF) : S.secondary,
      onSecondary: dark ? const Color(0xFF1D2C63) : Colors.white,
      secondaryContainer: dark ? const Color(0xFF2A3566) : S.accentSoft,
      onSecondaryContainer: dark ? const Color(0xFFDCE1FF) : S.accent,
      tertiary: S.tertiary,
      onTertiary: Colors.white,
      tertiaryContainer: S.tertiarySoft,
      onTertiaryContainer: S.tertiary,
      error: S.danger,
      onError: Colors.white,
      errorContainer: S.dangerSoft,
      onErrorContainer: S.danger,
      surface: dark ? const Color(0xFF11131B) : S.surfaceBright,
      onSurface: dark ? const Color(0xFFE2E1ED) : ink,
      surfaceContainerHighest:
          dark ? const Color(0xFF33343D) : S.surfaceContainer,
      outline: dark ? const Color(0xFF8B90A5) : S.outline,
      outlineVariant: dark ? const Color(0xFF434655) : line,
    );

    final base = dark ? const Color(0xFFE2E1ED) : ink;
    final canvas = dark ? const Color(0xFF11131B) : S.surfaceToken;
    final card = dark ? const Color(0xFF1A1B23) : S.surfaceBright;
    final field = dark ? const Color(0xFF1A1B23) : S.surfaceContainer;
    final hairline = dark ? const Color(0xFF434655) : line;

    final textTheme = TextTheme(
      headlineSmall: TextStyle(
        color: base,
        fontWeight: FontWeight.w700,
        letterSpacing: -0.3,
        fontSize: 22,
      ),
      titleLarge: TextStyle(
        color: base,
        fontWeight: FontWeight.w600,
        letterSpacing: -0.2,
        fontSize: 17,
      ),
      titleMedium: TextStyle(
        color: base,
        fontWeight: FontWeight.w600,
        fontSize: 16,
      ),
      bodyLarge: TextStyle(color: base, fontSize: 15, height: 1.4),
      bodyMedium: TextStyle(color: base, fontSize: 14, height: 1.4),
      labelLarge: TextStyle(
        color: base,
        fontWeight: FontWeight.w700,
        letterSpacing: 0.4,
        fontSize: 14,
      ),
    );

    return ThemeData(
      useMaterial3: true,
      brightness: brightness,
      colorScheme: scheme,
      scaffoldBackgroundColor: canvas,
      canvasColor: canvas,
      cardColor: card,
      textTheme: textTheme,
      dividerColor: hairline,
      appBarTheme: AppBarTheme(
        centerTitle: true,
        backgroundColor: canvas,
        foregroundColor: base,
        elevation: 0,
        scrolledUnderElevation: 0,
        surfaceTintColor: Colors.transparent,
        titleTextStyle: textTheme.titleLarge,
        systemOverlayStyle:
            dark ? SystemUiOverlayStyle.light : SystemUiOverlayStyle.dark,
      ),
      navigationBarTheme: NavigationBarThemeData(
        height: 68,
        backgroundColor: card,
        elevation: 0,
        surfaceTintColor: Colors.transparent,
        indicatorColor: accent.withValues(alpha: 0.12),
        labelTextStyle: WidgetStateProperty.resolveWith((states) {
          final selected = states.contains(WidgetState.selected);
          return TextStyle(
            fontSize: 12,
            fontWeight: selected ? FontWeight.w600 : FontWeight.w500,
            color: selected ? accent : muted,
          );
        }),
        iconTheme: WidgetStateProperty.resolveWith((states) {
          final selected = states.contains(WidgetState.selected);
          return IconThemeData(
            color: selected ? accent : muted,
            size: 22,
          );
        }),
      ),
      switchTheme: SwitchThemeData(
        thumbColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) return Colors.white;
          return Colors.white;
        }),
        trackColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) return accent;
          return hairline;
        }),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: field,
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: hairline),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: hairline),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: accent, width: 1.4),
        ),
        hintStyle: TextStyle(
          color: dark ? const Color(0xFFC4C5D7) : muted,
          fontSize: 15,
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: accent,
          textStyle: const TextStyle(fontWeight: FontWeight.w600),
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: accent,
          foregroundColor: Colors.white,
          minimumSize: const Size.fromHeight(48),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(999),
          ),
          textStyle: const TextStyle(
            fontWeight: FontWeight.w700,
            letterSpacing: 0.2,
          ),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: base,
          minimumSize: const Size.fromHeight(48),
          side: BorderSide(color: hairline),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(999),
          ),
          textStyle: const TextStyle(
            fontWeight: FontWeight.w700,
            letterSpacing: 0.2,
          ),
        ),
      ),
      cardTheme: CardThemeData(
        color: card,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(14),
          side: BorderSide(color: hairline),
        ),
        margin: EdgeInsets.zero,
      ),
      listTileTheme: ListTileThemeData(
        contentPadding: const EdgeInsets.symmetric(horizontal: 16),
        iconColor: base,
      ),
      tabBarTheme: TabBarThemeData(
        labelColor: accent,
        unselectedLabelColor: muted,
        indicatorColor: accent,
        indicatorSize: TabBarIndicatorSize.label,
        labelStyle: const TextStyle(fontWeight: FontWeight.w700, fontSize: 14),
        unselectedLabelStyle:
            const TextStyle(fontWeight: FontWeight.w500, fontSize: 14),
      ),
    );
  }
}
