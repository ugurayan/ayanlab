import 'package:flutter/material.dart';

import '../../app/api/api_client.dart';
import '../../app/data/crm_repo.dart';
import '../../app/models/models.dart';
import '../../app/nav/transitions.dart';
import '../../app/session/session.dart';
import '../../app/theme/app_theme.dart';
import '../../app/widgets/app_scaffold.dart';
import '../../app/widgets/kit.dart';
import '../../app/widgets/pickers.dart';
import '../../core/i18n/l10n_context.dart';
import '../../core/l10n/app_localizations.dart';
import '../access/access_rights_page.dart';
import '../companies/companies_page.dart' show companyNameMap;

String _currencyName(AppLocalizations l, String code) => switch (code) {
      'USD' => l.currencyUsd,
      'EUR' => l.currencyEur,
      'GBP' => l.currencyGbp,
      'TRY' => l.currencyTry,
      _ => code,
    };

const _currencyCodes = ['USD', 'EUR', 'GBP', 'TRY'];

class OpportunitiesPage extends StatefulWidget {
  const OpportunitiesPage({super.key});

  @override
  State<OpportunitiesPage> createState() => _OpportunitiesPageState();
}

class _OpportunitiesPageState extends State<OpportunitiesPage> {
  List<Opportunity> _items = [];
  Map<String, String> _companies = {};
  bool _loading = true;
  String? _error;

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
      final results = await Future.wait([CrmRepo.opportunities(), companyNameMap()]);
      if (!mounted) return;
      setState(() {
        _items = results[0] as List<Opportunity>;
        _companies = results[1] as Map<String, String>;
      });
    } on ApiException catch (e) {
      if (mounted) setState(() => _error = e.message);
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  Future<void> _open(Opportunity? o) async {
    final saved = await Navigator.of(context).push<bool>(formRoute(OpportunityFormPage(existing: o)));
    if (saved == true) _load();
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final open = _items.where((o) => o.status == 'OPEN').toList();
    final openValue = open.fold<double>(0, (s, o) => s + o.expectedAmount);
    return ModuleScaffold(
      moduleKey: 'opportunities',
      title: l.navOpportunities,
      accent: AppColors.opportunities,
      actions: [
        if (AppSession.instance.can('crm:opportunities:create'))
          IconButton(tooltip: l.newOpportunity, icon: const Icon(Icons.add), onPressed: () => _open(null)),
      ],
      body: _loading && _items.isEmpty
          ? const Center(child: CircularProgressIndicator())
          : _error != null
              ? ErrorState(message: _error!, onRetry: _load)
              : RefreshIndicator(
                  onRefresh: _load,
                  child: ListView(
                    children: [
                      Container(
                        color: AppColors.surface,
                        padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
                        child: Row(
                          children: [
                            Expanded(child: _Stat(label: l.statOpen, value: '${open.length}')),
                            Expanded(child: _Stat(label: l.statOpenValue, value: money(openValue))),
                          ],
                        ),
                      ),
                      if (_items.isEmpty)
                        Padding(
                          padding: const EdgeInsets.only(top: 60),
                          child: EmptyState(icon: Icons.trending_up, title: l.noOpportunities,
                              message: l.opportunitiesEmptyHint),
                        ),
                      for (var i = 0; i < _items.length; i++)
                        StaggeredFadeIn(
                          index: i,
                          child: RecordTile(
                            leading: _StageDot(status: _items[i].status),
                            title: _items[i].name.isEmpty ? l.untitled : _items[i].name,
                            subtitle: [
                              _companies[_items[i].companyId],
                              _items[i].stage,
                              money(_items[i].expectedAmount, _items[i].currency),
                            ].where((s) => s != null && s.isNotEmpty).join(' · '),
                            trailing: const Icon(Icons.chevron_right, color: AppColors.muted),
                            onTap: () => _open(_items[i]),
                          ),
                        ),
                    ],
                  ),
                ),
    );
  }
}

class _Stat extends StatelessWidget {
  final String label;
  final String value;
  const _Stat({required this.label, required this.value});

  @override
  Widget build(BuildContext context) => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: const TextStyle(color: AppColors.muted, fontSize: 12)),
          Text(value, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w800)),
        ],
      );
}

class _StageDot extends StatelessWidget {
  final String status;
  const _StageDot({required this.status});

  @override
  Widget build(BuildContext context) {
    final color = switch (status) {
      'WON' => AppColors.success,
      'LOST' => AppColors.danger,
      _ => AppColors.brand,
    };
    return Container(width: 12, height: 40, decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(6)));
  }
}

/// Create or edit an opportunity, with customer, contact, value, stage and closing date.
class OpportunityFormPage extends StatefulWidget {
  final Opportunity? existing;
  const OpportunityFormPage({super.key, this.existing});

  @override
  State<OpportunityFormPage> createState() => _OpportunityFormPageState();
}

