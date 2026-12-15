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
import '../../core/l10n/app_localizations.dart';
import '../access/access_rights_page.dart';

/// Id to display name for companies, used by contacts and opportunities.
Future<Map<String, String>> companyNameMap() async {
  final companies = await CrmRepo.companies();
  return {for (final c in companies) c.id: c.name};
}

class CompaniesPage extends StatefulWidget {
  const CompaniesPage({super.key});

  @override
  State<CompaniesPage> createState() => _CompaniesPageState();
}

class _CompaniesPageState extends State<CompaniesPage> {
  List<Company> _companies = [];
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
      final list = await CrmRepo.companies();
      list.sort((a, b) => a.name.toLowerCase().compareTo(b.name.toLowerCase()));
      if (mounted) setState(() => _companies = list);
    } on ApiException catch (e) {
      if (mounted) setState(() => _error = e.message);
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  Future<void> _open(Company? company) async {
    final saved = await Navigator.of(context).push<bool>(formRoute(CompanyFormPage(existing: company)));
    if (saved == true) _load();
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final visible = _companies
        .where((c) => _query.isEmpty || c.name.toLowerCase().contains(_query.toLowerCase()))
        .toList();
    final canCreate = AppSession.instance.can('crm:companies:create');
    return ModuleScaffold(
      moduleKey: 'companies',
      title: l.navCompanies,
      accent: AppColors.companies,
      actions: [
        if (canCreate) IconButton(tooltip: l.newCompany, icon: const Icon(Icons.add), onPressed: () => _open(null)),
      ],
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 4),
            child: TextField(
              onChanged: (v) => setState(() => _query = v),
              decoration: InputDecoration(
                hintText: l.searchCompanies,
                prefixIcon: const Icon(Icons.search),
                filled: true,
                fillColor: AppColors.surface,
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
              ),
            ),
          ),
          SectionLabel(l.all),
          Expanded(
            child: _loading && _companies.isEmpty
                ? const Center(child: CircularProgressIndicator())
                : _error != null
                    ? ErrorState(message: _error!, onRetry: _load)
                    : visible.isEmpty
                        ? EmptyState(
                            icon: Icons.apartment_outlined,
                            title: _companies.isEmpty ? l.noCompanies : l.noMatches,
                            actionLabel: _companies.isEmpty && canCreate ? l.newCompany : null,
                            onAction: () => _open(null),
                          )
                        : RefreshIndicator(
                            onRefresh: _load,
                            child: ListView.builder(
                              itemCount: visible.length,
                              itemBuilder: (_, i) {
                                final c = visible[i];
                                return StaggeredFadeIn(
                                  index: i,
                                  child: RecordTile(
                                    leading: Avatar(text: Avatar.initialsOf(c.name), color: AppColors.companies,
                                        heroTag: 'company-${c.id}'),
                                    title: c.name,
                                    subtitle: [c.city, c.industry].where((s) => s != null && s.isNotEmpty).join(' · '),
                                    trailing: const Icon(Icons.chevron_right, color: AppColors.muted),
                                    onTap: () => _open(c),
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

/// Create or edit a company. Sections: company details, location, other information.
class CompanyFormPage extends StatefulWidget {
  final Company? existing;
  const CompanyFormPage({super.key, this.existing});

  @override
  State<CompanyFormPage> createState() => _CompanyFormPageState();
}

class _CompanyFormPageState extends State<CompanyFormPage> {
  final _form = GlobalKey<FormState>();
  final _c = <String, TextEditingController>{};
  late bool _publish = widget.existing?.publishToFeed ?? false;
  bool _saving = false;

  static const _companyFields = ['name', 'tradingName', 'phone', 'mobile', 'fax', 'website', 'email', 'taxId', 'paymentDueDays'];
  static const _locationFields = ['addressLine1', 'city', 'state', 'postalCode', 'country'];
  static const _otherFields = ['description'];

  static const _allFields = [..._companyFields, ..._locationFields, ..._otherFields];

  static String _label(AppLocalizations l, String k) => switch (k) {
        'name' => l.fieldCompanyName,
        'tradingName' => l.fieldTradingName,
        'phone' => l.fieldWorkPhone,
        'mobile' => l.fieldMobilePhone,
        'fax' => l.fieldFax,
        'addressLine1' => l.fieldAddress,
        'city' => l.fieldCity,
        'state' => l.fieldStateRegion,
        'postalCode' => l.fieldPostalCode,
        'country' => l.fieldCountry,
        'website' => l.fieldWebsite,
        'email' => l.fieldBusinessEmail,
        'description' => l.fieldDescription,
        'taxId' => l.fieldTaxNo,
        'paymentDueDays' => l.fieldPaymentDueDays,
        _ => k,
      };

  @override
  void initState() {
    super.initState();
    final e = widget.existing;
    final values = {
      'name': e?.name,
      'tradingName': e?.tradingName,
      'phone': e?.phone,
      'mobile': e?.mobile,
      'fax': e?.fax,
      'addressLine1': e?.addressLine1,
      'city': e?.city,
      'state': e?.state,
      'postalCode': e?.postalCode,
      'country': e?.country,
      'website': e?.website,
      'email': e?.email,
      'description': e?.description,
      'taxId': e?.taxId,
      'paymentDueDays': e?.paymentDueDays?.toString(),
    };
    for (final k in _allFields) {
      _c[k] = TextEditingController(text: values[k] ?? '');
    }
  }

  @override
  void dispose() {
    for (final c in _c.values) {
      c.dispose();
    }
    super.dispose();
  }

  String? _opt(String k) => _c[k]!.text.trim().isEmpty ? null : _c[k]!.text.trim();

  Future<void> _save() async {
    if (!_form.currentState!.validate()) return;
    setState(() => _saving = true);
    final body = <String, dynamic>{
      for (final k in _allFields) k: k == 'paymentDueDays' ? int.tryParse(_c[k]!.text.trim()) : _opt(k),
      'publishToFeed': _publish,
    };
    try {
      await CrmRepo.saveCompany(widget.existing?.id, body);
      if (mounted) Navigator.pop(context, true);
    } on ApiException catch (e) {
      if (mounted) ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(e.message)));
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  Future<void> _delete() async {
    final l = context.l10n;
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(l.deleteCompanyTitle),
        content: Text(l.companyWillBeRemoved(widget.existing!.name)),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx, false), child: Text(l.cancel)),
          FilledButton(style: FilledButton.styleFrom(backgroundColor: AppColors.danger),
              onPressed: () => Navigator.pop(ctx, true), child: Text(l.delete)),
        ],
      ),
    );
    if (ok != true) return;
    try {
      await CrmRepo.deleteCompany(widget.existing!.id);
      if (mounted) Navigator.pop(context, true);
    } on ApiException catch (e) {
      if (mounted) ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(e.message)));
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final editing = widget.existing != null;
    final session = AppSession.instance;
    return Scaffold(
      appBar: AppBar(
        leading: TextButton(
          onPressed: () => Navigator.pop(context),
          child: Text(l.cancel, style: const TextStyle(color: AppColors.companies)),
        ),
        leadingWidth: 96,
        title: Text(editing ? l.editCompany : l.newCompany),
        actions: [
          if (editing && session.can('crm:companies:delete'))
            IconButton(tooltip: l.delete, icon: const Icon(Icons.delete_outline), onPressed: _delete),
          TextButton(
            onPressed: _saving ? null : _save,
            child: _saving
                ? const SizedBox(width: 18, height: 18, child: CircularProgressIndicator(strokeWidth: 2))
                : Text(l.save, style: const TextStyle(color: AppColors.companies, fontWeight: FontWeight.w700)),
          ),
        ],
      ),
      body: Form(
        key: _form,
        child: ListView(
          padding: const EdgeInsets.only(bottom: 40),
          children: [
            Padding(
              padding: const EdgeInsets.all(20),
              child: Row(children: [
                Avatar(text: Avatar.initialsOf(_c['name']!.text.isEmpty ? '?' : _c['name']!.text), color: AppColors.companies,
                    radius: 34),
                const SizedBox(width: 16),
                Text(l.companyLogo, style: const TextStyle(color: AppColors.muted)),
              ]),
            ),
            SectionLabel(l.sectionCompany),
            for (final k in _companyFields) _field(l, k),
            SectionLabel(l.sectionLocation),
            for (final k in _locationFields) _field(l, k),
            SectionLabel(l.sectionOtherInfo),
            for (final k in _otherFields) _field(l, k),
            SwitchRow(label: l.publishToFeed, value: _publish, onChanged: (v) => setState(() => _publish = v)),
            if (editing) ...[
              SectionLabel(l.sectionAccessRights),
              ListTile(
                leading: const Icon(Icons.lock_outline, color: AppColors.access),
                title: Text(l.whoMayAccess),
                trailing: const Icon(Icons.chevron_right, color: AppColors.muted),
                onTap: () => Navigator.of(context).push(slideRoute(
                  AccessRightsPage(recordType: 'company', recordId: widget.existing!.id, title: widget.existing!.name),
                )),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _field(AppLocalizations l, String k) {
    final keyboard = switch (k) {
      'phone' || 'mobile' || 'fax' => TextInputType.phone,
      'email' => TextInputType.emailAddress,
      'website' => TextInputType.url,
      'paymentDueDays' => TextInputType.number,
      _ => null,
    };
    return FieldRow(
      controller: _c[k]!,
      label: _label(l, k),
      required: k == 'name',
      keyboard: keyboard,
      maxLines: k == 'description' ? 3 : 1,
    );
  }
}
