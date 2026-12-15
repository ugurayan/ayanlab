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
import '../access/access_rights_page.dart';
import '../companies/companies_page.dart' show companyNameMap;

const _quoteStatusKeys = ['DRAFT', 'SENT', 'ACCEPTED', 'REJECTED', 'EXPIRED'];

String _quoteStatusLabel(AppLocalizations l, String s) => switch (s) {
      'DRAFT' => l.statusDraft,
      'SENT' => l.statusSent,
      'ACCEPTED' => l.statusAccepted,
      'REJECTED' => l.statusRejected,
      'EXPIRED' => l.statusExpired,
      _ => s,
    };

class QuotesPage extends StatefulWidget {
  const QuotesPage({super.key});

  @override
  State<QuotesPage> createState() => _QuotesPageState();
}

class _QuotesPageState extends State<QuotesPage> {
  List<Quote> _quotes = [];
  Map<String, String> _companies = {};
  bool _loading = true;
  String? _error;
  String _filter = 'ALL';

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
      final results = await Future.wait([CrmRepo.quotes(), companyNameMap()]);
      if (!mounted) return;
      setState(() {
        _quotes = results[0] as List<Quote>;
        _companies = results[1] as Map<String, String>;
      });
    } on ApiException catch (e) {
      if (mounted) setState(() => _error = e.message);
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  Future<void> _open({Quote? quote}) async {
    final saved = await Navigator.of(context).push<bool>(formRoute(QuoteFormPage(existing: quote)));
    if (saved == true) _load();
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final visible = _filter == 'ALL' ? _quotes : _quotes.where((q) => q.status == _filter).toList();
    final total = visible.fold<double>(0, (s, q) => s + q.total);
    final canCreate = AppSession.instance.can('crm:quotes:create');
    return ModuleScaffold(
      moduleKey: 'quotes',
      title: l.navQuotes,
      accent: AppColors.quotes,
      actions: [
        if (canCreate) IconButton(tooltip: l.newQuote, icon: const Icon(Icons.add), onPressed: () => _open()),
      ],
      body: _loading && _quotes.isEmpty
          ? const Center(child: CircularProgressIndicator())
          : _error != null
              ? ErrorState(message: _error!, onRetry: _load)
              : RefreshIndicator(
                  onRefresh: _load,
                  child: ListView(
                    children: [
                      _FilterBar(
                        selected: _filter,
                        counts: {
                          'ALL': _quotes.length,
                          for (final s in _quoteStatusKeys) s: _quotes.where((q) => q.status == s).length,
                        },
                        onSelect: (s) => setState(() => _filter = s),
                      ),
                      Container(
                        color: AppColors.surface,
                        padding: const EdgeInsets.fromLTRB(16, 10, 16, 10),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                                _filter == 'ALL'
                                    ? l.statusAll.toUpperCase()
                                    : _quoteStatusLabel(l, _filter).toUpperCase(),
                                style: const TextStyle(fontWeight: FontWeight.w700, color: AppColors.muted)),
                            Text(money(total), style: const TextStyle(fontWeight: FontWeight.w700)),
                          ],
                        ),
                      ),
                      if (visible.isEmpty)
                        Padding(
                          padding: const EdgeInsets.only(top: 60),
                          child: EmptyState(
                            icon: Icons.verified_outlined,
                            title: l.noQuotesFound,
                            actionLabel: canCreate ? l.addNewQuote : null,
                            onAction: () => _open(),
                          ),
                        ),
                      for (var i = 0; i < visible.length; i++)
                        StaggeredFadeIn(
                          index: i,
                          child: RecordTile(
                            leading: Container(
                              width: 40,
                              height: 40,
                              decoration: BoxDecoration(color: AppColors.brandSoft, shape: BoxShape.circle),
                              child: const Icon(Icons.verified_outlined, color: AppColors.brand),
                            ),
                            title: visible[i].subject?.isNotEmpty == true
                                ? visible[i].subject!
                                : (visible[i].quoteNumber ?? l.quoteFallback),
                            subtitle: [
                              _companies[visible[i].companyId],
                              _quoteStatusLabel(l, visible[i].status),
                            ].where((s) => s != null && s.isNotEmpty).join(' · '),
                            trailing: Text(money(visible[i].total, visible[i].currency),
                                style: const TextStyle(fontWeight: FontWeight.w700)),
                            onTap: () => _open(quote: visible[i]),
                          ),
                        ),
                    ],
                  ),
                ),
    );
  }
}

