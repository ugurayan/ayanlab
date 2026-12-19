import 'dart:convert';

import 'package:http/http.dart' as http;

import '../config.dart';
import '../models/models.dart';
import '../models/cash_template_models.dart';
import '../models/quote_models.dart';
import '../models/report_models.dart';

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

  Future<List<Customer>> customers() async =>
      (await _get('/customers') as List).map((e) => Customer.fromJson(e as Map<String, dynamic>)).toList();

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
    String? email,
    String? shipState,
    String? shipCity,
    String? shipZip,
    String? exemptionCertificate,
  }) async =>
      Customer.fromJson(await _post('/customers', {
        'name': name,
        'email': email,
        'shipState': shipState,
        'shipCity': shipCity,
        'shipZip': shipZip,
        'exemptionCertificate': exemptionCertificate,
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
    required List<Map<String, dynamic>> lines,
  }) async =>
      Quote.fromJson(await _post('/quotes', {
        'customerId': customerId,
        'issueDate': issueDate,
        if (validUntil != null && validUntil.isNotEmpty) 'validUntil': validUntil,
        if (title != null && title.isNotEmpty) 'title': title,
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
}
