import 'package:flutter/material.dart';

import '../accounting/api_api.dart';
import '../core/i18n/format.dart';
import '../core/i18n/l10n_context.dart';
import '../core/l10n/app_localizations.dart';
import '../models/models.dart';
import '../models/quote_models.dart';
import 'add_signal.dart';

String _iso(DateTime d) => '${d.year.toString().padLeft(4, '0')}-${d.month.toString().padLeft(2, '0')}-${d.day.toString().padLeft(2, '0')}';

/// Teklifler: liste, durum işlemleri (gönder / kabul / reddet / faturaya dönüştür), yeni teklif.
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

  void _reload() => setState(() => _future = widget.api.quotes());

  Future<void> _openAdd() async {
    final saved = await showDialog<bool>(
      context: context,
      builder: (_) => _QuoteForm(api: widget.api),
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
                subtitle: Text('${shortDate(context, q.issueDate)} · ${_statusLabel(context, q.status)}'),
                trailing: Text(money(context, q.total)),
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
            if (q.status == 'SENT' || q.status == 'ACCEPTED')
              ListTile(title: Text(l.quotesConvert), onTap: () => Navigator.pop(ctx, 'convert')),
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

class _QuoteForm extends StatefulWidget {
  const _QuoteForm({required this.api});
  final AccountingApi api;

  @override
  State<_QuoteForm> createState() => _QuoteFormState();
}

class _QuoteFormState extends State<_QuoteForm> {
  final _title = TextEditingController();
  final _validUntil = TextEditingController();
  List<Customer> _customers = [];
  List<Product> _products = [];
  Customer? _customer;
  DateTime _issueDate = DateTime.now();
  final List<_LineDraft> _lines = [_LineDraft()];
  bool _busy = false;
  String? _error;

  @override
  void initState() {
    super.initState();
    widget.api.customers().then((c) => setState(() => _customers = c)).catchError((_) {});
    widget.api.products().then((p) => setState(() => _products = p)).catchError((_) {});
  }

  @override
  void dispose() {
    _title.dispose();
    _validUntil.dispose();
    for (final l in _lines) {
      l.dispose();
    }
    super.dispose();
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

  Future<void> _save() async {
    final l = context.l10n;
    if (_customer == null) {
      setState(() => _error = l.quotesFieldCustomer);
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
        issueDate: _iso(_issueDate),
        validUntil: _validUntil.text.trim(),
        title: _title.text.trim(),
        lines: lines,
      );
      if (mounted) Navigator.of(context).pop(true);
    } on ApiException catch (e) {
      setState(() => _error = e.message);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    return AlertDialog(
      title: Text(l.quotesNew),
      content: SizedBox(
        width: 420,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              DropdownButtonFormField<Customer>(
                initialValue: _customer,
                isExpanded: true,
                decoration: InputDecoration(labelText: l.quotesFieldCustomer),
                items: [for (final c in _customers) DropdownMenuItem(value: c, child: Text(c.name))],
                onChanged: (c) => setState(() => _customer = c),
              ),
              TextField(controller: _title, decoration: InputDecoration(labelText: l.quotesFieldTitle)),
              ListTile(
                contentPadding: EdgeInsets.zero,
                title: Text(l.quotesFieldIssueDate),
                subtitle: Text(shortDate(context, _iso(_issueDate))),
                trailing: const Icon(Icons.calendar_today_outlined),
                onTap: () async {
                  final p = await showDatePicker(
                      context: context, initialDate: _issueDate, firstDate: DateTime(2000), lastDate: DateTime(2100));
                  if (p != null) setState(() => _issueDate = p);
                },
              ),
              TextField(
                controller: _validUntil,
                decoration: InputDecoration(labelText: l.quotesFieldValidUntil, hintText: 'YYYY-MM-DD'),
              ),
              const Divider(height: 24),
              for (var i = 0; i < _lines.length; i++) _lineEditor(i, l),
              Align(
                alignment: Alignment.centerLeft,
                child: TextButton.icon(
                  onPressed: () => setState(() => _lines.add(_LineDraft())),
                  icon: const Icon(Icons.add),
                  label: Text(l.quotesAddLine),
                ),
              ),
              if (_error != null)
                Text(_error!, style: TextStyle(color: Theme.of(context).colorScheme.error)),
            ],
          ),
        ),
      ),
      actions: [
        TextButton(onPressed: _busy ? null : () => Navigator.of(context).pop(false), child: Text(l.commonCancel)),
        FilledButton(onPressed: _busy ? null : _save, child: Text(l.commonSave)),
      ],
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
              decoration: InputDecoration(labelText: l.quotesColQty),
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: TextField(
              controller: line.unitPrice,
              keyboardType: const TextInputType.numberWithOptions(decimal: true),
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
