class Invoice {
  final int id;
  final String number;
  final String status;
  final String issueDate;
  final String? dueDate;
  final String? shipState;
  final double taxTotal;
  final double total;
  final double balanceDue;
  final double amountPaid;

  Invoice({
    required this.id,
    required this.number,
    required this.status,
    required this.issueDate,
    this.dueDate,
    required this.shipState,
    required this.taxTotal,
    required this.total,
    required this.balanceDue,
    this.amountPaid = 0,
  });

  factory Invoice.fromJson(Map<String, dynamic> j) => Invoice(
        id: j['id'] as int,
        number: j['number'] as String,
        status: j['status'] as String,
        issueDate: j['issueDate'] as String,
        dueDate: j['dueDate'] as String?,
        shipState: j['shipState'] as String?,
        taxTotal: (j['taxTotal'] as num).toDouble(),
        total: (j['total'] as num).toDouble(),
        balanceDue: (j['balanceDue'] as num).toDouble(),
        amountPaid: (j['amountPaid'] as num?)?.toDouble() ?? 0,
      );

  bool get isPayable => status == 'SENT' || status == 'PARTIALLY_PAID';
  bool get isDraft => status == 'DRAFT';

  /// Issued (not draft, not void) and still owed money after [today].
  bool isOverdue(DateTime today) {
    if (!isPayable || balanceDue <= 0 || dueDate == null) return false;
    final due = DateTime.tryParse(dueDate!);
    return due != null && due.isBefore(DateTime(today.year, today.month, today.day));
  }
}

/// Satır: /reports/sales-tax içindeki eyalet kırılımı.
class SalesTaxRow {
  final String state;
  final int invoiceCount;
  final double salesSubtotal;
  final double stateTax;
  final double localTax;
  final double taxTotal;

  SalesTaxRow({
    required this.state,
    required this.invoiceCount,
    required this.salesSubtotal,
    required this.stateTax,
    required this.localTax,
    required this.taxTotal,
  });

  factory SalesTaxRow.fromJson(Map<String, dynamic> j) => SalesTaxRow(
        state: j['state'] as String,
        invoiceCount: (j['invoiceCount'] as num).toInt(),
        salesSubtotal: (j['salesSubtotal'] as num).toDouble(),
        stateTax: (j['stateTax'] as num).toDouble(),
        localTax: (j['localTax'] as num).toDouble(),
        taxTotal: (j['taxTotal'] as num).toDouble(),
      );
}

/// İşletme ayarları (tek kayıt).
class BusinessInfo {
  final String name;
  final String stateCode;
  final List<String> nexusStates;

  BusinessInfo({required this.name, required this.stateCode, required this.nexusStates});

  factory BusinessInfo.fromJson(Map<String, dynamic> j) => BusinessInfo(
        name: j['name'] as String,
        stateCode: j['stateCode'] as String,
        nexusStates: (j['nexusStates'] as List).cast<String>(),
      );
}

class Customer {
  final int id;
  /// Görünen ad (işletmede kısa isim, kişide tam ad).
  final String name;
  /// BUSINESS veya INDIVIDUAL.
  final String customerType;
  final String? companyName;
  /// EIN veya SSN, yalnızca rakam.
  final String? taxId;
  final String? email;
  final String? phone;
  final String? addressLine1;
  final bool foreignAddress;
  final String? shipState;
  final String? shipCity;
  final String? shipZip;
  final String localityCode;
  final String? exemptionCertificate;
  /// ISO 4217 (ör. USD, EUR).
  final String currencyCode;
  /// BUY veya SELL.
  final String rateType;

  Customer({
    required this.id,
    required this.name,
    required this.customerType,
    this.companyName,
    this.taxId,
    this.email,
    this.phone,
    this.addressLine1,
    this.foreignAddress = false,
    required this.shipState,
    this.shipCity,
    this.shipZip,
    required this.localityCode,
    required this.exemptionCertificate,
    this.currencyCode = 'USD',
    this.rateType = 'SELL',
  });

  bool get isBusiness => customerType == 'BUSINESS';

  factory Customer.fromJson(Map<String, dynamic> j) => Customer(
        id: j['id'] as int,
        name: j['name'] as String,
        customerType: (j['customerType'] as String?) ?? 'BUSINESS',
        companyName: j['companyName'] as String?,
        taxId: j['taxId'] as String?,
        email: j['email'] as String?,
        phone: j['phone'] as String?,
        addressLine1: j['addressLine1'] as String?,
        foreignAddress: (j['foreignAddress'] as bool?) ?? false,
        shipState: j['shipState'] as String?,
        shipCity: j['shipCity'] as String?,
        shipZip: j['shipZip'] as String?,
        localityCode: (j['localityCode'] as String?) ?? '',
        exemptionCertificate: j['exemptionCertificate'] as String?,
        currencyCode: (j['currencyCode'] as String?) ?? 'USD',
        rateType: (j['rateType'] as String?) ?? 'SELL',
      );
}

class Product {
  final int id;
  final String name;
  final double unitPrice;
  final bool taxable;

  Product({required this.id, required this.name, required this.unitPrice, required this.taxable});

  factory Product.fromJson(Map<String, dynamic> j) => Product(
        id: j['id'] as int,
        name: j['name'] as String,
        unitPrice: (j['unitPrice'] as num).toDouble(),
        taxable: j['taxable'] as bool,
      );
}

class TaxEstimate {
  final double stateTax;
  final double localTax;
  final double totalTax;
  final String? note;

  TaxEstimate({required this.stateTax, required this.localTax, required this.totalTax, this.note});

  factory TaxEstimate.fromJson(Map<String, dynamic> j) => TaxEstimate(
        stateTax: (j['stateTax'] as num).toDouble(),
        localTax: (j['localTax'] as num).toDouble(),
        totalTax: (j['totalTax'] as num).toDouble(),
        note: j['note'] as String?,
      );
}

/// Fatura formundaki tek satır.
class DraftLine {
  int? productId;
  String description;
  double quantity;
  double unitPrice;
  bool taxable;

  DraftLine({
    this.productId,
    this.description = '',
    this.quantity = 1,
    this.unitPrice = 0,
    this.taxable = true,
  });

  double get amount => quantity * unitPrice;

  Map<String, dynamic> toJson() => {
        'productId': productId,
        'description': description,
        'quantity': quantity,
        'unitPrice': unitPrice,
        'taxable': taxable,
      };
}

