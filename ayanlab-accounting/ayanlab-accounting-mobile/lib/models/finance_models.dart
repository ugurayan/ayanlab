// Tedarikçi, çalışan, gider, kasa hareketi, çek ve finans raporu modelleri (web UI ile aynı alanlar).

double _fnum(dynamic v) => v == null ? 0 : (v as num).toDouble();

String _fstr(dynamic v) => v == null ? '' : v.toString();

class Supplier {
  final int id;
  final String name;
  final String companyName;
  final String supplierType;
  final String taxId;
  /// EIN tam, bireysel tedarikçide yalnızca "***-**-1234".
  final String taxIdMasked;
  final String email;
  final String phone;
  final String addressLine1;
  final String city;
  final String stateCode;
  final String postalCode;
  final String routingNumber;
  final String accountNumber;
  final String currencyCode;
  final double openingBalance;
  final bool active;

  const Supplier({
    required this.id,
    required this.name,
    this.companyName = '',
    this.supplierType = 'BUSINESS',
    this.taxId = '',
    this.taxIdMasked = '',
    this.email = '',
    this.phone = '',
    this.addressLine1 = '',
    this.city = '',
    this.stateCode = '',
    this.postalCode = '',
    this.routingNumber = '',
    this.accountNumber = '',
    this.currencyCode = 'USD',
    this.openingBalance = 0,
    this.active = true,
  });

  factory Supplier.fromJson(Map<String, dynamic> j) => Supplier(
        id: (j['id'] as num).toInt(),
        name: _fstr(j['name']),
        companyName: _fstr(j['companyName']),
        supplierType: _fstr(j['supplierType']).isEmpty ? 'BUSINESS' : _fstr(j['supplierType']),
        taxId: _fstr(j['taxId']),
        taxIdMasked: _fstr(j['taxIdMasked']),
        email: _fstr(j['email']),
        phone: _fstr(j['phone']),
        addressLine1: _fstr(j['addressLine1']),
        city: _fstr(j['city']),
        stateCode: _fstr(j['stateCode']),
        postalCode: _fstr(j['postalCode']),
        routingNumber: _fstr(j['routingNumber']),
        accountNumber: _fstr(j['accountNumber']),
        currencyCode: _fstr(j['currencyCode']).isEmpty ? 'USD' : _fstr(j['currencyCode']),
        openingBalance: _fnum(j['openingBalance']),
        active: j['active'] as bool? ?? true,
      );

  /// Gönderilecek gövde. Maskeli hesap numarası ("••••1234") geri gider; sunucu mevcut değeri korur.
  Map<String, dynamic> toJson() => {
        'name': name,
        'companyName': companyName,
        'supplierType': supplierType,
        'taxId': taxId,
        'email': email,
        'phone': phone,
        'fax': '',
        'addressLine1': addressLine1,
        'city': city,
        'stateCode': stateCode,
        'postalCode': postalCode,
        'routingNumber': routingNumber,
        'accountNumber': accountNumber,
        'currencyCode': currencyCode,
        'rateType': 'BUY',
        'openingBalance': openingBalance,
        'contacts': <Map<String, dynamic>>[],
      };
}

class Employee {
  final int id;
  final String fullName;
  final String email;
  final String ssnMasked;
  final String category;
  final bool active;

  const Employee({
    required this.id,
    required this.fullName,
    this.email = '',
    this.ssnMasked = '',
    this.category = '',
    this.active = true,
  });

  factory Employee.fromJson(Map<String, dynamic> j) => Employee(
        id: (j['id'] as num).toInt(),
        fullName: _fstr(j['fullName']),
        email: _fstr(j['email']),
        ssnMasked: _fstr(j['ssnMasked']),
        category: _fstr(j['category']),
        active: j['active'] as bool? ?? true,
      );
}

