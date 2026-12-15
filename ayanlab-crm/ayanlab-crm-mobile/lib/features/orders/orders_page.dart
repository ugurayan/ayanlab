import 'package:flutter/material.dart';

import '../../app/api/api_client.dart';
import '../../app/data/crm_repo.dart';
import '../../app/models/models.dart';
import '../../app/nav/transitions.dart';
import '../../app/session/session.dart';
import '../../app/theme/app_theme.dart';
import '../../app/widgets/app_scaffold.dart';
import '../../app/widgets/kit.dart';
import '../../app/widgets/line_editor.dart';
import '../../app/widgets/pickers.dart';
import '../../core/i18n/l10n_context.dart';
import '../../core/l10n/app_localizations.dart';
import '../companies/companies_page.dart' show companyNameMap;

const _orderStatusKeys = ['NEW', 'CONFIRMED', 'SHIPPED', 'CLOSED', 'CANCELLED'];

String _orderStatusLabel(AppLocalizations l, String s) => switch (s) {
      'NEW' => l.statusNew,
      'CONFIRMED' => l.statusConfirmed,
      'SHIPPED' => l.statusShipped,
      'CLOSED' => l.statusClosed,
      'CANCELLED' => l.statusCancelled,
      _ => s,
    };

/// Customer orders (direction CUSTOMER). Supplier orders share the same API and can be added later.
class OrdersPage extends StatefulWidget {
  const OrdersPage({super.key});

  @override
  State<OrdersPage> createState() => _OrdersPageState();
}

class _OrdersPageState extends State<OrdersPage> {
  List<SalesOrder> _orders = [];
  Map<String, String> _companies = {};
  bool _loading = true;
  String? _error;
  bool _openOnly = true;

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
      final results = await Future.wait([CrmRepo.orders(), companyNameMap()]);
      if (!mounted) return;
      setState(() {
        _orders = (results[0] as List<SalesOrder>).where((o) => o.direction == 'CUSTOMER').toList();
        _companies = results[1] as Map<String, String>;
      });
    } on ApiException catch (e) {
      if (mounted) setState(() => _error = e.message);
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    const closed = {'CLOSED', 'CANCELLED'};
    final visible = _openOnly ? _orders.where((o) => !closed.contains(o.status)).toList() : _orders;
    final canCreate = AppSession.instance.can('crm:orders:create');
    return ModuleScaffold(
      moduleKey: 'orders',
      title: l.navOrders,
      accent: AppColors.orders,
      actions: [
        if (canCreate)
          IconButton(
            tooltip: l.newOrder,
            icon: const Icon(Icons.add),
            onPressed: () async {
              final saved = await Navigator.of(context).push<bool>(formRoute(const OrderFormPage()));
              if (saved == true) _load();
            },
          ),
      ],
      body: _loading && _orders.isEmpty
          ? const Center(child: CircularProgressIndicator())
          : _error != null
              ? ErrorState(message: _error!, onRetry: _load)
              : RefreshIndicator(
                  onRefresh: _load,
                  child: ListView(
                    children: [
                      Padding(
                        padding: const EdgeInsets.fromLTRB(12, 10, 12, 0),
                        child: SegmentedButton<bool>(
                          segments: [
                            ButtonSegment(value: true, label: Text(l.openOrders)),
                            ButtonSegment(value: false, label: Text(l.allOrders)),
                          ],
                          selected: {_openOnly},
                          onSelectionChanged: (s) => setState(() => _openOnly = s.first),
                        ),
                      ),
                      SectionLabel(l.sectionOrders),
                      if (visible.isEmpty)
                        Padding(
                          padding: const EdgeInsets.only(top: 40),
                          child: EmptyState(icon: Icons.receipt_long_outlined, title: l.noOrdersHere,
                              message: l.ordersEmptyHint),
                        ),
                      for (var i = 0; i < visible.length; i++)
                        StaggeredFadeIn(
                          index: i,
                          child: RecordTile(
                            leading: Container(
                              width: 40,
                              height: 40,
                              decoration: const BoxDecoration(color: AppColors.brand, shape: BoxShape.circle),
                              child: const Icon(Icons.receipt_long_outlined, color: Colors.white, size: 20),
                            ),
                            title: visible[i].orderNumber ?? l.orderFallback,
                            subtitle: [
                              _companies[visible[i].companyId],
                              _orderStatusLabel(l, visible[i].status),
                            ].where((s) => s != null && s.isNotEmpty).join(' · '),
                            trailing: Text(money(visible[i].total, visible[i].currency),
                                style: const TextStyle(fontWeight: FontWeight.w700)),
                          ),
                        ),
                    ],
                  ),
                ),
    );
  }
}

