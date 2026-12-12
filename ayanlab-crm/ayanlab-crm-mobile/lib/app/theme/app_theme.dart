import 'package:flutter/material.dart';

/// Brand and module accents. Each module keeps its own colour, the way the reference app colours its sections.
class AppColors {
  static const brand = Color(0xFF2F5BEA);
  static const ink = Color(0xFF1C2433);
  static const muted = Color(0xFF6B7385);
  static const surface = Color(0xFFF4F5F8);
  static const divider = Color(0xFFE3E6EC);
  static const danger = Color(0xFFD64545);
  static const success = Color(0xFF2E9E62);

  static const quotes = Color(0xFFF2C23E);
  static const orders = Color(0xFFEE6A3A);
  static const contacts = Color(0xFF8BC34A);
  static const companies = Color(0xFF4CAF50);
  static const products = Color(0xFF8E3FB8);
  static const attachments = Color(0xFF3FA0E8);
  static const tags = Color(0xFF2E9C8A);
  static const opportunities = Color(0xFFE8A33D);
  static const leads = Color(0xFF5C6BC0);
  static const activities = Color(0xFF1E88E5);
  static const tickets = Color(0xFFEF5350);
  static const forms = Color(0xFF7E57C2);
  static const feed = Color(0xFF42A5F5);
  static const goals = Color(0xFF66BB6A);
  static const contracts = Color(0xFF8D6E63);
  static const dashboard = Color(0xFF2F5BEA);
  static const admin = Color(0xFF8A94A6);
  static const access = Color(0xFF607D8B);
}

ThemeData buildTheme() {
  final base = ThemeData(
    useMaterial3: true,
    colorScheme: ColorScheme.fromSeed(seedColor: AppColors.brand, surface: Colors.white),
    scaffoldBackgroundColor: Colors.white,
  );
  return base.copyWith(
    textTheme: base.textTheme.apply(bodyColor: AppColors.ink, displayColor: AppColors.ink),
    appBarTheme: const AppBarTheme(
      backgroundColor: Colors.white,
      foregroundColor: AppColors.ink,
      elevation: 0,
      scrolledUnderElevation: 0.5,
      centerTitle: true,
      titleTextStyle: TextStyle(color: AppColors.ink, fontSize: 18, fontWeight: FontWeight.w700),
    ),
    dividerTheme: const DividerThemeData(color: AppColors.divider, space: 1, thickness: 1),
    inputDecorationTheme: const InputDecorationTheme(
      border: InputBorder.none,
      contentPadding: EdgeInsets.symmetric(vertical: 14),
      labelStyle: TextStyle(color: AppColors.muted),
    ),
    snackBarTheme: const SnackBarThemeData(behavior: SnackBarBehavior.floating),
    switchTheme: SwitchThemeData(
      thumbColor: const WidgetStatePropertyAll(Colors.white),
      trackColor: WidgetStateProperty.resolveWith(
        (s) => s.contains(WidgetState.selected) ? AppColors.success : AppColors.divider,
      ),
      trackOutlineColor: const WidgetStatePropertyAll(Colors.transparent),
    ),
  );
}
