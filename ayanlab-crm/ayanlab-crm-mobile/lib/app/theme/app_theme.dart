import 'package:flutter/material.dart';

/// ayanlab CRM palette: one restrained teal brand with slate neutrals.
/// Every module shares the brand accent so lists and navigation read as one system.
class AppColors {
  static const brand = Color(0xFF0F766E);
  static const brandSoft = Color(0xFFCCEBE7);
  static const ink = Color(0xFF0F172A);
  static const muted = Color(0xFF64748B);
  static const surface = Color(0xFFF1F5F9);
  static const divider = Color(0xFFE2E8F0);
  static const danger = Color(0xFFB42318);
  static const success = Color(0xFF15803D);

  /// Left navigation drawer. Icons share one tone; only the selected entry is highlighted.
  static const navBackground = Color(0xFF0B1F24);
  static const navIcon = Color(0xFF9FB7BC);
  static const navText = Color(0xFFE6EEF0);
  static const navSelected = Color(0xFF5EEAD4);
  static const navSelectedFill = Color(0x2A2DD4BF);
  static const navDivider = Color(0x1FFFFFFF);

  // Module accents. All modules use the brand colour; admin areas use slate.
  static const quotes = brand;
  static const orders = brand;
  static const contacts = brand;
  static const companies = brand;
  static const products = brand;
  static const attachments = brand;
  static const tags = brand;
  static const opportunities = brand;
  static const leads = brand;
  static const activities = brand;
  static const tickets = brand;
  static const forms = brand;
  static const feed = brand;
  static const goals = brand;
  static const contracts = brand;
  static const dashboard = brand;
  static const admin = Color(0xFF475569);
  static const access = Color(0xFF475569);
}

ThemeData buildTheme() {
  final base = ThemeData(
    useMaterial3: true,
    colorScheme: ColorScheme.fromSeed(
      seedColor: AppColors.brand,
      primary: AppColors.brand,
      surface: Colors.white,
    ),
    scaffoldBackgroundColor: Colors.white,
  );
  return base.copyWith(
    textTheme: base.textTheme.apply(bodyColor: AppColors.ink, displayColor: AppColors.ink),
    appBarTheme: const AppBarTheme(
      backgroundColor: Colors.white,
      foregroundColor: AppColors.ink,
      iconTheme: IconThemeData(color: AppColors.brand),
      actionsIconTheme: IconThemeData(color: AppColors.brand),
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
        (s) => s.contains(WidgetState.selected) ? AppColors.brand : AppColors.divider,
      ),
      trackOutlineColor: const WidgetStatePropertyAll(Colors.transparent),
    ),
  );
}
