import 'package:flutter_test/flutter_test.dart';
import 'package:ayanlab_accounting_mobile/core/i18n/locale_notifier.dart';
import 'package:ayanlab_accounting_mobile/core/l10n/app_localizations.dart';
import 'package:ayanlab_accounting_mobile/models/models.dart';
import 'package:ayanlab_accounting_mobile/screens/dashboard_screen.dart';

void main() {
  overdueAndReportTests();
  dashboardStatsTests();
  test('Invoice parses backend JSON and knows payable state', () {
    final inv = Invoice.fromJson({
      'id': 1,
      'number': 'INV-2026-00001',
      'status': 'SENT',
      'issueDate': '2026-12-18',
      'shipState': 'CA',
      'taxTotal': 14.5,
      'total': 264.5,
      'balanceDue': 264.5,
    });
    expect(inv.isPayable, isTrue);
    expect(inv.isDraft, isFalse);
    expect(inv.total, 264.5);
  });

  test('DraftLine computes amount and serializes', () {
    final l = DraftLine(description: 'Consulting', quantity: 2, unitPrice: 100);
    expect(l.amount, 200);
    expect(l.toJson()['quantity'], 2);
  });

  test('every supported language has a picker name and an ARB pack', () {
    expect(LocaleNotifier.supportedTags.length, 25);
    final packs = AppLocalizations.supportedLocales.map((l) => l.languageCode).toSet();
    for (final tag in LocaleNotifier.supportedTags) {
      expect(LocaleNotifier.displayNames.containsKey(tag), isTrue, reason: 'name for $tag');
      expect(packs, contains(tag), reason: 'ARB pack for $tag');
    }
  });
}

void overdueAndReportTests() {
  test('overdue only when issued, owed and past due', () {
    final late = Invoice.fromJson({
      'id': 1, 'number': 'INV-1', 'status': 'SENT', 'issueDate': '2026-11-01', 'dueDate': '2026-11-30',
      'shipState': 'CA', 'taxTotal': 1, 'total': 10, 'balanceDue': 10,
    });
    expect(late.isOverdue(DateTime(2026, 12, 18)), isTrue);
    expect(late.isOverdue(DateTime(2026, 11, 30)), isFalse);

    final paid = Invoice.fromJson({
      'id': 2, 'number': 'INV-2', 'status': 'PAID', 'issueDate': '2026-11-01', 'dueDate': '2026-11-30',
      'shipState': 'CA', 'taxTotal': 0, 'total': 10, 'balanceDue': 0,
    });
    expect(paid.isOverdue(DateTime(2026, 12, 18)), isFalse);
  });

  test('sales tax report row parses', () {
    final row = SalesTaxRow.fromJson({
      'state': 'CA', 'invoiceCount': 2, 'salesSubtotal': 2400, 'stateTax': 174, 'localTax': 0, 'taxTotal': 174,
    });
    expect(row.state, 'CA');
    expect(row.invoiceCount, 2);
    expect(row.taxTotal, 174);
  });
}

void dashboardStatsTests() {
  test('dashboard stats match web definitions', () {
    final today = DateTime(2026, 12, 18);
    Invoice inv(int id, String status, String issue, String? due, double total, double paid, String? state, double tax) =>
        Invoice.fromJson({
          'id': id, 'number': 'INV-$id', 'status': status, 'issueDate': issue, 'dueDate': due,
          'shipState': state, 'taxTotal': tax, 'total': total, 'balanceDue': total - paid, 'amountPaid': paid,
        });
    final items = [
      inv(1, 'DRAFT', '2026-12-01', '2026-12-31', 100, 0, 'TX', 6),
      inv(2, 'SENT', '2026-11-01', '2026-11-30', 200, 0, 'CA', 14.5),
      inv(3, 'PARTIALLY_PAID', '2026-12-05', '2027-01-05', 300, 100, 'CA', 21.75),
      inv(4, 'PAID', '2026-12-02', '2026-12-20', 400, 400, 'WA', 26),
      inv(5, 'VOID', '2026-12-03', '2026-12-20', 500, 0, 'NY', 0),
    ];
    final s = DashboardStats.from(items, today);
    expect(s.issuedCount, 3);                // draft and void excluded
    expect(s.unpaid, closeTo(400, 0.001));   // open balances: SENT 200 + PARTIALLY_PAID 200
    expect(s.overdue, closeTo(200, 0.001));  // only SENT with due 2026-11-30
    expect(s.collectedShare, closeTo(500 / 900, 0.0001));
    expect(s.byState.first.key, 'CA');       // CA 36.25 > WA 26
    expect(s.months.last.invoiced, closeTo(700, 0.001)); // Dec: 300 + 400
    expect(s.weeks.length, 12);
  });
}
