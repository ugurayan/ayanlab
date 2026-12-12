/// US dollar formatting used across the app: `$1,234.50`.
String formatMoney(int cents, {String currency = r'$'}) {
  final negative = cents < 0;
  final abs = cents.abs();
  final whole = (abs ~/ 100).toString();
  final fraction = (abs % 100).toString().padLeft(2, '0');
  final grouped = StringBuffer();
  for (var i = 0; i < whole.length; i++) {
    if (i > 0 && (whole.length - i) % 3 == 0) grouped.write(',');
    grouped.write(whole[i]);
  }
  return '${negative ? '-' : ''}$currency$grouped.$fraction';
}

/// Dollar amount from a decimal value (e.g. hourly wage `32.5`).
String money(double value) => formatMoney((value * 100).round());