class _FilterBar extends StatelessWidget {
  final String selected;
  final Map<String, int> counts;
  final ValueChanged<String> onSelect;
  const _FilterBar({required this.selected, required this.counts, required this.onSelect});

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    return SizedBox(
      height: 52,
      child: ListView(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        children: [
          for (final key in counts.keys)
            Padding(
              padding: const EdgeInsets.only(right: 8),
              child: ChoiceChip(
                selected: selected == key,
                selectedColor: AppColors.brandSoft,
                label: Text('${key == 'ALL' ? l.statusAll : _quoteStatusLabel(l, key)} (${counts[key]})'),
                onSelected: (_) => onSelect(key),
              ),
            ),
        ],
      ),
    );
  }
}

/// Create or edit a quote: related opportunity, customer, lines, discount and totals.
class QuoteFormPage extends StatefulWidget {
  final Quote? existing;
  const QuoteFormPage({super.key, this.existing});

  @override
  State<QuoteFormPage> createState() => _QuoteFormPageState();
}

class _QuoteFormPageState extends State<QuoteFormPage> {
  final _form = GlobalKey<FormState>();
  final _subject = TextEditingController();
  final _discount = TextEditingController(text: '0');
  final _lines = <DocLine>[];
  List<Opportunity> _opportunities = [];
  List<Product> _products = [];
  String? _opportunityId;
  String? _opportunityName;
  String? _companyId;
  String? _companyName;
  String? _contactId;
  String? _contactName;
  bool _pricesIncludeTax = false;
  String _discountType = 'PERCENT';
  bool _loading = true;
  bool _saving = false;

  @override
  void initState() {
    super.initState();
    _bootstrap();
  }

