import 'package:flutter/material.dart';

import '../../app/api/api_client.dart';
import '../../app/data/crm_repo.dart';
import '../../app/models/models.dart';
import '../../app/nav/transitions.dart';
import '../../app/session/session.dart';
import '../../app/theme/app_theme.dart';
import '../../app/widgets/app_scaffold.dart';
import '../../app/widgets/kit.dart';

class ProductsPage extends StatefulWidget {
  const ProductsPage({super.key});

  @override
  State<ProductsPage> createState() => _ProductsPageState();
}

class _ProductsPageState extends State<ProductsPage> {
  List<Product> _products = [];
  bool _loading = true;
  String? _error;
  String _query = '';

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      final list = await CrmRepo.products();
      list.sort((a, b) => a.name.toLowerCase().compareTo(b.name.toLowerCase()));
      if (mounted) setState(() => _products = list);
    } on ApiException catch (e) {
      if (mounted) setState(() => _error = e.message);
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  Future<void> _open(Product? p) async {
    final saved = await Navigator.of(context).push<bool>(formRoute(ProductFormPage(existing: p)));
    if (saved == true) _load();
  }

  @override
  Widget build(BuildContext context) {
    final visible = _products.where((p) =>
        _query.isEmpty || p.name.toLowerCase().contains(_query.toLowerCase()) ||
        (p.sku ?? '').toLowerCase().contains(_query.toLowerCase())).toList();
    final canCreate = AppSession.instance.can('crm:products:create');
    return ModuleScaffold(
      moduleKey: 'products',
      title: 'Products',
      accent: AppColors.products,
      actions: [
        if (canCreate) IconButton(tooltip: 'New product', icon: const Icon(Icons.add), onPressed: () => _open(null)),
      ],
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 4),
            child: TextField(
              onChanged: (v) => setState(() => _query = v),
              decoration: InputDecoration(
                hintText: 'Name or SKU',
                prefixIcon: const Icon(Icons.search),
                filled: true,
                fillColor: AppColors.surface,
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
              ),
            ),
          ),
          const SectionLabel('All'),
          Expanded(
            child: _loading && _products.isEmpty
                ? const Center(child: CircularProgressIndicator())
                : _error != null
                    ? ErrorState(message: _error!, onRetry: _load)
                    : visible.isEmpty
                        ? EmptyState(
                            icon: Icons.inventory_2_outlined,
                            title: _products.isEmpty ? 'No products yet' : 'No matches',
                            actionLabel: _products.isEmpty && canCreate ? 'New product' : null,
                            onAction: () => _open(null),
                          )
                        : RefreshIndicator(
                            onRefresh: _load,
                            child: ListView.builder(
                              itemCount: visible.length,
                              itemBuilder: (_, i) {
                                final p = visible[i];
                                return StaggeredFadeIn(
                                  index: i,
                                  child: RecordTile(
                                    leading: IconBubble(icon: Icons.inventory_2_outlined, color: AppColors.products),
                                    title: p.name,
                                    subtitle: [p.sku, if (!p.active) 'Inactive'].where((s) => s != null && s.isNotEmpty).join(' · '),
                                    trailing: Text(money(p.unitPrice, p.currency), style: const TextStyle(fontWeight: FontWeight.w700)),
                                    onTap: () => _open(p),
                                  ),
                                );
                              },
                            ),
                          ),
          ),
        ],
      ),
    );
  }
}

class ProductFormPage extends StatefulWidget {
  final Product? existing;
  const ProductFormPage({super.key, this.existing});

  @override
  State<ProductFormPage> createState() => _ProductFormPageState();
}

class _ProductFormPageState extends State<ProductFormPage> {
  final _form = GlobalKey<FormState>();
  late final _name = TextEditingController(text: widget.existing?.name);
  late final _sku = TextEditingController(text: widget.existing?.sku);
  late final _price = TextEditingController(text: widget.existing == null ? '' : widget.existing!.unitPrice.toString());
  late final _tax = TextEditingController(text: widget.existing == null ? '0' : widget.existing!.taxRate.toString());
  late final _description = TextEditingController(text: widget.existing?.description);
  late bool _active = widget.existing?.active ?? true;
  bool _saving = false;

  @override
  void dispose() {
    for (final c in [_name, _sku, _price, _tax, _description]) {
      c.dispose();
    }
    super.dispose();
  }

  Future<void> _save() async {
    if (!_form.currentState!.validate()) return;
    setState(() => _saving = true);
    try {
      await CrmRepo.saveProduct(widget.existing?.id, {
        'name': _name.text.trim(),
        'sku': _sku.text.trim().isEmpty ? null : _sku.text.trim(),
        'unitPrice': double.tryParse(_price.text.trim()) ?? 0,
        'taxRate': double.tryParse(_tax.text.trim()) ?? 0,
        'currency': 'USD',
        'description': _description.text.trim().isEmpty ? null : _description.text.trim(),
        'active': _active,
      });
      if (mounted) Navigator.pop(context, true);
    } on ApiException catch (e) {
      if (mounted) ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(e.message)));
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  Future<void> _delete() async {
    try {
      await CrmRepo.deleteProduct(widget.existing!.id);
      if (mounted) Navigator.pop(context, true);
    } on ApiException catch (e) {
      if (mounted) ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(e.message)));
    }
  }

  @override
  Widget build(BuildContext context) {
    final editing = widget.existing != null;
    return Scaffold(
      appBar: AppBar(
        leading: TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Cancel', style: TextStyle(color: AppColors.products)),
        ),
        leadingWidth: 96,
        title: Text(editing ? 'Edit product' : 'New product'),
        actions: [
          if (editing && AppSession.instance.can('crm:products:delete'))
            IconButton(icon: const Icon(Icons.delete_outline), onPressed: _delete),
          TextButton(
            onPressed: _saving ? null : _save,
            child: const Text('Save', style: TextStyle(color: AppColors.products, fontWeight: FontWeight.w700)),
          ),
        ],
      ),
      body: Form(
        key: _form,
        child: ListView(
          padding: const EdgeInsets.only(bottom: 40),
          children: [
            const SectionLabel('Product'),
            FieldRow(controller: _name, label: 'Name', required: true),
            FieldRow(controller: _sku, label: 'SKU'),
            FieldRow(controller: _price, label: 'Unit price', required: true,
                keyboard: const TextInputType.numberWithOptions(decimal: true)),
            FieldRow(controller: _tax, label: 'Tax rate %', keyboard: const TextInputType.numberWithOptions(decimal: true)),
            FieldRow(controller: _description, label: 'Description', maxLines: 3),
            SwitchRow(label: 'Active', value: _active, onChanged: (v) => setState(() => _active = v)),
          ],
        ),
      ),
    );
  }
}
