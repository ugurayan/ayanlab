import 'dart:convert';

import 'package:http/http.dart' as http;

import '../config.dart';
import '../models/models.dart';
import '../models/cash_template_models.dart';
import '../models/quote_models.dart';
import '../models/report_models.dart';
import '../models/finance_models.dart';
import '../models/stock_models.dart';

class ApiException implements Exception {
  final String message;
  ApiException(this.message);
  @override
  String toString() => message;
}

/// Backend ile konuşan ince istemci. Auth henüz yok (platform entegrasyonu TODO).
class AccountingApi {
  AccountingApi({http.Client? client, String? baseUrl, this.accessToken, this.onUnauthorized})
      : _client = client ?? http.Client(),
        _base = '${baseUrl ?? apiBase}/accounting/api';

  /// Platform token (oturum yoksa null). Her istekte Authorization başlığı olarak gider.
  final String? Function()? accessToken;
  /// 401 gelince çağrılır: oturum geçersiz, kullanıcı girişe döner.
  final void Function()? onUnauthorized;

  final http.Client _client;
  final String _base;

  Map<String, String> _headers() {
    final token = accessToken?.call();
    return {
      'Content-Type': 'application/json',
      if (token != null && token.isNotEmpty) 'Authorization': 'Bearer $token',
    };
  }

  /// Oturumdaki kullanıcının izinleri (`accounting:kaynak:islem`).
  Future<List<String>> authPermissions() async {
    final m = await _get('/authorization/context') as Map<String, dynamic>;
    return ((m['permissions'] as List?) ?? const []).map((e) => e.toString()).toList();
  }

  Future<dynamic> _get(String path) async {
    final res = await _client.get(Uri.parse('$_base$path'), headers: _headers());
    return _decode(res);
  }

  Future<dynamic> _post(String path, Object body) async {
    final res = await _client.post(
      Uri.parse('$_base$path'),
      headers: _headers(),
      body: jsonEncode(body),
    );
    return _decode(res);
  }

  Future<dynamic> _put(String path, Object body) async {
    final res = await _client.put(
      Uri.parse('$_base$path'),
      headers: _headers(),
      body: jsonEncode(body),
    );
    return _decode(res);
  }

  dynamic _decode(http.Response res) {
    if (res.statusCode == 401) onUnauthorized?.call();
    final body = res.body.isEmpty ? <String, dynamic>{} : jsonDecode(res.body);
    if (res.statusCode >= 400) {
      final msg = body is Map && body['error'] != null ? body['error'] as String : 'HTTP ${res.statusCode}';
      throw ApiException(msg);
    }
    return body;
  }

  Future<List<Invoice>> invoices() async =>
      (await _get('/invoices') as List).map((e) => Invoice.fromJson(e as Map<String, dynamic>)).toList();

  /// Boş [query]: tüm müşteriler. Dolu: ad, unvan, e-posta veya vergi no ile arama (en fazla 20).
  Future<List<Customer>> customers({String? query}) async {
    final q = (query ?? '').trim();
    final path = q.isEmpty ? '/customers' : '/customers?q=${Uri.encodeQueryComponent(q)}';
    return (await _get(path) as List).map((e) => Customer.fromJson(e as Map<String, dynamic>)).toList();
  }

  Future<List<Product>> products() async =>
      (await _get('/products') as List).map((e) => Product.fromJson(e as Map<String, dynamic>)).toList();

  Future<Invoice> createInvoice({
    required int customerId,
    required String issueDate,
    required List<DraftLine> lines,
  }) async =>
      Invoice.fromJson(await _post('/invoices', {
        'customerId': customerId,
        'issueDate': issueDate,
        'lines': lines.map((l) => l.toJson()).toList(),
      }) as Map<String, dynamic>);

  Future<Invoice> send(int id) async =>
      Invoice.fromJson(await _post('/invoices/$id/send', {}) as Map<String, dynamic>);

  Future<Invoice> pay(int id, {required double amount, required String paidOn, required String method}) async =>
      Invoice.fromJson(await _post('/invoices/$id/payments', {
        'amount': amount,
        'paidOn': paidOn,
        'method': method,
      }) as Map<String, dynamic>);

  Future<TaxEstimate> estimate({
    required String shipState,
    required String localityCode,
    required bool exempt,
    required List<DraftLine> lines,
  }) async =>
      TaxEstimate.fromJson(await _post('/tax/estimate', {
        'shipState': shipState,
        'localityCode': localityCode,
        'exempt': exempt,
        'lines': lines.map((l) => l.toJson()).toList(),
      }) as Map<String, dynamic>);

  Future<BusinessInfo> business() async =>
      BusinessInfo.fromJson(await _get('/business') as Map<String, dynamic>);

