import 'package:ayanlab_hrm_mobile/core/format/money.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('money uses US dollars with comma grouping', () {
    expect(formatMoney(482000), r'$4,820.00');
    expect(formatMoney(5), r'$0.05');
    expect(formatMoney(-127550), r'-$1,275.50');
    expect(money(4315.25), r'$4,315.25');
    expect(money(32), r'$32.00');
    expect(money(1275.5), r'$1,275.50');
  });
}
