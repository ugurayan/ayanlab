import 'package:flutter/widgets.dart';
import 'package:intl/intl.dart';

/// Intl tag for number and date formatting. Languages intl does not know fall back to US English.
String _intlTag(BuildContext context) => Localizations.localeOf(context).toLanguageTag();

/// US-dollar amount in the active language's number format, for example $4,582.39 or $4.582,39.
String money(BuildContext context, num amount) {
  try {
    return NumberFormat.simpleCurrency(locale: _intlTag(context), name: 'USD').format(amount);
  } catch (_) {
    return NumberFormat.simpleCurrency(locale: 'en_US', name: 'USD').format(amount);
  }
}

/// ISO date (YYYY-MM-DD) in the active language, for example Dec 18, 2026.
String shortDate(BuildContext context, String? iso) {
  if (iso == null || iso.isEmpty) return '—';
  final parsed = DateTime.tryParse(iso);
  if (parsed == null) return iso;
  try {
    return DateFormat.yMMMd(_intlTag(context)).format(parsed);
  } catch (_) {
    return DateFormat.yMMMd('en_US').format(parsed);
  }
}

/// Short month and day in the active language, for example Dec 18.
String monthDay(BuildContext context, DateTime d) {
  final tag = _intlTag(context);
  try {
    return DateFormat.MMMd(tag).format(d);
  } catch (_) {
    return DateFormat.MMMd('en_US').format(d);
  }
}

/// Short month name in the active language, for example Dec.
String monthName(BuildContext context, DateTime d) {
  final tag = _intlTag(context);
  try {
    return DateFormat.MMM(tag).format(d);
  } catch (_) {
    return DateFormat.MMM('en_US').format(d);
  }
}