  Future<BusinessInfo> saveBusiness({
    required String name,
    required String stateCode,
    required List<String> nexusStates,
  }) async =>
      BusinessInfo.fromJson(await _put('/business', {
        'name': name,
        'stateCode': stateCode,
        'nexusStates': nexusStates,
      }) as Map<String, dynamic>);

  Future<Customer> createCustomer({
    required String name,
    String customerType = 'BUSINESS',
    String? companyName,
    String? taxId,
    String? email,
    String? phone,
    String? addressLine1,
    bool foreignAddress = false,
    String? shipState,
    String? shipCity,
    String? shipZip,
    String? localityCode,
    String? exemptionCertificate,
    String currencyCode = 'USD',
    String rateType = 'SELL',
  }) async =>
      Customer.fromJson(await _post('/customers', {
        'name': name,
        'customerType': customerType,
        'companyName': companyName,
        'taxId': taxId,
        'email': email,
        'phone': phone,
        'addressLine1': addressLine1,
        'foreignAddress': foreignAddress,
        'shipState': shipState,
        'shipCity': shipCity,
        'shipZip': shipZip,
        'localityCode': localityCode,
        'exemptionCertificate': exemptionCertificate,
        'currencyCode': currencyCode,
        'rateType': rateType,
      }) as Map<String, dynamic>);

  Future<Product> createProduct({
    required String name,
    required double unitPrice,
    required bool taxable,
  }) async =>
      Product.fromJson(await _post('/products', {
        'name': name,
        'unitPrice': unitPrice,
        'taxable': taxable,
      }) as Map<String, dynamic>);

  Future<List<SalesTaxRow>> salesTaxReport({required String from, required String to}) async {
    final res = await _get('/reports/sales-tax?from=$from&to=$to') as Map<String, dynamic>;
    return (res['rows'] as List).map((e) => SalesTaxRow.fromJson(e as Map<String, dynamic>)).toList();
  }

  Future<List<CashAccount>> cashAccounts() async =>
      (await _get('/cash-accounts') as List).map((e) => CashAccount.fromJson(e as Map<String, dynamic>)).toList();

  Future<CashAccount> createCashAccount({
    required String name,
    required String accountType,
    required String currency,
    required double openingBalance,
    required String openingBalanceDate,
  }) async =>
      CashAccount.fromJson(await _post('/cash-accounts', {
        'name': name,
        'accountType': accountType,
        'currency': currency,
        'openingBalance': openingBalance,
        'openingBalanceDate': openingBalanceDate,
      }) as Map<String, dynamic>);

  Future<void> setCashAccountActive(CashAccount a, bool active) async {
    await _put('/cash-accounts/${a.id}', {
      'name': a.name,
      'accountType': a.accountType,
      'currency': a.currency,
      'openingBalance': a.openingBalance,
      'openingBalanceDate': a.openingBalanceDate,
      'active': active,
    });
  }

  Future<CashReport> cashReport({required String from, required String to}) async =>
      CashReport.fromJson(await _get('/reports/cash?from=$from&to=$to') as Map<String, dynamic>);

  Future<List<DocumentTemplate>> documentTemplates(String docType) async =>
      (await _get('/document-templates?type=$docType') as List)
          .map((e) => DocumentTemplate.fromJson(e as Map<String, dynamic>))
          .toList();

  Future<DocumentTemplate> createDocumentTemplate({
    required String docType,
    required String name,
    required String documentTitle,
    String? headerNote,
    String? footerNote,
    required bool showTaxBreakdown,
    required bool defaultTemplate,
  }) async =>
      DocumentTemplate.fromJson(await _post('/document-templates', {
        'docType': docType,
        'name': name,
        'documentTitle': documentTitle,
        'headerNote': headerNote ?? '',
        'footerNote': footerNote ?? '',
        'showTaxBreakdown': showTaxBreakdown,
        'defaultTemplate': defaultTemplate,
      }) as Map<String, dynamic>);

  Future<void> makeDocumentTemplateDefault(DocumentTemplate t) async {
    await _put('/document-templates/${t.id}', {
      'docType': t.docType,
      'name': t.name,
      'documentTitle': t.documentTitle,
      'headerNote': t.headerNote,
      'footerNote': t.footerNote,
      'showTaxBreakdown': t.showTaxBreakdown,
      'defaultTemplate': true,
    });
  }

  Future<List<Quote>> quotes() async =>
      (await _get('/quotes') as List).map((e) => Quote.fromJson(e as Map<String, dynamic>)).toList();

