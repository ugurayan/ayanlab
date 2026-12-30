import 'dart:async';

import 'package:flutter/material.dart';

import '../api/accounting_api.dart';
import '../core/i18n/l10n_context.dart';
import '../core/l10n/app_localizations.dart';
import '../core/us_standards.dart';
import '../models/models.dart';
import '../models/quote_models.dart';
import 'add_signal.dart';
import 'customer_panel.dart';

const _minSearch = 3;
const _termOptions = [0, 7, 14, 30, 60];

/// Teklifler: liste, durum işlemleri (gönder / kabul / reddet / faturaya dönüştür), yeni teklif (ABD biçimi).
class QuotesSection extends StatefulWidget {
  const QuotesSection({super.key, required this.api, required this.addSignal});
  final AccountingApi api;
  final ValueNotifier<int> addSignal;

  @override
  State<QuotesSection> createState() => _QuotesSectionState();
}

class _QuotesSectionState extends State<QuotesSection> with AddSignalMixin<QuotesSection> {
  late Future<List<Quote>> _future;

  @override
  ValueNotifier<int>? get addSignal => widget.addSignal;

  @override
  void initState() {
    super.initState();
    _future = widget.api.quotes();
  }

  @override
  void onAdd() => _openAdd();

  void _reload() => setState(() {
        _future = widget.api.quotes();
      });

  Future<void> _openAdd() async {
    final saved = await Navigator.of(context).push<bool>(
      MaterialPageRoute(builder: (_) => _QuoteFormPage(api: widget.api)),
    );
    if (saved == true) _reload();
  }

  Future<void> _run(Future<Object?> Function() action) async {
    final messenger = ScaffoldMessenger.of(context);
    try {
      final result = await action();
      if (result is String) messenger.showSnackBar(SnackBar(content: Text(result)));
      _reload();
    } on ApiException catch (e) {
      messenger.showSnackBar(SnackBar(content: Text(e.message)));
    }
  }

  String _statusLabel(BuildContext context, String s) {
    final l = context.l10n;
    return switch (s) {
      'DRAFT' => l.quotesStatusDraft,
      'SENT' => l.quotesStatusSent,
      'ACCEPTED' => l.quotesStatusAccepted,
      'REJECTED' => l.quotesStatusRejected,
      _ => l.quotesStatusConverted,
    };
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    return RefreshIndicator(
      onRefresh: () async => _reload(),
      child: FutureBuilder<List<Quote>>(
        future: _future,
        builder: (context, snap) {
          if (snap.connectionState != ConnectionState.done) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snap.hasError) return Center(child: Text(l.mobileLoadFailed('${snap.error}')));
          final items = snap.data!;
          if (items.isEmpty) return Center(child: Text(l.quotesEmpty));
          return ListView.separated(
            padding: const EdgeInsets.only(bottom: 90),
            itemCount: items.length,
            separatorBuilder: (_, _) => const Divider(height: 1),
            itemBuilder: (context, i) {
              final q = items[i];
              return ListTile(
                title: Text(q.title.isEmpty ? q.number : '${q.number} · ${q.title}'),
                subtitle: Text('${usDate(q.issueDate)} · ${_statusLabel(context, q.status)}'),
                trailing: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(usAmount(q.total, q.currencyCode)),
                    if (q.currencyCode != 'USD')
                      Text('≈ ${usAmount(q.totalUsd, 'USD')}', style: Theme.of(context).textTheme.bodySmall),
                  ],
                ),
                onTap: () => _actions(q),
              );
            },
          );
        },
      ),
    );
  }

  Future<void> _actions(Quote q) async {
    final l = context.l10n;
    final choice = await showModalBottomSheet<String>(
      context: context,
      builder: (ctx) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (q.status == 'DRAFT')
              ListTile(title: Text(l.quotesSend), onTap: () => Navigator.pop(ctx, 'send')),
            if (q.status == 'SENT') ...[
              ListTile(title: Text(l.quotesAccept), onTap: () => Navigator.pop(ctx, 'accept')),
              ListTile(title: Text(l.quotesReject), onTap: () => Navigator.pop(ctx, 'reject')),
            ],
            if ((q.status == 'SENT' || q.status == 'ACCEPTED') && q.currencyCode == 'USD')
              ListTile(title: Text(l.quotesConvert), onTap: () => Navigator.pop(ctx, 'convert')),
            if ((q.status == 'SENT' || q.status == 'ACCEPTED') && q.currencyCode != 'USD')
              ListTile(enabled: false, title: Text(l.quotesConvertUsdOnly)),
          ],
        ),
      ),
    );
    if (choice == null) return;
    if (!mounted) return;
    if (choice == 'convert') {
      await _run(() async => '${context.l10n.quotesConvertedMsg}: ${await widget.api.convertQuote(q.id)}');
    } else {
      await _run(() => widget.api.quoteAction(q.id, choice));
    }
  }
}

