import 'package:flutter/material.dart';

import '../api/accounting_api.dart';
import '../core/i18n/format.dart';
import '../core/i18n/l10n_context.dart';
import '../core/i18n/locale_notifier.dart';
import '../core/widgets/language_sheet.dart';
import '../models/models.dart';

/// Quick invoice: customer and lines. Tax comes from the backend estimate endpoint.
class InvoiceFormScreen extends StatefulWidget {
  const InvoiceFormScreen({super.key, required this.api, required this.locale});
  final AccountingApi api;
  final LocaleNotifier locale;

  @override
  State<InvoiceFormScreen> createState() => _InvoiceFormScreenState();
}

class _InvoiceFormScreenState extends State<InvoiceFormScreen> {
  List<Customer> _customers = [];
  List<Product> _products = [];
  Customer? _customer;
  final List<DraftLine> _lines = [DraftLine()];
  TaxEstimate? _estimate;
  bool _saving = false;
  String? _error;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    try {
      final results = await Future.wait([widget.api.customers(), widget.api.products()]);
      setState(() {
        _customers = results[0] as List<Customer>;
        _products = results[1] as List<Product>;
      });
    } on ApiException catch (e) {
      setState(() => _error = e.message);
    }
  }

  double get _subtotal => _lines.fold(0, (s, l) => s + l.amount);

  Future<void> _refreshEstimate() async {
    final c = _customer;
    if (c?.shipState == null) {
      setState(() => _estimate = null);
      return;
    }
    try {
      final est = await widget.api.estimate(
        shipState: c!.shipState!,
        localityCode: c.localityCode,
        exempt: c.exemptionCertificate != null && c.exemptionCertificate!.isNotEmpty,
        lines: _lines,
      );
      if (mounted) setState(() => _estimate = est);
    } on ApiException catch (e) {
      if (mounted) setState(() => _error = e.message);
    }
  }

  Future<void> _save() async {
    final c = _customer;
    if (c == null) return;
    setState(() => _saving = true);
    try {
      await widget.api.createInvoice(
        customerId: c.id,
        issueDate: DateTime.now().toIso8601String().substring(0, 10),
        lines: _lines,
      );
      if (mounted) Navigator.of(context).pop(true);
    } on ApiException catch (e) {
      setState(() => _error = e.message);
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final est = _estimate;
    return Scaffold(
      appBar: AppBar(
        title: Text(l.invoiceFormTitle),
        actions: [
          IconButton(
            tooltip: l.commonLanguage,
            icon: const Icon(Icons.language),
            onPressed: () => showLanguageSheet(context, widget.locale),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          if (_error != null)
            Card(
              color: Colors.red.shade50,
              child: Padding(padding: const EdgeInsets.all(12), child: Text(_error!)),
            ),
          DropdownButtonFormField<Customer>(
            initialValue: _customer,
            decoration: InputDecoration(labelText: l.invoiceFormCustomer),
            items: _customers
                .map((c) => DropdownMenuItem(value: c, child: Text('${c.name} ${c.shipState ?? ''}')))
                .toList(),
            onChanged: (c) {
              setState(() => _customer = c);
              _refreshEstimate();
            },
          ),
          const SizedBox(height: 16),
          for (var i = 0; i < _lines.length; i++) _lineEditor(i),
          TextButton.icon(
            onPressed: () => setState(() => _lines.add(DraftLine())),
            icon: const Icon(Icons.add),
            label: Text(l.invoiceFormAddLine),
          ),
          const Divider(),
          _totalRow(l.invoiceFormSubtotal, money(context, _subtotal)),
          _totalRow(l.invoiceFormStateTax, est == null ? l.commonNone : money(context, est.stateTax)),
          _totalRow(l.invoiceFormLocalTax, est == null ? l.commonNone : money(context, est.localTax)),
          _totalRow(
            l.invoiceFormTotal,
            est == null ? money(context, _subtotal) : money(context, _subtotal + est.totalTax),
            bold: true,
          ),
          if (est?.note != null)
            Padding(
              padding: const EdgeInsets.only(top: 6),
              child: Text(est!.note!, style: Theme.of(context).textTheme.bodySmall),
            ),
          if (est == null && _customer != null)
            Padding(
              padding: const EdgeInsets.only(top: 6),
              child: Text(l.invoiceFormTaxHint, style: Theme.of(context).textTheme.bodySmall),
            ),
          const SizedBox(height: 24),
          FilledButton(
            onPressed: _customer == null || _saving ? null : _save,
            child: Text(_saving ? l.invoiceFormSaving : l.invoiceFormSaveDraft),
          ),
        ],
      ),
    );
  }

  Widget _lineEditor(int i) {
    final l = context.l10n;
    final line = _lines[i];
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(children: [
          DropdownButtonFormField<int?>(
            initialValue: line.productId,
            decoration: InputDecoration(labelText: l.invoiceFormProductOptional),
            items: [
              DropdownMenuItem<int?>(value: null, child: Text(l.commonNone)),
              ..._products.map((p) => DropdownMenuItem<int?>(value: p.id, child: Text(p.name))),
            ],
            onChanged: (id) {
              final p = _products.where((x) => x.id == id).firstOrNull;
              setState(() {
                line.productId = id;
                if (p != null) {
                  line.description = p.name;
                  line.unitPrice = p.unitPrice;
                  line.taxable = p.taxable;
                }
              });
              _refreshEstimate();
            },
          ),
          TextFormField(
            initialValue: line.description,
            decoration: InputDecoration(labelText: l.invoiceFormColDescription),
            onChanged: (v) => line.description = v,
          ),
          Row(children: [
            Expanded(
              child: TextFormField(
                initialValue: line.quantity.toString(),
                decoration: InputDecoration(labelText: l.invoiceFormColQty),
                keyboardType: const TextInputType.numberWithOptions(decimal: true),
                onChanged: (v) {
                  line.quantity = double.tryParse(v) ?? 0;
                  setState(() {});
                  _refreshEstimate();
                },
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: TextFormField(
                initialValue: line.unitPrice.toStringAsFixed(2),
                decoration: InputDecoration(labelText: l.invoiceFormColUnitPrice),
                keyboardType: const TextInputType.numberWithOptions(decimal: true),
                onChanged: (v) {
                  line.unitPrice = double.tryParse(v) ?? 0;
                  setState(() {});
                  _refreshEstimate();
                },
              ),
            ),
          ]),
          SwitchListTile(
            contentPadding: EdgeInsets.zero,
            title: Text(l.invoiceFormColTaxable),
            value: line.taxable,
            onChanged: (v) {
              setState(() => line.taxable = v);
              _refreshEstimate();
            },
          ),
          Align(
            alignment: AlignmentDirectional.centerEnd,
            child: IconButton(
              tooltip: l.invoiceFormRemoveLine,
              icon: const Icon(Icons.delete_outline),
              onPressed: _lines.length == 1
                  ? null
                  : () {
                      setState(() => _lines.removeAt(i));
                      _refreshEstimate();
                    },
            ),
          ),
        ]),
      ),
    );
  }

  Widget _totalRow(String label, String value, {bool bold = false}) {
    final style = TextStyle(fontWeight: bold ? FontWeight.bold : FontWeight.normal);
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
        Text(label, style: style),
        Text(value, style: style),
      ]),
    );
  }
}