  Future<Quote> createQuote({
    required int customerId,
    required String issueDate,
    String? validUntil,
    String? title,
    String currencyCode = 'USD',
    double? exchangeRate,
    required List<Map<String, dynamic>> lines,
  }) async =>
      Quote.fromJson(await _post('/quotes', {
        'customerId': customerId,
        'issueDate': issueDate,
        if (validUntil != null && validUntil.isNotEmpty) 'validUntil': validUntil,
        if (title != null && title.isNotEmpty) 'title': title,
        'currencyCode': currencyCode,
        'exchangeRate': ?exchangeRate,
        'lines': lines,
      }) as Map<String, dynamic>);

  Future<Quote> quoteAction(int id, String action) async =>
      Quote.fromJson(await _post('/quotes/$id/$action', {}) as Map<String, dynamic>);

  /// Faturaya dönüştürür; oluşan fatura numarasını döner.
  Future<String> convertQuote(int id) async {
    final res = await _post('/quotes/$id/convert', {}) as Map<String, dynamic>;
    return res['invoiceNumber'] as String;
  }

  Future<SalesReport> salesReport({required String from, required String to}) async =>
      SalesReport.fromJson(await _get('/reports/sales?from=$from&to=$to') as Map<String, dynamic>);

  Future<CollectionsReport> collectionsReport({required String from, required String to}) async =>
      CollectionsReport.fromJson(await _get('/reports/collections?from=$from&to=$to') as Map<String, dynamic>);

  Future<IncomeExpenseReport> incomeExpenseReport({required String from, required String to}) async =>
      IncomeExpenseReport.fromJson(await _get('/reports/income-expense?from=$from&to=$to') as Map<String, dynamic>);

  // ---- Tedarikçi, çalışan, gider, kasa hareketi, çek ----

  Future<List<Supplier>> suppliers({String? query}) async {
    final q = query == null || query.trim().isEmpty ? '' : '?q=${Uri.encodeQueryComponent(query.trim())}';
    return (await _get('/suppliers$q') as List).map((e) => Supplier.fromJson(e as Map<String, dynamic>)).toList();
  }

  Future<Supplier> saveSupplier(Supplier s, {int? id}) async {
    final body = s.toJson();
    final res = id == null ? await _post('/suppliers', body) : await _put('/suppliers/$id', body);
    return Supplier.fromJson(res as Map<String, dynamic>);
  }

  Future<List<Employee>> employees() async =>
      (await _get('/employees') as List).map((e) => Employee.fromJson(e as Map<String, dynamic>)).toList();

  /// SSN yalnızca son 4 hane olarak saklanır; boş bırakılırsa mevcut değer korunur.
  Future<Employee> saveEmployee({
    int? id,
    required String fullName,
    String email = '',
    String ssn = '',
    String routingNumber = '',
    String accountNumber = '',
    String category = '',
  }) async {
    final body = {
      'fullName': fullName,
      'email': email,
      'ssn': ssn,
      'routingNumber': routingNumber,
      'accountNumber': accountNumber,
      'category': category,
      'active': true,
    };
    final res = id == null ? await _post('/employees', body) : await _put('/employees/$id', body);
    return Employee.fromJson(res as Map<String, dynamic>);
  }

  Future<List<Expense>> expenses({String? status}) async {
    final q = status == null || status.isEmpty ? '' : '?status=$status';
    return (await _get('/expenses$q') as List).map((e) => Expense.fromJson(e as Map<String, dynamic>)).toList();
  }

  Future<Expense> expense(int id) async => Expense.fromJson(await _get('/expenses/$id') as Map<String, dynamic>);

  Future<Expense> createExpense({
    required String title,
    int? supplierId,
    int? employeeId,
    String category = '',
    required String expenseDate,
    String? dueDate,
    double taxRatePercent = 0,
    required double totalIncludingTax,
    required String paymentStatus,
    String? payDate,
    String payMethod = 'CHECK',
    int? payAccountId,
  }) async {
    final body = <String, dynamic>{
      'title': title,
      'supplierId': supplierId,
      'employeeId': employeeId,
      'category': category,
      'expenseDate': expenseDate,
      'dueDate': dueDate,
      'taxRatePercent': taxRatePercent,
      'totalIncludingTax': totalIncludingTax,
      'paymentStatus': paymentStatus,
      if (paymentStatus == 'PAID')
        'payment': {
          'amount': totalIncludingTax,
          'paidOn': payDate ?? expenseDate,
          'method': payMethod,
          'accountId': payAccountId,
        },
    };
    return Expense.fromJson(await _post('/expenses', body) as Map<String, dynamic>);
  }

  Future<Expense> payExpense(
    int id, {
    required double amount,
    required String paidOn,
    required String method,
    int? accountId,
  }) async =>
      Expense.fromJson(await _post('/expenses/$id/payments', {
        'amount': amount,
        'paidOn': paidOn,
        'method': method,
        'accountId': accountId,
      }) as Map<String, dynamic>);