class _LineDraft {
  Product? product;
  final description = TextEditingController();
  final quantity = TextEditingController(text: '1');
  final unitPrice = TextEditingController();
  bool taxable = true;

  void dispose() {
    description.dispose();
    quantity.dispose();
    unitPrice.dispose();
  }
}

/// Tam ekran teklif formu: müşteri araması (3 harf), eşleşme yoksa sağ panelden yeni müşteri, para birimi ve vade.
class _QuoteFormPage extends StatelessWidget {
  const _QuoteFormPage({required this.api});
  final AccountingApi api;

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: Text(context.l10n.quotesNew)),
        body: _QuoteForm(api: api),
      );
}

class _QuoteForm extends StatefulWidget {
  const _QuoteForm({required this.api});
  final AccountingApi api;

  @override
  State<_QuoteForm> createState() => _QuoteFormState();
}

class _QuoteFormState extends State<_QuoteForm> {
  final _title = TextEditingController();
  final _customerQuery = TextEditingController();
  final _rate = TextEditingController();
  final _conditions = TextEditingController();
  final List<_LineDraft> _lines = [_LineDraft()];
  List<Product> _products = [];

  Timer? _debounce;
  List<Customer> _matches = [];
  bool _searching = false;
  String? _promptedFor;
  Customer? _customer;

  DateTime _issueDate = DateTime.now();
  int? _termDays = 30;
  DateTime _validUntil = addDays(DateTime.now(), 30);
  String _currency = 'USD';

  bool _busy = false;
  String? _error;

  @override
  void initState() {
    super.initState();
    widget.api.products().then((p) {
      if (mounted) setState(() => _products = p);
    }).catchError((_) {});
  }

  @override
  void dispose() {
    _debounce?.cancel();
    _title.dispose();
    _customerQuery.dispose();
    _rate.dispose();
    _conditions.dispose();
    for (final l in _lines) {
      l.dispose();
    }
    super.dispose();
  }

  void _onQueryChanged(String value) {
    if (_customer != null && value.trim() != _customer!.name) {
      setState(() => _customer = null);
    }
    _debounce?.cancel();
    final q = value.trim();
    if (q.length < _minSearch) {
      setState(() => _matches = []);
      return;
    }
    _debounce = Timer(const Duration(milliseconds: 250), () => _search(q));
  }

  Future<void> _search(String q) async {
    setState(() => _searching = true);
    try {
      final rows = await widget.api.customers(query: q);
      if (!mounted || _customerQuery.text.trim() != q) return;
      setState(() {
        _matches = rows;
        _searching = false;
      });
      // Eşleşme yoksa yeni müşteri panelini aç (aynı sorgu için bir kez).
      if (rows.isEmpty && _promptedFor != q.toLowerCase()) {
        _promptedFor = q.toLowerCase();
        await _openPanel(q);
      }
    } on ApiException catch (e) {
      if (mounted) {
        setState(() {
          _searching = false;
          _error = e.message;
        });
      }
    }
  }

