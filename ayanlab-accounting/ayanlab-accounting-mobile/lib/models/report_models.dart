class SalesReportRow {
  final int id;
  final String number;
  final String issueDate;
  final String customer;
  final String status;
  final double subtotal;
  final double total;

  SalesReportRow({required this.id, required this.number, required this.issueDate, required this.customer,
      required this.status, required this.subtotal, required this.total});

  factory SalesReportRow.fromJson(Map<String, dynamic> j) => SalesReportRow(
        id: (j['id'] as num).toInt(),
        number: j['number'] as String,
        issueDate: j['issueDate'] as String,
        customer: j['customer'] as String,
        status: j['status'] as String,
        subtotal: (j['subtotal'] as num).toDouble(),
        total: (j['total'] as num).toDouble(),
      );
}

class SalesReport {
  final List<SalesReportRow> rows;
  final double totalSubtotal;
  final double totalAmount;

  SalesReport({required this.rows, required this.totalSubtotal, required this.totalAmount});

  factory SalesReport.fromJson(Map<String, dynamic> j) => SalesReport(
        rows: (j['rows'] as List).map((e) => SalesReportRow.fromJson(e as Map<String, dynamic>)).toList(),
        totalSubtotal: ((j['totals'] as Map)['subtotal'] as num).toDouble(),
        totalAmount: ((j['totals'] as Map)['total'] as num).toDouble(),
      );
}

class AgingBucket {
  final String key;
  final int count;
  final double amount;
  AgingBucket({required this.key, required this.count, required this.amount});
}

class CollectionsReport {
  final List<AgingBucket> buckets;
  final double unplanned;
  final double overdue;
  final double collected;
  final int averageOverdueDays;

  CollectionsReport({required this.buckets, required this.unplanned, required this.overdue,
      required this.collected, required this.averageOverdueDays});

  factory CollectionsReport.fromJson(Map<String, dynamic> j) => CollectionsReport(
        buckets: (j['buckets'] as List)
            .map((e) => AgingBucket(
                key: (e as Map)['key'] as String,
                count: (e['count'] as num).toInt(),
                amount: (e['amount'] as num).toDouble()))
            .toList(),
        unplanned: (j['unplanned'] as num).toDouble(),
        overdue: (j['overdue'] as num).toDouble(),
        collected: (j['collected'] as num).toDouble(),
        averageOverdueDays: (j['averageOverdueDays'] as num).toInt(),
      );
}

class IncomeExpenseReport {
  final double income;
  final double collected;
  final double expenses;
  final bool expensesAvailable;

  IncomeExpenseReport({required this.income, required this.collected, required this.expenses,
      required this.expensesAvailable});

  factory IncomeExpenseReport.fromJson(Map<String, dynamic> j) => IncomeExpenseReport(
        income: (j['income'] as num).toDouble(),
        collected: (j['collected'] as num).toDouble(),
        expenses: (j['expenses'] as num).toDouble(),
        expensesAvailable: j['expensesAvailable'] as bool,
      );
}
