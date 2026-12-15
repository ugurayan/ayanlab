import 'package:flutter/material.dart';

import '../../app/api/api_client.dart';
import '../../app/data/crm_repo.dart';
import '../../app/models/models.dart';
import '../../app/nav/transitions.dart';
import '../../app/session/session.dart';
import '../../app/theme/app_theme.dart';
import '../../app/widgets/app_scaffold.dart';
import '../../app/widgets/kit.dart';
import '../../core/i18n/l10n_context.dart';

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
      title: context.l10n.navProducts,
      accent: AppColors.products,
      actions: [
        if (canCreate) IconButton(tooltip: context.l10n.newProduct, icon: const Icon(Icons.add), onPressed: () => _open(null)),
      ],
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 4),
            child: TextField(
              onChanged: (v) => setState(() => _query = v),
              decoration: InputDecoration(
                hintText: context.l10n.productSearchHint,
                prefixIcon: const Icon(Icons.search),
                filled: true,
                fillColor: AppColors.surface,
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
              ),
            ),
          ),
          SectionLabel(context.l10n.all),
          Expanded(
            child: _loading && _products.isEmpty
                ? const Center(child: CircularProgressIndicator())
                : _error != null
                    ? ErrorState(message: _error!, onRetry: _load)
                    : visible.isEmpty
                        ? EmptyState(
                            icon: Icons.inventory_2_outlined,
                            title: _products.isEmpty ? context.l10n.noProducts : context.l10n.noMatches,
                            actionLabel: _products.isEmpty && canCreate ? context.l10n.newProduct : null,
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
                                    subtitle: [p.brand, p.model, p.sku, if (!p.active) context.l10n.inactive]
                                        .where((s) => s != null && s.isNotEmpty)
                                        .join(' · '),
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
  late final _brand = TextEditingController(text: widget.existing?.brand);
  late final _model = TextEditingController(text: widget.existing?.model);
  late final _unit = TextEditingController(text: widget.existing?.measurementUnit);
  late String? _categoryId = widget.existing?.categoryId;
  List<ProductCategory> _categories = [];
  late bool _active = widget.existing?.active ?? true;
  bool _saving = false;

  static const _newCategory = '__new__';

  @override
  void initState() {
    super.initState();
    _loadCategories();
  }

  Future<void> _loadCategories() async {
    try {
      final list = await CrmRepo.productCategories();
      if (mounted) setState(() => _categories = list);
    } on ApiException catch (_) {
      // Categories are optional; the form still works without them.
    }
  }

  Future<void> _addCategory() async {
    final l = context.l10n;
    final controller = TextEditingController();
    final name = await showDialog<String>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(l.prodCreateCategory),
        content: TextField(controller: controller, autofocus: true, decoration: InputDecoration(hintText: l.prodNewCategoryName)),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: Text(l.cancel)),
          FilledButton(onPressed: () => Navigator.pop(ctx, controller.text.trim()), child: Text(l.save)),
        ],
      ),
    );
    controller.dispose();
    if (name == null || name.isEmpty) return;
    try {
      final created = await CrmRepo.createProductCategory(name);
      if (mounted) {
        setState(() {
          _categories = [..._categories, created];
          _categoryId = created.id;
        });
      }
    } on ApiException catch (e) {
      if (mounted) ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(e.message)));
    }
  }

  @override
  void dispose() {
    for (final c in [_name, _sku, _price, _tax, _description, _brand, _model, _unit]) {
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
        'brand': _brand.text.trim().isEmpty ? null : _brand.text.trim(),
        'model': _model.text.trim().isEmpty ? null : _model.text.trim(),
        'measurementUnit': _unit.text.trim().isEmpty ? null : _unit.text.trim(),
        'categoryId': _categoryId,
        // Images are attached on the web app; editing keeps the existing image.
        'imageAttachmentId': widget.existing?.imageAttachmentId,
        'currency': widget.existing?.currency ?? 'USD',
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
          child: Text(context.l10n.cancel, style: const TextStyle(color: AppColors.products)),
        ),
        leadingWidth: 96,
        title: Text(editing ? context.l10n.editProduct : context.l10n.newProduct),
        actions: [
          if (editing && AppSession.instance.can('crm:products:delete'))
            IconButton(icon: const Icon(Icons.delete_outline), onPressed: _delete),
          TextButton(
            onPressed: _saving ? null : _save,
            child: Text(context.l10n.save, style: const TextStyle(color: AppColors.products, fontWeight: FontWeight.w700)),
          ),
        ],
      ),
      body: Form(
        key: _form,
        child: ListView(
          padding: const EdgeInsets.only(bottom: 40),
          children: [
            SectionLabel(context.l10n.sectionProduct),
            FieldRow(controller: _name, label: context.l10n.fieldName, required: true),
            FieldRow(controller: _brand, label: context.l10n.prodBrand),
            FieldRow(controller: _model, label: context.l10n.prodModel),
            FieldRow(controller: _sku, label: context.l10n.fieldSku),
            FieldRow(controller: _unit, label: context.l10n.prodMeasurementUnit),
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
              child: DropdownButtonFormField<String?>(
                initialValue: _categories.any((c) => c.id == _categoryId) ? _categoryId : null,
                decoration: InputDecoration(labelText: context.l10n.prodCategory),
                items: [
                  DropdownMenuItem<String?>(value: null, child: Text(context.l10n.prodNoCategory)),
                  for (final c in _categories) DropdownMenuItem<String?>(value: c.id, child: Text(c.name)),
                  DropdownMenuItem<String?>(value: _newCategory, child: Text(context.l10n.prodCreateCategory)),
                ],
                onChanged: (v) {
                  if (v == _newCategory) {
                    _addCategory();
                  } else {
                    setState(() => _categoryId = v);
                  }
                },
              ),
            ),
            if (widget.existing?.imageAttachmentId != null)
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
                child: Text(context.l10n.prodImageNote, style: const TextStyle(color: AppColors.muted, fontSize: 12)),
              ),
            FieldRow(controller: _price, label: context.l10n.fieldUnitPrice, required: true,
                keyboard: const TextInputType.numberWithOptions(decimal: true)),
            FieldRow(controller: _tax, label: context.l10n.fieldTaxRate, keyboard: const TextInputType.numberWithOptions(decimal: true)),
            FieldRow(controller: _description, label: context.l10n.fieldDescription, maxLines: 3),
            SwitchRow(label: context.l10n.fieldActive, value: _active, onChanged: (v) => setState(() => _active = v)),
          ],
        ),
      ),
    );
  }
}
