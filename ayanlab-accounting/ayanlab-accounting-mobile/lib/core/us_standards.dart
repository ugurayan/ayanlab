import 'package:intl/intl.dart';

/// ABD standartları: para birimi listesi, eyaletler ve tutar/tarih biçimi (teklif ekranı).
class CurrencyOption {
  const CurrencyOption(this.code, this.name);
  final String code;
  final String name;
}

const usCurrencies = <CurrencyOption>[
  CurrencyOption('USD', 'US Dollar'),
  CurrencyOption('EUR', 'Euro'),
  CurrencyOption('GBP', 'British Pound'),
  CurrencyOption('CAD', 'Canadian Dollar'),
  CurrencyOption('MXN', 'Mexican Peso'),
  CurrencyOption('TRY', 'Turkish Lira'),
  CurrencyOption('JPY', 'Japanese Yen'),
  CurrencyOption('CNY', 'Chinese Yuan'),
  CurrencyOption('INR', 'Indian Rupee'),
  CurrencyOption('AUD', 'Australian Dollar'),
  CurrencyOption('CHF', 'Swiss Franc'),
];

const usStates = <(String, String)>[
  ('AL', 'Alabama'), ('AK', 'Alaska'), ('AZ', 'Arizona'), ('AR', 'Arkansas'), ('CA', 'California'),
  ('CO', 'Colorado'), ('CT', 'Connecticut'), ('DE', 'Delaware'), ('DC', 'District of Columbia'), ('FL', 'Florida'),
  ('GA', 'Georgia'), ('HI', 'Hawaii'), ('ID', 'Idaho'), ('IL', 'Illinois'), ('IN', 'Indiana'), ('IA', 'Iowa'),
  ('KS', 'Kansas'), ('KY', 'Kentucky'), ('LA', 'Louisiana'), ('ME', 'Maine'), ('MD', 'Maryland'),
  ('MA', 'Massachusetts'), ('MI', 'Michigan'), ('MN', 'Minnesota'), ('MS', 'Mississippi'), ('MO', 'Missouri'),
  ('MT', 'Montana'), ('NE', 'Nebraska'), ('NV', 'Nevada'), ('NH', 'New Hampshire'), ('NJ', 'New Jersey'),
  ('NM', 'New Mexico'), ('NY', 'New York'), ('NC', 'North Carolina'), ('ND', 'North Dakota'), ('OH', 'Ohio'),
  ('OK', 'Oklahoma'), ('OR', 'Oregon'), ('PA', 'Pennsylvania'), ('RI', 'Rhode Island'), ('SC', 'South Carolina'),
  ('SD', 'South Dakota'), ('TN', 'Tennessee'), ('TX', 'Texas'), ('UT', 'Utah'), ('VT', 'Vermont'),
  ('VA', 'Virginia'), ('WA', 'Washington'), ('WV', 'West Virginia'), ('WI', 'Wisconsin'), ('WY', 'Wyoming'),
];

/// Tutar en-US biçimiyle: $1,234.56, €1,234.56.
String usAmount(num amount, String currency) {
  try {
    return NumberFormat.simpleCurrency(locale: 'en_US', name: currency).format(amount);
  } catch (_) {
    return '$currency ${NumberFormat('#,##0.00', 'en_US').format(amount)}';
  }
}

/// ISO tarih (YYYY-MM-DD) → MM/DD/YYYY.
String usDate(String? iso) {
  if (iso == null || iso.isEmpty) return '—';
  final parts = iso.split('-');
  return parts.length == 3 ? '${parts[1]}/${parts[2]}/${parts[0]}' : iso;
}

String isoDate(DateTime d) =>
    '${d.year.toString().padLeft(4, '0')}-${d.month.toString().padLeft(2, '0')}-${d.day.toString().padLeft(2, '0')}';

DateTime addDays(DateTime d, int days) => DateTime(d.year, d.month, d.day + days);
