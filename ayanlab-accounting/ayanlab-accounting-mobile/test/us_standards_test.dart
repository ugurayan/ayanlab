import 'package:flutter_test/flutter_test.dart';

import 'package:ayanlab_accounting_mobile/core/us_standards.dart';

void main() {
  test('amounts use en-US grouping and the quote currency symbol', () {
    expect(usAmount(1234.5, 'USD'), '\$1,234.50');
    expect(usAmount(1234.5, 'EUR'), '€1,234.50');
  });

  test('dates are shown as MM/DD/YYYY and ISO dates round-trip', () {
    expect(usDate('2026-12-20'), '12/20/2026');
    expect(usDate(null), '—');
    expect(isoDate(DateTime(2026, 1, 5)), '2026-01-05');
    expect(isoDate(addDays(DateTime(2026, 12, 25), 7)), '2027-01-01');
  });

  test('every currency code is three letters and unique', () {
    final codes = usCurrencies.map((c) => c.code).toList();
    expect(codes.toSet().length, codes.length);
    for (final c in codes) {
      expect(RegExp(r'^[A-Z]{3}$').hasMatch(c), isTrue, reason: c);
    }
  });
}
