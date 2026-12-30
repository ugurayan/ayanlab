class QuoteLine {
  final int productId;
  final String description;
  final double quantity;
  final double unitPrice;
  final double amount;
  final bool taxable;

  QuoteLine({required this.productId, required this.description, required this.quantity,
      required this.unitPrice, required this.amount, required this.taxable});

  factory QuoteLine.fromJson(Map<String, dynamic> j) => QuoteLine(
        productId: (j['productId'] as num).toInt(),
        description: j['description'] as String,
        quantity: (j['quantity'] as num).toDouble(),
        unitPrice: (j['unitPrice'] as num).toDouble(),
        amount: (j['amount'] as num).toDouble(),
        taxable: j['taxable'] as bool,
      );
}

class Quote {
  final int id;
  final String number;
  final int customerId;
  final String title;
  final String issueDate;
  final String validUntil;
  final String status; // DRAFT | SENT | ACCEPTED | REJECTED | CONVERTED
  final double total;
  /// Belge para birimi (ISO 4217).
  final String currencyCode;
  /// 1 birim belge para biriminin USD karşılığı.
  final double exchangeRate;
  final double totalUsd;
  final List<QuoteLine> lines;

  Quote({required this.id, required this.number, required this.customerId, required this.title,
      required this.issueDate, required this.validUntil, required this.status, required this.total,
      required this.lines, this.currencyCode = 'USD', this.exchangeRate = 1, this.totalUsd = 0});

  factory Quote.fromJson(Map<String, dynamic> j) => Quote(
        id: (j['id'] as num).toInt(),
        number: j['number'] as String,
        customerId: (j['customerId'] as num).toInt(),
        title: (j['title'] ?? '') as String,
        issueDate: j['issueDate'] as String,
        validUntil: (j['validUntil'] ?? '') as String,
        status: j['status'] as String,
        total: (j['total'] as num).toDouble(),
        currencyCode: (j['currencyCode'] as String?) ?? 'USD',
        exchangeRate: ((j['exchangeRate'] as num?) ?? 1).toDouble(),
        totalUsd: ((j['totalUsd'] as num?) ?? 0).toDouble(),
        lines: (j['lines'] as List).map((e) => QuoteLine.fromJson(e as Map<String, dynamic>)).toList(),
      );
}