  Future<void> _openPanel(String name) async {
    final c = await showCustomerPanel(context, api: widget.api, initialName: name);
    if (c != null && mounted) _select(c);
  }

  void _select(Customer c) {
    setState(() {
      _customer = c;
      _customerQuery.text = c.name;
      _matches = [];
      _currency = c.currencyCode;
      _rate.clear();
      _error = null;
    });
  }

  void _setIssueDate(DateTime d) {
    setState(() {
      _issueDate = d;
      if (_termDays != null) _validUntil = addDays(d, _termDays!);
    });
  }

  void _setTerm(int days) {
    setState(() {
      _termDays = days;
      _validUntil = addDays(_issueDate, days);
    });
  }

  void _pickProduct(_LineDraft line, Product? p) {
    setState(() {
      line.product = p;
      if (p != null) {
        line.unitPrice.text = p.unitPrice.toString();
        line.taxable = p.taxable;
        if (line.description.text.isEmpty) line.description.text = p.name;
      }
    });
  }

  double get _subtotal {
    double sum = 0;
    for (final d in _lines) {
      final qty = double.tryParse(d.quantity.text.trim().replaceAll(',', '.')) ?? 0;
      final price = double.tryParse(d.unitPrice.text.trim().replaceAll(',', '.')) ?? 0;
      sum += qty * price;
    }
    return sum;
  }

  double? get _rateValue {
    final v = double.tryParse(_rate.text.trim().replaceAll(',', '.'));
    return (v != null && v > 0) ? v : null;
  }