/// Gider ödeme durumu. Wire değerleri: UNPAID, PAID, EMPLOYEE_PAID.
enum ExpenseStatus {
  unpaid('UNPAID'),
  paid('PAID'),
  employeePaid('EMPLOYEE_PAID');

  const ExpenseStatus(this.wire);
  final String wire;

  static ExpenseStatus parse(String? v) =>
      ExpenseStatus.values.firstWhere((e) => e.wire == v, orElse: () => ExpenseStatus.unpaid);
}

class ExpensePayment {
  final double amount;
  final String paidOn;
  final String method;

  const ExpensePayment({required this.amount, required this.paidOn, required this.method});

  factory ExpensePayment.fromJson(Map<String, dynamic> j) => ExpensePayment(
        amount: _fnum(j['amount']),
        paidOn: _fstr(j['paidOn']),
        method: _fstr(j['method']),
      );
}

class Expense {
  final int id;
  final String number;
  final String title;
  final int? supplierId;
  final int? employeeId;
  final String category;
  final String expenseDate;
  final String? dueDate;
  final double subtotal;
  final double taxAmount;
  final double total;
  final double amountPaid;
  final double amountDue;
  final ExpenseStatus status;
  final List<ExpensePayment> payments;

  const Expense({
    required this.id,
    required this.number,
    required this.title,
    this.supplierId,
    this.employeeId,
    this.category = '',
    required this.expenseDate,
    this.dueDate,
    this.subtotal = 0,
    this.taxAmount = 0,
    this.total = 0,
    this.amountPaid = 0,
    this.amountDue = 0,
    this.status = ExpenseStatus.unpaid,
    this.payments = const [],
  });

  factory Expense.fromJson(Map<String, dynamic> j) => Expense(
        id: (j['id'] as num).toInt(),
        number: _fstr(j['number']),
        title: _fstr(j['title']),
        supplierId: (j['supplierId'] as num?)?.toInt(),
        employeeId: (j['employeeId'] as num?)?.toInt(),
        category: _fstr(j['category']),
        expenseDate: _fstr(j['expenseDate']),
        dueDate: j['dueDate'] as String?,
        subtotal: _fnum(j['subtotal']),
        taxAmount: _fnum(j['taxAmount']),
        total: _fnum(j['total']),
        amountPaid: _fnum(j['amountPaid']),
        amountDue: _fnum(j['amountDue']),
        status: ExpenseStatus.parse(j['paymentStatus'] as String?),
        payments: ((j['payments'] as List?) ?? const [])
            .map((e) => ExpensePayment.fromJson(e as Map<String, dynamic>))
            .toList(),
      );
}

class CashTxn {
  final int id;
  final String direction;
  final double amount;
  final String txnDate;
  final String description;

  const CashTxn({required this.id, required this.direction, required this.amount, required this.txnDate, this.description = ''});

  factory CashTxn.fromJson(Map<String, dynamic> j) => CashTxn(
        id: (j['id'] as num).toInt(),
        direction: _fstr(j['direction']),
        amount: _fnum(j['amount']),
        txnDate: _fstr(j['txnDate']),
        description: _fstr(j['description']),
      );
}

/// Çek durumu: PENDING, CLEARED, BOUNCED.
class CheckItem {
  final int id;
  final String direction;
  final String checkNumber;
  final String bankName;
  final String partyName;
  final double amount;
  final String dueDate;
  final int? accountId;
  final String status;
  final String? clearedOn;

  const CheckItem({
    required this.id,
    required this.direction,
    required this.checkNumber,
    this.bankName = '',
    this.partyName = '',
    required this.amount,
    required this.dueDate,
    this.accountId,
    this.status = 'PENDING',
    this.clearedOn,
  });

  bool get isPending => status == 'PENDING';

