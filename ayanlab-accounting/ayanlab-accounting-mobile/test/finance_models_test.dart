import 'package:flutter_test/flutter_test.dart';

import 'package:ayanlab_accounting_mobile/models/finance_models.dart';
import 'package:ayanlab_accounting_mobile/models/stock_models.dart';

void main() {
  test('supplier parses masked account and round-trips without wiping the address', () {
    final s = Supplier.fromJson({
      'id': 3,
      'name': 'Acme Paper',
      'supplierType': 'BUSINESS',
      'taxId': '123456789',
      'taxIdMasked': '123456789',
      'accountNumber': '••••6789',
      'addressLine1': '1 Market St',
      'currencyCode': 'USD',
      'openingBalance': 250,
      'active': true,
    });
    expect(s.accountNumber, '••••6789');
    expect(s.taxIdMasked, '123456789');
    expect(s.addressLine1, '1 Market St');
    final body = s.toJson();
    expect(body['addressLine1'], '1 Market St');
    expect(body['openingBalance'], 250);
  });

  test('individual supplier exposes only the masked SSN', () {
    final s = Supplier.fromJson({'id': 4, 'name': 'Jane', 'supplierType': 'INDIVIDUAL', 'taxId': '', 'taxIdMasked': '***-**-6789'});
    expect(s.taxId, '');
    expect(s.taxIdMasked, '***-**-6789');
  });

  test('employee exposes only masked SSN', () {
    final e = Employee.fromJson({'id': 1, 'fullName': 'Sam Lee', 'ssnMasked': '***-**-6789', 'active': false});
    expect(e.ssnMasked, '***-**-6789');
    expect(e.active, isFalse);
  });

  test('expense parses amounts, status and payments', () {
    final x = Expense.fromJson({
      'id': 9,
      'number': 'EXP-000009',
      'title': 'Printer paper',
      'supplierId': 4,
      'expenseDate': '2026-12-01',
      'dueDate': '2026-12-31',
      'subtotal': 100,
      'taxAmount': 8.25,
      'total': 108.25,
      'amountPaid': 50,
      'amountDue': 58.25,
      'paymentStatus': 'UNPAID',
      'payments': [
        {'amount': 50, 'paidOn': '2026-12-02', 'method': 'CHECK', 'accountId': 1},
      ],
    });
    expect(x.status, ExpenseStatus.unpaid);
    expect(x.amountDue, 58.25);
    expect(x.payments.single.method, 'CHECK');
    expect(x.supplierId, 4);
    expect(x.employeeId, isNull);
  });

  test('unknown expense status falls back to unpaid; employee-paid is recognised', () {
    expect(ExpenseStatus.parse('EMPLOYEE_PAID'), ExpenseStatus.employeePaid);
    expect(ExpenseStatus.parse('WHATEVER'), ExpenseStatus.unpaid);
    expect(ExpenseStatus.parse(null), ExpenseStatus.unpaid);
  });

  test('check item reports pending state and cleared date', () {
    final pending = CheckItem.fromJson({
      'id': 1, 'direction': 'RECEIVED', 'checkNumber': '1001', 'amount': 300, 'dueDate': '2026-12-10',
      'status': 'PENDING', 'clearedOn': null,
    });
    expect(pending.isPending, isTrue);
    final cleared = CheckItem.fromJson({
      'id': 2, 'direction': 'ISSUED', 'checkNumber': '2002', 'amount': 500, 'dueDate': '2026-12-11',
      'status': 'CLEARED', 'clearedOn': '2026-12-11', 'accountId': 1,
    });
    expect(cleared.isPending, isFalse);
    expect(cleared.clearedOn, '2026-12-11');
  });

  test('cash bank report parses rows and totals', () {
    final r = CashBankReport.fromJson({
      'rows': [
        {'id': 1, 'name': 'Operating Bank', 'accountType': 'BANK', 'inflow': 500, 'outflow': 138.25, 'net': 361.75, 'balance': 1361.75},
      ],
      'totalInflow': 500,
      'totalOutflow': 138.25,
      'netFlow': 361.75,
      'totalBalance': 1361.75,
    });
    expect(r.rows.single.balance, 1361.75);
    expect(r.netFlow, 361.75);
  });

  test('cash flow report parses twelve buckets', () {
    final buckets = List.generate(12, (i) => {
          'label': 'w$i', 'start': '2026-12-20', 'end': '2026-12-26',
          'receipts': 10, 'payments': 4, 'closing': 100 + i,
        });
    final f = CashFlowReport.fromJson({
      'todayBalance': 1361.75, 'overdueReceipts': 0, 'overduePayments': 25, 'buckets': buckets,
    });
    expect(f.buckets, hasLength(12));
    expect(f.buckets.last.closing, 111);
    expect(f.overduePayments, 25);
  });

  test('stock count row parses quantities as doubles', () {
    final row = StockCountRow.fromJson({'productId': 7, 'sku': 'A4-500', 'name': 'A4 Paper Ream', 'unit': 'Each', 'systemQuantity': 10});
    expect(row.productId, 7);
    expect(row.systemQuantity, 10.0);
  });

  test('warehouse and transfer views parse the workflow status', () {
    final w = Warehouse.fromJson({'id': 1, 'name': 'Main', 'displayName': 'Main Warehouse', 'defaultWarehouse': true,
      'code': 'WH-1', 'warehouseType': 'OWN', 'stateCode': 'CA', 'postalCode': '90001', 'countryCode': 'US'});
    expect(w.defaultWarehouse, isTrue);
    expect(w.code, 'WH-1');
    expect(StockStatus.parse('IN_PROGRESS'), StockStatus.inProgress);
    expect(StockStatus.parse('nope'), isNotNull);
  });
}