class _OpportunityFormPageState extends State<OpportunityFormPage> {
  final _form = GlobalKey<FormState>();
  final _name = TextEditingController();
  final _amount = TextEditingController();
  final _details = TextEditingController();
  String? _companyId;
  String? _companyName;
  String? _contactId;
  String? _contactName;
  String _currency = 'USD';
  String? _stage;
  DateTime? _closeDate;
  List<Json> _stages = [];
  bool _saving = false;

  @override
  void initState() {
    super.initState();
    final e = widget.existing;
    if (e != null) {
      _name.text = e.name;
      _amount.text = e.expectedAmount == 0 ? '' : e.expectedAmount.toString();
      _details.text = e.details ?? '';
      _companyId = e.companyId;
      _contactId = e.contactId;
      _currency = e.currency;
      _stage = e.stage;
      _closeDate = e.expectedCloseDate == null ? null : DateTime.tryParse(e.expectedCloseDate!);
    }
    _loadLookups();
  }

  Future<void> _loadLookups() async {
    try {
      final stages = await CrmRepo.stages();
      final companies = await companyNameMap();
      final contacts = await CrmRepo.contacts();
      if (!mounted) return;
      setState(() {
        _stages = stages;
        _stage ??= stages.isEmpty ? 'Lead' : stages.first['name'] as String;
        _companyName = _companyId == null ? null : companies[_companyId];
        _contactName = contacts.where((c) => c.id == _contactId).map((c) => c.fullName).firstOrNull;
      });
    } on ApiException catch (e) {
      if (mounted) ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(e.message)));
    }
  }

  @override
  void dispose() {
    _name.dispose();
    _amount.dispose();
    _details.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    if (!_form.currentState!.validate()) return;
    if (_companyId == null) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(context.l10n.chooseCustomerFirst)));
      return;
    }
    setState(() => _saving = true);
    final body = <String, dynamic>{
      'name': _name.text.trim(),
      'companyId': _companyId,
      'contactId': _contactId,
      'expectedAmount': double.tryParse(_amount.text.trim()) ?? 0,
      'currency': _currency,
      'stage': _stage,
      'expectedCloseDate': _closeDate?.toIso8601String().split('T').first,
      'details': _details.text.trim().isEmpty ? null : _details.text.trim(),
    };
    try {
      await CrmRepo.saveOpportunity(widget.existing?.id, body);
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
    final stage = _stages.where((s) => s['name'] == _stage).firstOrNull;
    return Scaffold(
      appBar: AppBar(
        leading: TextButton(
          onPressed: () => Navigator.pop(context),
          child: Text(l.cancel, style: const TextStyle(color: AppColors.brand)),
        ),
        leadingWidth: 96,
        title: Text(editing ? l.editOpportunity : l.createOpportunity),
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
            SectionLabel(l.sectionCustomer),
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
                    selectedId: _contactId, subtitleOf: (c) => c.jobTitle, allowClear: true);
                if (picked != null) {
                  setState(() {
                    _contactId = picked.id;
                    _contactName = picked.fullName;
                  });
                }
              },
            ),
            SectionLabel(l.sectionOpportunity),
            FieldRow(controller: _name, label: l.fieldOpportunityName, required: true),
            FieldRow(controller: _amount, label: l.fieldExpectedAmount, keyboard: const TextInputType.numberWithOptions(decimal: true)),
            FormRow(
              label: l.fieldCurrency,
              value: '$_currency — ${_currencyName(l, _currency)}',
              showChevron: true,
              onTap: () async {
                final v = await pickOption(context, title: l.fieldCurrency, options: {
                  for (final c in _currencyCodes) c: '$c — ${_currencyName(l, c)}',
                }, selected: _currency);
                if (v != null) setState(() => _currency = v);
              },
            ),
            FieldRow(controller: _details, label: l.fieldDetails, maxLines: 3),
            FormRow(
              label: l.fieldStage,
              value: _stage,
              required: true,
              showChevron: true,
              onTap: () async {
                final v = await pickOption(context, title: l.fieldStage,
                    options: {for (final s in _stages) s['name'] as String: '${s['name']} (${s['probability'] ?? 0}%)'},
                    selected: _stage);
                if (v != null) setState(() => _stage = v);
              },
            ),
            FormRow(label: l.fieldProbability, value: stage == null ? null : '${stage['probability']}%'),
            FormRow(
              label: l.fieldExpectedClosingDate,
              value: _closeDate == null ? null : shortDate(_closeDate!.toIso8601String()),
              showChevron: true,
              onTap: () async {
                final d = await showDatePicker(
                  context: context,
                  initialDate: _closeDate ?? DateTime.now(),
                  firstDate: DateTime(2020),
                  lastDate: DateTime(2035),
                );
                if (d != null) setState(() => _closeDate = d);
              },
            ),
            if (editing) ...[
              SectionLabel(l.sectionAccessRights),
              ListTile(
                leading: const Icon(Icons.lock_outline, color: AppColors.access),
                title: Text(l.whoMayAccess),
                trailing: const Icon(Icons.chevron_right, color: AppColors.muted),
                onTap: () => Navigator.of(context).push(slideRoute(
                  AccessRightsPage(recordType: 'opportunity', recordId: widget.existing!.id, title: widget.existing!.name),
                )),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