  Future<List<CashTxn>> cashTransactions(int accountId) async =>
      (await _get('/cash-accounts/$accountId/transactions') as List)
          .map((e) => CashTxn.fromJson(e as Map<String, dynamic>))
          .toList();

  Future<CashTxn> addCashTransaction(
    int accountId, {
    required String direction,
    required double amount,
    required String txnDate,
    String description = '',
  }) async =>
      CashTxn.fromJson(await _post('/cash-accounts/$accountId/transactions', {
        'direction': direction,
        'amount': amount,
        'txnDate': txnDate,
        'description': description,
      }) as Map<String, dynamic>);

  Future<List<CheckItem>> checks({String? direction}) async {
    final q = direction == null || direction.isEmpty ? '' : '?direction=$direction';
    return (await _get('/checks$q') as List).map((e) => CheckItem.fromJson(e as Map<String, dynamic>)).toList();
  }

  Future<CheckItem> createCheck({
    required String direction,
    required String checkNumber,
    String bankName = '',
    String partyName = '',
    required double amount,
    required String dueDate,
    int? accountId,
  }) async =>
      CheckItem.fromJson(await _post('/checks', {
        'direction': direction,
        'checkNumber': checkNumber,
        'bankName': bankName,
        'partyName': partyName,
        'amount': amount,
        'dueDate': dueDate,
        'accountId': accountId,
      }) as Map<String, dynamic>);

  /// status: CLEARED (kasaya yazılır) veya BOUNCED.
  Future<CheckItem> settleCheck(int id, {required String status, String? clearedOn, int? accountId}) async =>
      CheckItem.fromJson(await _post('/checks/$id/settle', {
        'status': status,
        'clearedOn': clearedOn,
        'accountId': accountId,
      }) as Map<String, dynamic>);

  Future<CashBankReport> cashBankReport({required String from, required String to}) async =>
      CashBankReport.fromJson(await _get('/reports/cash-bank?from=$from&to=$to') as Map<String, dynamic>);

  /// mode: WEEKS (12 hafta) veya MONTHS (12 ay).
  Future<CashFlowReport> cashFlow({String mode = 'WEEKS'}) async =>
      CashFlowReport.fromJson(await _get('/reports/cash-flow?mode=$mode') as Map<String, dynamic>);

  // ---- Stok sayımı, depo, transfer, irsaliye ----

  Future<List<StockCountRow>> stockCountGrid(int warehouseId) async =>
      (await _get('/stock/counts?warehouseId=$warehouseId') as List)
          .map((e) => StockCountRow.fromJson(e as Map<String, dynamic>))
          .toList();

  Future<Map<String, dynamic>> applyStockCount({
    required int warehouseId,
    String note = '',
    required List<Map<String, dynamic>> lines,
  }) async =>
      await _post('/stock/counts', {'warehouseId': warehouseId, 'note': note, 'lines': lines}) as Map<String, dynamic>;

  Future<List<Warehouse>> warehouses() async =>
      (await _get('/stock/warehouses') as List).map((e) => Warehouse.fromJson(e as Map<String, dynamic>)).toList();

  Future<List<WarehouseTransfer>> transfers({String? status}) async {
    final q = status == null || status.isEmpty ? '' : '?status=$status';
    return (await _get('/stock/transfers$q') as List)
        .map((e) => WarehouseTransfer.fromJson(e as Map<String, dynamic>))
        .toList();
  }

  /// action: approve | reject | request-changes (not zorunlu) | complete.
  Future<WarehouseTransfer> transferAction(int id, String action, {String? note}) async {
    final body = action == 'complete' ? <String, dynamic>{} : {'note': note};
    return WarehouseTransfer.fromJson(await _post('/stock/transfers/$id/$action', body) as Map<String, dynamic>);
  }

  Future<List<DeliveryNote>> deliveryNotes({String? direction, String? status}) async {
    final parts = [
      if (direction != null && direction.isNotEmpty) 'direction=$direction',
      if (status != null && status.isNotEmpty) 'status=$status',
    ];
    final q = parts.isEmpty ? '' : '?${parts.join('&')}';
    return (await _get('/stock/delivery-notes$q') as List)
        .map((e) => DeliveryNote.fromJson(e as Map<String, dynamic>))
        .toList();
  }

  Future<DeliveryNote> deliveryAction(int id, String action, {String? note}) async {
    final body = action == 'complete' ? <String, dynamic>{} : {'note': note};
    return DeliveryNote.fromJson(await _post('/stock/delivery-notes/$id/$action', body) as Map<String, dynamic>);
  }
}