class OrderFormPage extends StatefulWidget {
  const OrderFormPage({super.key});

  @override
  State<OrderFormPage> createState() => _OrderFormPageState();
}

class _OrderFormPageState extends State<OrderFormPage> {
  final _form = GlobalKey<FormState>();
  final _notes = TextEditingController();
  final _lines = <DocLine>[];
  List<Product> _products = [];
  String? _companyId;
  String? _companyName;
  String _status = 'NEW';
  String _currency = 'USD';
  DateTime _orderDate = DateTime.now();
  DateTime? _dueDate;
  bool _saving = false;

  @override
  void initState() {
    super.initState();
    CrmRepo.products().then((p) {
      if (mounted) setState(() => _products = p.where((x) => x.active).toList());
    });
  }

  @override
  void dispose() {
    _notes.dispose();
    super.dispose();
  }

  String _d(DateTime? d) => d == null ? '—' : d.toIso8601String().split('T').first;

  Future<void> _save() async {
    if (!_form.currentState!.validate()) return;
    if (_companyId == null) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(context.l10n.chooseCustomerFirst)));
      return;
    }
    setState(() => _saving = true);
    try {
      await CrmRepo.saveOrder(null, {
        'direction': 'CUSTOMER',
        'status': _status,
        'companyId': _companyId,
        'currency': _currency,
        'orderDate': _d(_orderDate),
        'dueDate': _dueDate == null ? null : _d(_dueDate),
        'notes': _notes.text.trim().isEmpty ? null : _notes.text.trim(),
        'lines': [for (var i = 0; i < _lines.length; i++) _lines[i].toJson(i)],
      });
      if (mounted) Navigator.pop(context, true);
    } on ApiException catch (e) {
      if (mounted) ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(e.message)));
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final statusOptions = {for (final k in _orderStatusKeys) k: _orderStatusLabel(l, k)};
    return Scaffold(
      appBar: AppBar(
        leading: TextButton(
          onPressed: () => Navigator.pop(context),
          child: Text(l.cancel, style: const TextStyle(color: AppColors.brand)),
        ),
        leadingWidth: 96,
        title: Text(l.newCustomerOrder),
        actions: [
          TextButton(
            onPressed: _saving ? null : _save,
            child: _saving
                ? const SizedBox(width: 18, height: 18, child: CircularProgressIndicator(strokeWidth: 2))
                : Text(l.save, style: const TextStyle(color: AppColors.brand, fontWeight: FontWeight.w700)),
          ),
        ],
      ),
      body: Form(
        key: _form,
        child: ListView(
          padding: const EdgeInsets.only(bottom: 40),
          children: [
            FormRow(
              label: l.fieldCustomer,
              value: _companyName,
              required: true,
              showChevron: true,
              onTap: () async {
                final list = await CrmRepo.companies();
                if (!context.mounted) return;
                final picked = await pickFromList<Company>(context,
                    title: l.fieldCustomer, items: list, labelOf: (c) => c.name, idOf: (c) => c.id,
                    selectedId: _companyId);
                if (picked != null) {
                  setState(() {
                    _companyId = picked.id;
                    _companyName = picked.name;
                  });
                }
              },
            ),
            FormRow(
              label: l.fieldStatus,
              value: _orderStatusLabel(l, _status),
              showChevron: true,
              onTap: () async {
                final v = await pickOption(context, title: l.fieldStatus, options: statusOptions, selected: _status);
                if (v != null) setState(() => _status = v);
              },
            ),
            FormRow(
              label: l.fieldCurrency,
              value: _currency,
              showChevron: true,
              onTap: () async {
                final v = await pickOption(context, title: l.fieldCurrency,
                    options: const {'USD': 'USD', 'EUR': 'EUR', 'GBP': 'GBP', 'TRY': 'TRY'}, selected: _currency);
                if (v != null) setState(() => _currency = v);
              },
            ),
            FormRow(
              label: l.fieldOrderDate,
              value: _d(_orderDate),
              showChevron: true,
              onTap: () async {
                final d = await showDatePicker(context: context, initialDate: _orderDate,
                    firstDate: DateTime(2020), lastDate: DateTime(2035));
                if (d != null) setState(() => _orderDate = d);
              },
            ),
            FormRow(
              label: l.fieldDueDate,
              value: _dueDate == null ? null : _d(_dueDate),
              showChevron: true,
              onTap: () async {
                final d = await showDatePicker(context: context, initialDate: _dueDate ?? _orderDate,
                    firstDate: DateTime(2020), lastDate: DateTime(2035));
                if (d != null) setState(() => _dueDate = d);
              },
            ),
            FieldRow(controller: _notes, label: l.fieldNotes, maxLines: 3),
            SectionLabel(l.sectionOrderItems),
            LineEditor(
              lines: _lines,
              products: _products,
              accent: AppColors.brand,
              onChanged: () => setState(() {}),
              onAddItem: (ctx, products) => showModalBottomSheet<DocLine>(
                context: ctx,
                isScrollControlled: true,
                showDragHandle: true,
                builder: (sheet) => _OrderItemSheet(products: products),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _OrderItemSheet extends StatefulWidget {
  final List<Product> products;
  const _OrderItemSheet({required this.products});

  @override
  State<_OrderItemSheet> createState() => _OrderItemSheetState();
}

class _OrderItemSheetState extends State<_OrderItemSheet> {
  String? _productId;
  final _title = TextEditingController();
  final _qty = TextEditingController(text: '1');
  final _price = TextEditingController(text: '0');

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final product = widget.products.where((p) => p.id == _productId).firstOrNull;
    return Padding(
      padding: EdgeInsets.only(bottom: MediaQuery.viewInsetsOf(context).bottom),
      child: SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            ListTile(
              title: Text(product?.name ?? l.chooseProduct),
              trailing: const Icon(Icons.chevron_right),
              onTap: () async {
                final picked = await pickFromList<Product>(context,
                    title: l.fieldProduct, items: widget.products, labelOf: (p) => p.name, idOf: (p) => p.id,
                    selectedId: _productId);
                if (picked != null) {
                  setState(() {
                    _productId = picked.id;
                    _title.text = picked.name;
                    _price.text = picked.unitPrice.toString();
                  });
                }
              },
            ),
            FieldRow(controller: _title, label: l.fieldDescription),
            FieldRow(controller: _qty, label: l.fieldQuantity, keyboard: const TextInputType.numberWithOptions(decimal: true)),
            FieldRow(controller: _price, label: l.fieldUnitPrice, keyboard: const TextInputType.numberWithOptions(decimal: true)),
            const SizedBox(height: 12),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: FilledButton(
                style: FilledButton.styleFrom(backgroundColor: AppColors.brand),
                onPressed: () => Navigator.pop(context, DocLine(
                  lineType: 'ITEM',
                  productId: _productId,
                  title: _title.text.trim(),
                  quantity: double.tryParse(_qty.text) ?? 1,
                  unitPrice: double.tryParse(_price.text) ?? 0,
                )),
                child: Text(l.addItem),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
