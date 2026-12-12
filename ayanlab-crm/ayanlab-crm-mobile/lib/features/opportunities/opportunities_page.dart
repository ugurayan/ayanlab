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
import '../access/access_rights_page.dart';
import '../companies/companies_page.dart' show companyNameMap;

const _currencies = {'USD': 'US Dollar', 'EUR': 'Euro', 'GBP': 'British Pound', 'TRY': 'Turkish Lira'};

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
    final open = _items.where((o) => o.status == 'OPEN').toList();
    final openValue = open.fold<double>(0, (s, o) => s + o.expectedAmount);
    return ModuleScaffold(
      moduleKey: 'opportunities',
      title: 'Opportunities',
      accent: AppColors.opportunities,
      actions: [
        if (AppSession.instance.can('crm:opportunities:create'))
          IconButton(tooltip: 'New opportunity', icon: const Icon(Icons.add), onPressed: () => _open(null)),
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
                            Expanded(child: _Stat(label: 'Open', value: '${open.length}')),
                            Expanded(child: _Stat(label: 'Open value', value: money(openValue))),
                          ],
                        ),
                      ),
                      if (_items.isEmpty)
                        const Padding(
                          padding: EdgeInsets.only(top: 60),
                          child: EmptyState(icon: Icons.trending_up, title: 'No opportunities yet',
                              message: 'Opportunities track deals through your sales stages.'),
                        ),
                      for (var i = 0; i < _items.length; i++)
                        StaggeredFadeIn(
                          index: i,
                          child: RecordTile(
                            leading: _StageDot(status: _items[i].status),
                            title: _items[i].name.isEmpty ? '(untitled)' : _items[i].name,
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
      _ => AppColors.opportunities,
    };
    return Container(width: 12, height: 40, decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(6)));
  }
}

/// Create or edit an opportunity, mirroring the reference "Create Opportunity" form.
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
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Choose a customer first')));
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
    final editing = widget.existing != null;
    final stage = _stages.where((s) => s['name'] == _stage).firstOrNull;
    return Scaffold(
      appBar: AppBar(
        leading: TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Cancel', style: TextStyle(color: AppColors.opportunities)),
        ),
        leadingWidth: 96,
        title: Text(editing ? 'Edit opportunity' : 'Create opportunity'),
        actions: [
          TextButton(
            onPressed: _saving ? null : _save,
            child: _saving
                ? const SizedBox(width: 18, height: 18, child: CircularProgressIndicator(strokeWidth: 2))
                : const Text('Save', style: TextStyle(color: AppColors.opportunities, fontWeight: FontWeight.w700)),
          ),
        ],
      ),
      body: Form(
        key: _form,
        child: ListView(
          padding: const EdgeInsets.only(bottom: 40),
          children: [
            const SectionLabel('Customer'),
            FormRow(
              label: 'Customer',
              value: _companyName,
              required: true,
              showChevron: true,
              onTap: () async {
                final list = await CrmRepo.companies();
                if (!context.mounted) return;
                final picked = await pickFromList<Company>(context,
                    title: 'Customer', items: list, labelOf: (c) => c.name, idOf: (c) => c.id, selectedId: _companyId);
                if (picked != null) {
                  setState(() {
                    _companyId = picked.id;
                    _companyName = picked.name;
                  });
                }
              },
            ),
            FormRow(
              label: 'Primary contact',
              value: _contactName,
              showChevron: true,
              onTap: () async {
                final list = await CrmRepo.contacts();
                if (!context.mounted) return;
                final picked = await pickFromList<Contact>(context,
                    title: 'Primary contact', items: list, labelOf: (c) => c.fullName, idOf: (c) => c.id,
                    selectedId: _contactId, subtitleOf: (c) => c.jobTitle, allowClear: true);
                if (picked != null) {
                  setState(() {
                    _contactId = picked.id;
                    _contactName = picked.fullName;
                  });
                }
              },
            ),
            const SectionLabel('Opportunity'),
            FieldRow(controller: _name, label: 'Opportunity name', required: true),
            FieldRow(controller: _amount, label: 'Expected amount', keyboard: const TextInputType.numberWithOptions(decimal: true)),
            FormRow(
              label: 'Currency',
              value: '$_currency — ${_currencies[_currency]}',
              showChevron: true,
              onTap: () async {
                final v = await pickOption(context, title: 'Currency', options: {
                  for (final e in _currencies.entries) e.key: '${e.key} — ${e.value}',
                }, selected: _currency);
                if (v != null) setState(() => _currency = v);
              },
            ),
            FieldRow(controller: _details, label: 'Details', maxLines: 3),
            FormRow(
              label: 'Stage',
              value: _stage,
              required: true,
              showChevron: true,
              onTap: () async {
                final v = await pickOption(context, title: 'Stage',
                    options: {for (final s in _stages) s['name'] as String: '${s['name']} (${s['probability'] ?? 0}%)'},
                    selected: _stage);
                if (v != null) setState(() => _stage = v);
              },
            ),
            FormRow(label: 'Probability', value: stage == null ? null : '${stage['probability']}%'),
            FormRow(
              label: 'Expected closing date',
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
              const SectionLabel('Access rights'),
              ListTile(
                leading: const Icon(Icons.lock_outline, color: AppColors.access),
                title: const Text('Who may access this record?'),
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