  Future<void> _save() async {
    final l = context.l10n;
    if (_customer == null) {
      setState(() => _error = l.quotesFieldCustomer);
      return;
    }
    if (_currency != 'USD' && _rateValue == null) {
      setState(() => _error = l.quoteFormNeedRate);
      return;
    }
    final lines = <Map<String, dynamic>>[];
    for (final d in _lines) {
      final qty = double.tryParse(d.quantity.text.trim().replaceAll(',', '.'));
      final price = d.unitPrice.text.trim().isEmpty
          ? null
          : double.tryParse(d.unitPrice.text.trim().replaceAll(',', '.'));
      if (qty == null || qty <= 0) {
        setState(() => _error = l.quotesColQty);
        return;
      }
      lines.add({
        if (d.product != null) 'productId': d.product!.id,
        if (d.description.text.trim().isNotEmpty) 'description': d.description.text.trim(),
        'quantity': qty,
        'unitPrice': ?price,
        'taxable': d.taxable,
      });
    }
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      await widget.api.createQuote(
        customerId: _customer!.id,
        issueDate: isoDate(_issueDate),
        validUntil: isoDate(_validUntil),
        title: _title.text.trim(),
        currencyCode: _currency,
        exchangeRate: _currency == 'USD' ? null : _rateValue,
        lines: lines,
      );
      if (mounted) Navigator.of(context).pop(true);
    } on ApiException catch (e) {
      if (mounted) setState(() => _error = e.message);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final theme = Theme.of(context);
    final showNoMatch = _customer == null && _customerQuery.text.trim().length >= _minSearch && !_searching && _matches.isEmpty;

    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          TextField(controller: _title, decoration: InputDecoration(labelText: l.quotesFieldTitle)),
          const SizedBox(height: 12),

          // Müşteri araması
          TextField(
            controller: _customerQuery,
            onChanged: _onQueryChanged,
            decoration: InputDecoration(
              labelText: l.quotesFieldCustomer,
              hintText: l.quoteFormCustomerHint,
              suffixIcon: _customer != null
                  ? const Icon(Icons.check_circle, color: Colors.green)
                  : (_searching ? const Padding(padding: EdgeInsets.all(12), child: SizedBox(width: 16, height: 16, child: CircularProgressIndicator(strokeWidth: 2))) : null),
            ),
          ),
          if (_customer != null)
            Padding(
              padding: const EdgeInsets.only(top: 6),
              child: Text(
                [
                  _customer!.isBusiness ? l.customerDrawerTypeBusiness : l.customerDrawerTypeIndividual,
                  if (_customer!.taxId != null) _customer!.taxId!,
                  if (_customer!.shipState != null) _customer!.shipState!,
                  '${_customer!.currencyCode} · ${_customer!.rateType == 'BUY' ? l.customerDrawerRateBuy : l.customerDrawerRateSell}',
                ].join('  ·  '),
                style: theme.textTheme.bodySmall,
              ),
            ),
          if (_customer == null && _matches.isNotEmpty)
            Card(
              margin: const EdgeInsets.only(top: 6),
              child: Column(
                children: [
                  for (final c in _matches)
                    ListTile(
                      dense: true,
                      title: Text(c.name),
                      subtitle: Text([if (c.companyName != null && c.companyName != c.name) c.companyName!, if (c.shipState != null) c.shipState!].join('  ·  ')),
                      onTap: () => _select(c),
                    ),
                ],
              ),
            ),
          if (showNoMatch)
            Padding(
              padding: const EdgeInsets.only(top: 6),
              child: Row(children: [
                Expanded(child: Text(l.quoteFormNoMatch, style: theme.textTheme.bodySmall)),
                TextButton.icon(
                  onPressed: () => _openPanel(_customerQuery.text.trim()),
                  icon: const Icon(Icons.person_add_alt_1_outlined),
                  label: Text(l.quoteFormAddNewCustomer),
                ),
              ]),
            ),
          if (_customer == null && _customerQuery.text.trim().length < _minSearch)
            Padding(
              padding: const EdgeInsets.only(top: 6),
              child: TextButton.icon(
                onPressed: () => _openPanel(_customerQuery.text.trim()),
                icon: const Icon(Icons.person_add_alt_1_outlined),
                label: Text(l.quoteFormAddNewCustomer),
              ),
            ),
          const SizedBox(height: 12),

          // Tarih ve vade
          ListTile(
            contentPadding: EdgeInsets.zero,
            title: Text(l.quotesFieldIssueDate),
            subtitle: Text(usDate(isoDate(_issueDate))),
            trailing: const Icon(Icons.calendar_today_outlined),
            onTap: () async {
              final p = await showDatePicker(
                context: context,
                initialDate: _issueDate,
                firstDate: DateTime(2000),
                lastDate: DateTime(2100),
              );
              if (p != null) _setIssueDate(p);
            },
          ),
          Text(l.quoteFormTerms, style: theme.textTheme.labelLarge),
          const SizedBox(height: 6),
          Wrap(spacing: 8, children: [
            for (final d in _termOptions)
              ChoiceChip(
                label: Text(d == 0 ? l.quoteFormTermSameDay : l.quoteFormTermDays('$d')),
                selected: _termDays == d,
                onSelected: (_) => _setTerm(d),
              ),
          ]),
          ListTile(
            contentPadding: EdgeInsets.zero,
            title: Text(l.quotesFieldValidUntil),
            subtitle: Text(usDate(isoDate(_validUntil))),
            trailing: const Icon(Icons.event_outlined),
            onTap: () async {
              final p = await showDatePicker(
                context: context,
                initialDate: _validUntil,
                firstDate: _issueDate,
                lastDate: DateTime(2100),
              );
              if (p != null) {
                setState(() {
                  _validUntil = p;
                  _termDays = null;
                });
              }
            },
          ),
          const SizedBox(height: 8),

          // Para birimi
          DropdownButtonFormField<String>(
            initialValue: _currency,
            isExpanded: true,
            decoration: InputDecoration(labelText: l.quoteFormCurrency),
            items: [for (final c in usCurrencies) DropdownMenuItem(value: c.code, child: Text('${c.code} — ${c.name}'))],
            onChanged: (v) => setState(() {
              _currency = v ?? 'USD';
              if (_currency == 'USD') _rate.clear();
            }),
          ),
          if (_currency != 'USD')
            TextField(
              controller: _rate,
              keyboardType: const TextInputType.numberWithOptions(decimal: true),
              onChanged: (_) => setState(() {}),
              decoration: InputDecoration(labelText: l.quoteFormExchangeRate(_currency), hintText: '1.0000', helperText: l.quoteFormUsdPerUnit),
            ),
          const SizedBox(height: 8),
          TextField(
            controller: _conditions,
            minLines: 2,
            maxLines: 4,
            decoration: InputDecoration(labelText: l.quotesFieldConditions),
          ),
          const Divider(height: 28),

          // Satırlar
          for (var i = 0; i < _lines.length; i++) _lineEditor(i, l),
          Align(
            alignment: AlignmentDirectional.centerStart,
            child: TextButton.icon(
              onPressed: () => setState(() => _lines.add(_LineDraft())),
              icon: const Icon(Icons.add),
              label: Text(l.quotesAddLine),
            ),
          ),
          const Divider(height: 24),

          // Toplam
          Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
            Text(l.quoteFormSubtotal),
            Text(usAmount(_subtotal, _currency), style: theme.textTheme.titleMedium),
          ]),
          if (_currency != 'USD' && _rateValue != null)
            Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
              Text(l.quoteFormUsdEquivalent, style: theme.textTheme.bodySmall),
              Text(usAmount(_subtotal * _rateValue!, 'USD'), style: theme.textTheme.bodySmall),
            ]),
          Text(l.quoteFormTaxNote, style: theme.textTheme.bodySmall),

          if (_error != null)
            Padding(
              padding: const EdgeInsets.only(top: 12),
              child: Text(_error!, style: TextStyle(color: theme.colorScheme.error)),
            ),
          const SizedBox(height: 16),
          Row(mainAxisAlignment: MainAxisAlignment.end, children: [
            TextButton(onPressed: _busy ? null : () => Navigator.of(context).pop(false), child: Text(l.commonCancel)),
            const SizedBox(width: 8),
            FilledButton(onPressed: _busy || _customer == null ? null : _save, child: Text(l.commonSave)),
          ]),
        ],
      ),
    );
  }

  Widget _lineEditor(int i, AppLocalizations l) {
    final line = _lines[i];
    return Column(
      children: [
        DropdownButtonFormField<Product?>(
          initialValue: line.product,
          isExpanded: true,
          decoration: InputDecoration(labelText: l.quotesColProduct),
          items: [
            DropdownMenuItem<Product?>(value: null, child: Text(l.commonNone)),
            for (final p in _products) DropdownMenuItem<Product?>(value: p, child: Text(p.name)),
          ],
          onChanged: (p) => _pickProduct(line, p),
        ),
        TextField(controller: line.description, decoration: InputDecoration(labelText: l.quotesColDescription)),
        Row(children: [
          Expanded(
            child: TextField(
              controller: line.quantity,
              keyboardType: const TextInputType.numberWithOptions(decimal: true),
              onChanged: (_) => setState(() {}),
              decoration: InputDecoration(labelText: l.quotesColQty),
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: TextField(
              controller: line.unitPrice,
              keyboardType: const TextInputType.numberWithOptions(decimal: true),
              onChanged: (_) => setState(() {}),
              decoration: InputDecoration(labelText: l.quotesColUnitPrice),
            ),
          ),
          Checkbox(value: line.taxable, onChanged: (v) => setState(() => line.taxable = v ?? true)),
          if (_lines.length > 1)
            IconButton(
              icon: const Icon(Icons.remove_circle_outline),
              onPressed: () => setState(() => _lines.removeAt(i).dispose()),
            ),
        ]),
        const SizedBox(height: 8),
      ],
    );
  }

}
