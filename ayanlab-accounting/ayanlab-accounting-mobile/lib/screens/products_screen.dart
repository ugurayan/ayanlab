import 'package:flutter/material.dart';

import '../accounting/api_api.dart';
import '../core/i18n/format.dart';
import '../core/i18n/l10n_context.dart';
import '../models/models.dart';
import 'add_signal.dart';

/// Ürünler bölümü: liste + "ürün ekle" formu.
class ProductsSection extends StatefulWidget {
  const ProductsSection({super.key, required this.api, required this.addSignal});
  final AccountingApi api;
  final ValueNotifier<int> addSignal;

  @override
  State<ProductsSection> createState() => _ProductsSectionState();
}

class _ProductsSectionState extends State<ProductsSection> with AddSignalMixin<ProductsSection> {
  late Future<List<Product>> _future;

  @override
  ValueNotifier<int>? get addSignal => widget.addSignal;

  @override
  void initState() {
    super.initState();
    _future = widget.api.products();
  }

  @override
  void onAdd() => _openAdd();

  void _reload() => setState(() => _future = widget.api.products());

  Future<void> _openAdd() async {
    final saved = await showDialog<bool>(
      context: context,
      builder: (_) => _ProductForm(api: widget.api),
    );
    if (saved == true) _reload();
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    return RefreshIndicator(
      onRefresh: () async => _reload(),
      child: FutureBuilder<List<Product>>(
        future: _future,
        builder: (context, snap) {
          if (snap.connectionState != ConnectionState.done) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snap.hasError) return Center(child: Text(l.mobileLoadFailed('${snap.error}')));
          final items = snap.data!;
          if (items.isEmpty) return Center(child: Text(l.commonNone));
          return ListView.separated(
            padding: const EdgeInsets.only(bottom: 90),
            itemCount: items.length,
            separatorBuilder: (_, _) => const Divider(height: 1),
            itemBuilder: (context, i) {
              final p = items[i];
              return ListTile(
                title: Text(p.name),
                subtitle: Text(money(context, p.unitPrice)),
                trailing: Text(p.taxable ? l.commonYes : l.commonNo),
              );
            },
          );
        },
      ),
    );
  }
}

class _ProductForm extends StatefulWidget {
  const _ProductForm({required this.api});
  final AccountingApi api;

  @override
  State<_ProductForm> createState() => _ProductFormState();
}

class _ProductFormState extends State<_ProductForm> {
  final _name = TextEditingController();
  final _price = TextEditingController();
  bool _taxable = true;
  bool _busy = false;
  String? _error;

  @override
  void dispose() {
    _name.dispose();
    _price.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    final l = context.l10n;
    final price = double.tryParse(_price.text.trim().replaceAll(',', '.'));
    if (_name.text.trim().isEmpty || price == null || price < 0) {
      setState(() => _error = l.productsFieldName);
      return;
    }
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      await widget.api.createProduct(name: _name.text.trim(), unitPrice: price, taxable: _taxable);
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
      title: Text(l.productsAdd),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          TextField(controller: _name, decoration: InputDecoration(labelText: l.productsFieldName)),
          TextField(
            controller: _price,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            decoration: InputDecoration(labelText: l.productsFieldUnitPrice),
          ),
          SwitchListTile(
            contentPadding: EdgeInsets.zero,
            title: Text(l.productsFieldTaxable),
            value: _taxable,
            onChanged: (v) => setState(() => _taxable = v),
          ),
          if (_error != null)
            Text(_error!, style: TextStyle(color: Theme.of(context).colorScheme.error)),
        ],
      ),
      actions: [
        TextButton(onPressed: _busy ? null : () => Navigator.of(context).pop(false), child: Text(l.commonCancel)),
        FilledButton(onPressed: _busy ? null : _save, child: Text(l.commonSave)),
      ],
    );
  }
}