  Future<void> _bootstrap() async {
    try {
      final opps = await CrmRepo.opportunities();
      final products = await CrmRepo.products();
      final companies = await CrmRepo.companies();
      final contacts = await CrmRepo.contacts();
      Json? detail;
      if (widget.existing != null) detail = await CrmRepo.quoteDetail(widget.existing!.id);
      if (!mounted) return;
      setState(() {
        _opportunities = opps;
        _products = products.where((p) => p.active).toList();
        if (detail != null) {
          final doc = detail['document'] as Json;
          _subject.text = doc['subject']?.toString() ?? '';
          _opportunityId = doc['opportunityId']?.toString();
          _companyId = doc['companyId']?.toString();
          _contactId = doc['contactId']?.toString();
          _pricesIncludeTax = doc['pricesIncludeTax'] == true;
          _discountType = doc['discountType']?.toString() ?? 'PERCENT';
          _discount.text = '${doc['discountValue'] ?? 0}';
          _lines
            ..clear()
            ..addAll((detail['lines'] as List? ?? const []).whereType<Json>().map(DocLine.fromJson));
        }
        _opportunityName = opps.where((o) => o.id == _opportunityId).map((o) => o.name).firstOrNull;
        _companyName = companies.where((c) => c.id == _companyId).map((c) => c.name).firstOrNull;
        _contactName = contacts.where((c) => c.id == _contactId).map((c) => c.fullName).firstOrNull;
        _loading = false;
      });
    } on ApiException catch (e) {
      if (mounted) {
        setState(() => _loading = false);
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(e.message)));
      }
    }
  }

  @override
  void dispose() {
    _subject.dispose();
    _discount.dispose();
    super.dispose();
  }

  double get _subtotal => _lines.fold(0, (s, l) => s + l.lineTotal);

  double get _discountAmount {
    final v = double.tryParse(_discount.text) ?? 0;
    return _discountType == 'PERCENT' ? _subtotal * v / 100 : v;
  }

  Future<void> _save() async {
    if (!_form.currentState!.validate()) return;
    if (_opportunityId == null || _companyId == null) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(context.l10n.quoteNeedsRelated)));
      return;
    }
    setState(() => _saving = true);
    final body = <String, dynamic>{
      'subject': _subject.text.trim().isEmpty ? null : _subject.text.trim(),
      'opportunityId': _opportunityId,
      'companyId': _companyId,
      'contactId': _contactId,
      'status': widget.existing?.status ?? 'DRAFT',
      'pricesIncludeTax': _pricesIncludeTax,
      'discountType': _discountType,
      'discountValue': double.tryParse(_discount.text) ?? 0,
      'lines': [for (var i = 0; i < _lines.length; i++) _lines[i].toJson(i)],
    };
    try {
      await CrmRepo.saveQuote(widget.existing?.id, body);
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
    final editing = widget.existing != null;
    return Scaffold(
      appBar: AppBar(
        leading: TextButton(
          onPressed: () => Navigator.pop(context),
          child: Text(l.cancel, style: const TextStyle(color: AppColors.brand)),
        ),
        leadingWidth: 96,
        title: Text(editing ? l.editQuote : l.createQuote),
        actions: [
          TextButton(
            onPressed: _saving || _loading ? null : _save,
            child: _saving
                ? const SizedBox(width: 18, height: 18, child: CircularProgressIndicator(strokeWidth: 2))
                : Text(l.save, style: const TextStyle(color: AppColors.brand, fontWeight: FontWeight.w700)),
          ),
        ],
      ),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : Form(
              key: _form,
              child: ListView(
                padding: const EdgeInsets.only(bottom: 40),
                children: [
                  FormRow(
                    label: l.fieldRelatedOpportunity,
                    value: _opportunityName,
                    required: true,
                    showChevron: true,
                    onTap: () async {
                      final picked = await pickFromList<Opportunity>(context,
                          title: l.fieldRelatedOpportunity, items: _opportunities, labelOf: (o) => o.name,
                          idOf: (o) => o.id, selectedId: _opportunityId);
                      if (picked != null) {
                        setState(() {
                          _opportunityId = picked.id;
                          _opportunityName = picked.name;
                          _companyId ??= picked.companyId;
                        });
                      }
                    },
                  ),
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
                    label: l.fieldPrimaryContact,
                    value: _contactName,
                    showChevron: true,
                    onTap: () async {
                      final list = await CrmRepo.contacts();
                      if (!context.mounted) return;
                      final picked = await pickFromList<Contact>(context,
                          title: l.fieldPrimaryContact, items: list, labelOf: (c) => c.fullName, idOf: (c) => c.id,
                          selectedId: _contactId, allowClear: true);
                      setState(() {
                        _contactId = picked?.id;
                        _contactName = picked?.fullName;
                      });
                    },
                  ),
                  FieldRow(controller: _subject, label: l.fieldSubject),
                  SectionLabel(l.sectionOrderItems),
                  FormRow(
                    label: l.fieldPricesAre,
                    value: _pricesIncludeTax ? l.priceInclTax : l.priceExclTax,
                    showChevron: true,
                    onTap: () async {
                      final v = await pickOption(context, title: l.fieldPricesAre,
                          options: {'EXCL': l.priceExclTax, 'INCL': l.priceInclTax},
                          selected: _pricesIncludeTax ? 'INCL' : 'EXCL');
                      if (v != null) setState(() => _pricesIncludeTax = v == 'INCL');
                    },
                  ),
                  LineEditor(
                    lines: _lines,
                    products: _products,
                    accent: AppColors.brand,
                    onChanged: () => setState(() {}),
                    onAddItem: (ctx, products) => _addItem(ctx, products),
                  ),
                  SectionLabel(l.sectionTotalPrice),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(16, 10, 16, 6),
                    child: Row(
                      children: [
                        Expanded(child: Text(l.fieldDiscountType)),
                        SegmentedButton<String>(
                          segments: [
                            ButtonSegment(value: 'PERCENT', label: Text(l.discountPercent)),
                            ButtonSegment(value: 'AMOUNT', label: Text(l.discountAmount)),
                          ],
                          selected: {_discountType},
                          onSelectionChanged: (s) => setState(() => _discountType = s.first),
                        ),
                      ],
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: TextFormField(
                      controller: _discount,
                      keyboardType: const TextInputType.numberWithOptions(decimal: true),
                      decoration: InputDecoration(labelText: l.fieldDiscount),
                      onChanged: (_) => setState(() {}),
                    ),
                  ),
                  const SizedBox(height: 8),
                  _TotalsRow(label: l.labelSubtotal, value: money(_subtotal)),
                  _TotalsRow(label: l.fieldDiscount, value: '−${money(_discountAmount)}'),
                  _TotalsRow(label: l.labelEstimatedTotal, value: money(_subtotal - _discountAmount), strong: true),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(16, 4, 16, 0),
                    child: Text(l.taxNotice, style: const TextStyle(color: AppColors.muted, fontSize: 12)),
                  ),
                  if (editing) ...[
                    SectionLabel(l.sectionAccessRights),
                    ListTile(
                      leading: const Icon(Icons.lock_outline, color: AppColors.access),
                      title: Text(l.whoMayAccess),
                      trailing: const Icon(Icons.chevron_right, color: AppColors.muted),
                      onTap: () => Navigator.of(context).push(slideRoute(
                        AccessRightsPage(recordType: 'quote', recordId: widget.existing!.id,
                            title: widget.existing!.subject ?? l.quoteFallback),
                      )),
                    ),
                  ],
                ],
              ),
            ),
    );
  }

  Future<DocLine?> _addItem(BuildContext context, List<Product> products) {
    return showModalBottomSheet<DocLine>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (ctx) => _NewItemSheet(products: products),
    );
  }
}