  factory CheckItem.fromJson(Map<String, dynamic> j) => CheckItem(
        id: (j['id'] as num).toInt(),
        direction: _fstr(j['direction']),
        checkNumber: _fstr(j['checkNumber']),
        bankName: _fstr(j['bankName']),
        partyName: _fstr(j['partyName']),
        amount: _fnum(j['amount']),
        dueDate: _fstr(j['dueDate']),
        accountId: (j['accountId'] as num?)?.toInt(),
        status: _fstr(j['status']).isEmpty ? 'PENDING' : _fstr(j['status']),
        clearedOn: j['clearedOn'] as String?,
      );
}

class CashBankRow {
  final int id;
  final String name;
  final String accountType;
  final double inflow;
  final double outflow;
  final double net;
  final double balance;

  const CashBankRow({
    required this.id,
    required this.name,
    required this.accountType,
    required this.inflow,
    required this.outflow,
    required this.net,
    required this.balance,
  });

  factory CashBankRow.fromJson(Map<String, dynamic> j) => CashBankRow(
        id: (j['id'] as num).toInt(),
        name: _fstr(j['name']),
        accountType: _fstr(j['accountType']),
        inflow: _fnum(j['inflow']),
        outflow: _fnum(j['outflow']),
        net: _fnum(j['net']),
        balance: _fnum(j['balance']),
      );
}

class CashBankReport {
  final List<CashBankRow> rows;
  final double totalInflow;
  final double totalOutflow;
  final double netFlow;
  final double totalBalance;

  const CashBankReport({
    required this.rows,
    required this.totalInflow,
    required this.totalOutflow,
    required this.netFlow,
    required this.totalBalance,
  });

  factory CashBankReport.fromJson(Map<String, dynamic> j) => CashBankReport(
        rows: ((j['rows'] as List?) ?? const []).map((e) => CashBankRow.fromJson(e as Map<String, dynamic>)).toList(),
        totalInflow: _fnum(j['totalInflow']),
        totalOutflow: _fnum(j['totalOutflow']),
        netFlow: _fnum(j['netFlow']),
        totalBalance: _fnum(j['totalBalance']),
      );
}

class CashFlowBucket {
  final String label;
  final String start;
  final String end;
  final double receipts;
  final double payments;
  final double closing;

  const CashFlowBucket({
    required this.label,
    required this.start,
    required this.end,
    required this.receipts,
    required this.payments,
    required this.closing,
  });

  factory CashFlowBucket.fromJson(Map<String, dynamic> j) => CashFlowBucket(
        label: _fstr(j['label']),
        start: _fstr(j['start']),
        end: _fstr(j['end']),
        receipts: _fnum(j['receipts']),
        payments: _fnum(j['payments']),
        closing: _fnum(j['closing']),
      );
}

class CashFlowReport {
  final double todayBalance;
  final double overdueReceipts;
  final double overduePayments;
  final List<CashFlowBucket> buckets;

  const CashFlowReport({
    required this.todayBalance,
    required this.overdueReceipts,
    required this.overduePayments,
    required this.buckets,
  });

  factory CashFlowReport.fromJson(Map<String, dynamic> j) => CashFlowReport(
        todayBalance: _fnum(j['todayBalance']),
        overdueReceipts: _fnum(j['overdueReceipts']),
        overduePayments: _fnum(j['overduePayments']),
        buckets: ((j['buckets'] as List?) ?? const []).map((e) => CashFlowBucket.fromJson(e as Map<String, dynamic>)).toList(),
      );
}

class StockCountRow {
  final int productId;
  final String sku;
  final String name;
  final String unit;
  final double systemQuantity;

  const StockCountRow({
    required this.productId,
    required this.sku,
    required this.name,
    required this.unit,
    required this.systemQuantity,
  });

  factory StockCountRow.fromJson(Map<String, dynamic> j) => StockCountRow(
        productId: (j['productId'] as num).toInt(),
        sku: _fstr(j['sku']),
        name: _fstr(j['name']),
        unit: _fstr(j['unit']),
        systemQuantity: _fnum(j['systemQuantity']),
      );
}
