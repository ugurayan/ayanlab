import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../core/l10n/app_localizations.dart';

export '../../core/format/money.dart';

/// Visual language shared by the staffing screens.
/// Stitch "VardiyaPro" / Cobalt Crisp design tokens.
class S {
  S._();

  // Brand
  static const accent = Color(0xFF0037B0); // primary
  static const accentContainer = Color(0xFF1D4ED8); // primary-container
  static const secondary = Color(0xFF4D5B94);
  static const accentSoft = Color(0xFFE0E7FF); // secondary-container
  static const tertiary = Color(0xFF7F2500);
  static const tertiarySoft = Color(0xFFFFDBCF); // tertiary-container
  static const sky = Color(0xFF0EA5E9); // accent
  static const green = Color(0xFF15803D); // success
  static const greenSoft = Color(0xFFDCFCE7); // success-container
  static const warning = Color(0xFFB45309);
  static const warningSoft = Color(0xFFFEF3C7);
  static const danger = Color(0xFFBA1A1A); // error
  static const dangerSoft = Color(0xFFFFDAD6); // error-container
  static const outline = Color(0xFF64748B);
  static const surfaceToken = Color(0xFFF8FAFC);
  static const surfaceContainer = Color(0xFFE8EEF5);
  static const surfaceBright = Color(0xFFFFFFFF);

  static bool dark(BuildContext context) =>
      Theme.of(context).brightness == Brightness.dark;

  static Color bg(BuildContext context) =>
      dark(context) ? const Color(0xFF11131B) : surfaceBright;

  static Color ink(BuildContext context) =>
      dark(context) ? const Color(0xFFE2E1ED) : const Color(0xFF1A1B23);

  static Color muted(BuildContext context) =>
      dark(context) ? const Color(0xFFC4C5D7) : const Color(0xFF434655);

  static Color line(BuildContext context) =>
      dark(context) ? const Color(0xFF434655) : const Color(0xFFCBD5E1);

  static Color field(BuildContext context) =>
      dark(context) ? const Color(0xFF1A1B23) : surfaceContainer;

  static Color chip(BuildContext context) =>
      dark(context) ? const Color(0xFF282932) : const Color(0xFFE2E8F0);

  static Color surface(BuildContext context) =>
      dark(context) ? const Color(0xFF1A1B23) : surfaceToken;

  static List<BoxShadow> cardShadow(BuildContext context) => [
        BoxShadow(
          color: const Color(0xFF0F172A)
              .withValues(alpha: dark(context) ? 0.35 : 0.06),
          blurRadius: 8,
          offset: const Offset(0, 2),
        ),
      ];

  static TextStyle title(BuildContext context) => TextStyle(
        color: ink(context),
        fontSize: 17,
        fontWeight: FontWeight.w600,
        letterSpacing: -0.2,
      );

  static TextStyle section(BuildContext context) => TextStyle(
        color: ink(context),
        fontSize: 16,
        fontWeight: FontWeight.w700,
      );

  static TextStyle body(BuildContext context) => TextStyle(
        color: ink(context),
        fontSize: 15,
        height: 1.35,
      );

  static TextStyle caption(BuildContext context) => TextStyle(
        color: muted(context),
        fontSize: 13,
        height: 1.35,
      );

  static TextStyle mono(BuildContext context) => TextStyle(
        color: ink(context),
        fontSize: 14,
        fontWeight: FontWeight.w500,
        fontFeatures: const [FontFeature.tabularFigures()],
      );
}

InputDecoration staffField(
  BuildContext context, {
  String? hint,
  bool filled = false,
}) {
  final border = OutlineInputBorder(
    borderRadius: BorderRadius.circular(12),
    borderSide: BorderSide(color: S.line(context)),
  );
  return InputDecoration(
    hintText: hint,
    hintStyle: TextStyle(color: S.muted(context), fontSize: 15),
    filled: filled,
    fillColor: filled ? S.field(context) : S.bg(context),
    isDense: true,
    contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
    border: border,
    enabledBorder: border,
    focusedBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
      borderSide: const BorderSide(color: S.accent, width: 1.4),
    ),
  );
}


String hhmm(int minutes) {
  final m = minutes.clamp(0, 24 * 60);
  final h = (m ~/ 60).toString().padLeft(2, '0');
  final min = (m % 60).toString().padLeft(2, '0');
  return '$h:$min';
}

String breakLabel(AppLocalizations loc, int minutes) {
  if (minutes <= 0) return loc.breakNone;
  if (minutes % 60 == 0) return loc.breakHours(minutes ~/ 60);
  return loc.breakMinutes(minutes);
}

/// Formats with the active app locale; falls back to English for unsupported locales.
String _fmt(String pattern, DateTime date) {
  try {
    return DateFormat(pattern, Intl.getCurrentLocale()).format(date);
  } catch (_) {
    return DateFormat(pattern, 'en').format(date);
  }
}

String monthName(DateTime date) => _fmt('MMMM', date);

String monthShort(DateTime date) => _fmt('MMM', date);

String weekdayName(DateTime date) => _fmt('EEEE', date);

String weekdayShort(DateTime date) => _fmt('E', date);

String weekdayNarrow(DateTime date) => _fmt('EEEEE', date);

String longDate(DateTime date) =>
    '${weekdayName(date)}, ${date.day} ${monthName(date)}';

String dayMonth(DateTime date) => '${date.day} ${monthShort(date)}';