class _TotalsRow extends StatelessWidget {
  final String label;
  final String value;
  final bool strong;
  const _TotalsRow({required this.label, required this.value, this.strong = false});

  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(label, style: TextStyle(fontWeight: strong ? FontWeight.w800 : FontWeight.w400)),
            Text(value, style: TextStyle(fontWeight: strong ? FontWeight.w800 : FontWeight.w600)),
          ],
        ),
      );
}

/// Pick a product (or type a custom line) and set quantity and price, for a new line.
class _NewItemSheet extends StatefulWidget {
  final List<Product> products;
  const _NewItemSheet({required this.products});

  @override
  State<_NewItemSheet> createState() => _NewItemSheetState();
}

class _NewItemSheetState extends State<_NewItemSheet> {
  String? _productId;
  final _title = TextEditingController();
  final _qty = TextEditingController(text: '1');
  final _price = TextEditingController(text: '0');

  @override
  void dispose() {
    _title.dispose();
    _qty.dispose();
    _price.dispose();
    super.dispose();
  }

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
              subtitle: Text(product == null ? l.chooseProductOptional : (product.sku ?? '')),
              trailing: const Icon(Icons.chevron_right),
              onTap: () async {
                final picked = await pickFromList<Product>(context,
                    title: l.fieldProduct, items: widget.products, labelOf: (p) => p.name, idOf: (p) => p.id,
                    selectedId: _productId, subtitleOf: (p) => money(p.unitPrice, p.currency));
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
                onPressed: () => Navigator.pop(
                  context,
                  DocLine(
                    lineType: 'ITEM',
                    productId: _productId,
                    title: _title.text.trim(),
                    quantity: double.tryParse(_qty.text) ?? 1,
                    unitPrice: double.tryParse(_price.text) ?? 0,
                  ),
                ),
                child: Text(l.addItem),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
