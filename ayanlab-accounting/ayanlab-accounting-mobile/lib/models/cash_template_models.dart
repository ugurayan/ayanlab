/// Kasa/banka hesabı ve raporu, belge şablonu modelleri (web ile aynı alanlar).
class CashAccount {
  final int id;
  final String name;
  final String accountType; // CASH | BANK
  final String currency;
  final double openingBalance;
  final String openingBalanceDate;
  final bool active;

  CashAccount({
    required this.id,
    required this.name,
    required this.accountType,
    required this.currency,
    required this.openingBalance,
    required this.openingBalanceDate,
    required this.active,
  });

  factory CashAccount.fromJson(Map<String, dynamic> j) => CashAccount(
        id: (j['id'] as num).toInt(),
        name: j['name'] as String,
        accountType: j['accountType'] as String,
        currency: j['currency'] as String,
        openingBalance: (j['openingBalance'] as num).toDouble(),
        openingBalanceDate: j['openingBalanceDate'] as String,
        active: j['active'] as bool,
      );
}

class CashReportRow {
  final int id;
  final String name;
  final String accountType;
  final double inflow;
  final double balance;

  CashReportRow({required this.id, required this.name, required this.accountType,
      required this.inflow, required this.balance});

  factory CashReportRow.fromJson(Map<String, dynamic> j) => CashReportRow(
        id: (j['id'] as num).toInt(),
        name: j['name'] as String,
        accountType: j['accountType'] as String,
        inflow: (j['inflow'] as num).toDouble(),
        balance: (j['balance'] as num).toDouble(),
      );
}

class CashReport {
  final List<CashReportRow> rows;
  final double totalInflow;
  final double totalBalance;

  CashReport({required this.rows, required this.totalInflow, required this.totalBalance});

  factory CashReport.fromJson(Map<String, dynamic> j) => CashReport(
        rows: (j['rows'] as List).map((e) => CashReportRow.fromJson(e as Map<String, dynamic>)).toList(),
        totalInflow: (j['totalInflow'] as num).toDouble(),
        totalBalance: (j['totalBalance'] as num).toDouble(),
      );
}

class DocumentTemplate {
  final int id;
  final String docType; // INVOICE | QUOTE
  final String name;
  final String documentTitle;
  final String headerNote;
  final String footerNote;
  final bool showTaxBreakdown;
  final bool defaultTemplate;

  DocumentTemplate({
    required this.id,
    required this.docType,
    required this.name,
    required this.documentTitle,
    required this.headerNote,
    required this.footerNote,
    required this.showTaxBreakdown,
    required this.defaultTemplate,
  });

  factory DocumentTemplate.fromJson(Map<String, dynamic> j) => DocumentTemplate(
        id: (j['id'] as num).toInt(),
        docType: j['docType'] as String,
        name: j['name'] as String,
        documentTitle: j['documentTitle'] as String,
        headerNote: (j['headerNote'] ?? '') as String,
        footerNote: (j['footerNote'] ?? '') as String,
        showTaxBreakdown: j['showTaxBreakdown'] as bool,
        defaultTemplate: j['defaultTemplate'] as bool,
      );
}
