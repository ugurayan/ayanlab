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
import '../access/access_rights_page.dart';
import '../companies/companies_page.dart' show companyNameMap;

const _rowExtent = 72.0; // 12 + 12 padding + 48 content (fits the star button and two text lines)

class ContactsPage extends StatefulWidget {
  const ContactsPage({super.key});

  @override
  State<ContactsPage> createState() => _ContactsPageState();
}

class _ContactsPageState extends State<ContactsPage> {
  final _scroll = ScrollController();
  List<Contact> _contacts = [];
  Map<String, String> _companies = {};
  bool _loading = true;
  String? _error;
  String _query = '';
  bool _starredOnly = false;
  bool _searching = false;

  @override
  void initState() {
    super.initState();
    _load();
  }

  @override
  void dispose() {
    _scroll.dispose();
    super.dispose();
  }

  Future<void> _load() async {
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      final results = await Future.wait([CrmRepo.contacts(), companyNameMap()]);
      if (!mounted) return;
      setState(() {
        _contacts = (results[0] as List<Contact>)..sort((a, b) => a.fullName.toLowerCase().compareTo(b.fullName.toLowerCase()));
        _companies = results[1] as Map<String, String>;
      });
    } on ApiException catch (e) {
      if (mounted) setState(() => _error = e.message);
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  List<Contact> get _visible => _contacts.where((c) {
        if (_starredOnly && !c.starred) return false;
        if (_query.isEmpty) return true;
        final q = _query.toLowerCase();
        return c.fullName.toLowerCase().contains(q) ||
            (c.jobTitle ?? '').toLowerCase().contains(q) ||
            (c.email ?? '').toLowerCase().contains(q) ||
            (_companies[c.companyId] ?? '').toLowerCase().contains(q);
      }).toList();

  void _jumpTo(String letter) {
    final list = _visible;
    final idx = list.indexWhere((c) => c.fullName.toUpperCase().compareTo(letter) >= 0);
    if (idx < 0 || !_scroll.hasClients) return;
    _scroll.animateTo(
      (idx * _rowExtent).clamp(0, _scroll.position.maxScrollExtent),
      duration: const Duration(milliseconds: 350),
      curve: Curves.easeOutCubic,
    );
  }

  Future<void> _toggleStar(Contact c) async {
    try {
      await CrmRepo.setStarred(c.id, !c.starred);
      await _load();
    } on ApiException catch (e) {
      _snack(e.message);
    }
  }

  void _snack(String m) => ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(m)));

  Future<void> _add() async {
    final saved = await Navigator.of(context).push<bool>(formRoute(const ContactFormPage()));
    if (saved == true) _load();
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final visible = _visible;
    final canCreate = AppSession.instance.can('crm:contacts:create');
    return ModuleScaffold(
      moduleKey: 'contacts',
      title: l.navContacts,
      accent: AppColors.contacts,
      actions: [
        IconButton(
          tooltip: l.search,
          icon: const Icon(Icons.search),
          onPressed: () => setState(() {
            _searching = !_searching;
            if (!_searching) _query = '';
          }),
        ),
        IconButton(
          tooltip: l.starredOnly,
          icon: Icon(_starredOnly ? Icons.filter_alt : Icons.filter_alt_outlined),
          onPressed: () => setState(() => _starredOnly = !_starredOnly),
        ),
        if (canCreate) IconButton(tooltip: l.newContact, icon: const Icon(Icons.add), onPressed: _add),
      ],
      body: Column(
        children: [
          AnimatedSize(
            duration: const Duration(milliseconds: 220),
            child: _searching
                ? Padding(
                    padding: const EdgeInsets.fromLTRB(16, 8, 16, 4),
                    child: TextField(
                      autofocus: true,
                      onChanged: (v) => setState(() => _query = v),
                      decoration: InputDecoration(
                        hintText: l.searchContactsHint,
                        prefixIcon: const Icon(Icons.search),
                        filled: true,
                        fillColor: AppColors.surface,
                        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
                      ),
                    ),
                  )
                : const SizedBox.shrink(),
          ),
          SectionLabel(l.all),
          Expanded(
            child: _loading && _contacts.isEmpty
                ? const Center(child: CircularProgressIndicator())
                : _error != null
                    ? ErrorState(message: _error!, onRetry: _load)
                    : visible.isEmpty
                        ? EmptyState(
                            icon: Icons.person_outline,
                            title: _contacts.isEmpty ? l.noContacts : l.noMatches,
                            message: _contacts.isEmpty ? l.addFirstContact : null,
                            actionLabel: _contacts.isEmpty && canCreate ? l.addContact : null,
                            onAction: _add,
                          )
                        : Stack(
                            children: [
                              RefreshIndicator(
                                onRefresh: _load,
                                child: ListView.builder(
                                  controller: _scroll,
                                  itemExtent: _rowExtent,
                                  padding: const EdgeInsets.only(right: 22),
                                  itemCount: visible.length,
                                  itemBuilder: (_, i) {
                                    final c = visible[i];
                                    return _ContactRow(
                                      contact: c,
                                      companyName: _companies[c.companyId],
                                      onStar: () => _toggleStar(c),
                                      onOpen: () async {
                                        final changed = await Navigator.of(context)
                                            .push<bool>(slideRoute(ContactDetailPage(contact: c)));
                                        if (changed == true) _load();
                                      },
                                    );
                                  },
                                ),
                              ),
                              Positioned(
                                right: 0,
                                top: 0,
                                bottom: 0,
                                child: Center(
                                  child: AlphaIndex(onLetter: _jumpTo, color: AppColors.brand),
                                ),
                              ),
                            ],
                          ),
          ),
        ],
      ),
    );
  }
}

class _ContactRow extends StatelessWidget {
  final Contact contact;
  final String? companyName;
  final VoidCallback onStar;
  final VoidCallback onOpen;
  const _ContactRow({required this.contact, required this.companyName, required this.onStar, required this.onOpen});

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    return RecordTile(
      leading: Avatar(
        text: Avatar.initialsOf(contact.fullName),
        color: AppColors.contacts,
        heroTag: 'contact-${contact.id}',
      ),
      title: contact.fullName.isEmpty ? l.noName : contact.fullName,
      subtitle: [contact.jobTitle, companyName].where((s) => s != null && s.isNotEmpty).join(' · '),
      onTap: onOpen,
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          IconButton(
            tooltip: contact.starred ? l.unstar : l.star,
            icon: Icon(contact.starred ? Icons.star : Icons.star_border,
                color: contact.starred ? AppColors.quotes : AppColors.muted),
            onPressed: onStar,
          ),
          Icon(Icons.chevron_right, color: AppColors.muted),
        ],
      ),
    );
  }
}

/// Read-only profile of one contact with edit and delete actions.
class ContactDetailPage extends StatefulWidget {
  final Contact contact;
  const ContactDetailPage({super.key, required this.contact});

  @override
  State<ContactDetailPage> createState() => _ContactDetailPageState();
}

class _ContactDetailPageState extends State<ContactDetailPage> {
  late Contact _c = widget.contact;
  String? _companyName;
  bool _changed = false;

  @override
  void initState() {
    super.initState();
    _refreshCompany();
  }

  Future<void> _refreshCompany() async {
    if (_c.companyId == null) return;
    final map = await companyNameMap();
    if (mounted) setState(() => _companyName = map[_c.companyId]);
  }

  Future<void> _edit() async {
    final saved = await Navigator.of(context).push<Contact>(formRoute(ContactFormPage(existing: _c)));
    if (saved != null) {
      setState(() => _c = saved);
      _changed = true;
      _refreshCompany();
    }
  }

  Future<void> _delete() async {
    final l = context.l10n;
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(l.deleteContactTitle),
        content: Text(l.contactWillBeRemoved(_c.fullName)),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx, false), child: Text(l.cancel)),
          FilledButton(
            style: FilledButton.styleFrom(backgroundColor: AppColors.danger),
            onPressed: () => Navigator.pop(ctx, true),
            child: Text(l.delete),
          ),
        ],
      ),
    );
    if (ok != true) return;
    try {
      await CrmRepo.deleteContact(_c.id);
      if (mounted) Navigator.pop(context, true);
    } on ApiException catch (e) {
      if (mounted) ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(e.message)));
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final session = AppSession.instance;
    final canEdit = session.can('crm:contacts:update');
    final canDelete = session.can('crm:contacts:delete');
    return PopScope(
      canPop: true,
      onPopInvokedWithResult: (didPop, _) {},
      child: Scaffold(
        appBar: AppBar(
          leading: BackButton(color: AppColors.brand, onPressed: () => Navigator.pop(context, _changed)),
          title: Text(l.contactTitle),
          actions: [
            if (canEdit)
              IconButton(
                tooltip: _c.starred ? l.unstar : l.star,
                icon: Icon(_c.starred ? Icons.star : Icons.star_border, color: AppColors.quotes),
                onPressed: () async {
                  await CrmRepo.setStarred(_c.id, !_c.starred);
                  setState(() => _c = Contact.fromJson({..._asJson(_c), 'starred': !_c.starred}));
                  _changed = true;
                },
              ),
            if (canEdit) IconButton(tooltip: l.edit, icon: const Icon(Icons.edit_outlined), onPressed: _edit),
            if (canDelete) IconButton(tooltip: l.delete, icon: const Icon(Icons.delete_outline), onPressed: _delete),
          ],
        ),
        body: ListView(
          children: [
            Container(
              color: AppColors.surface,
              padding: const EdgeInsets.symmetric(vertical: 26),
              child: Column(
                children: [
                  Avatar(
                    text: Avatar.initialsOf(_c.fullName),
                    color: AppColors.contacts,
                    radius: 42,
                    heroTag: 'contact-${_c.id}',
                  ),
                  const SizedBox(height: 12),
                  Text(_c.fullName, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w800)),
                  if (_c.jobTitle != null) Text(_c.jobTitle!, style: TextStyle(color: AppColors.muted)),
                  if (_companyName != null)
                    Padding(
                      padding: const EdgeInsets.only(top: 4),
                      child: Text(_companyName!, style: TextStyle(color: AppColors.brand, fontWeight: FontWeight.w600)),
                    ),
                ],
              ),
            ),
            SectionLabel(l.sectionContact),
            _DetailRow(icon: Icons.mail_outline, label: l.fieldEmail, value: _c.email),
            _DetailRow(icon: Icons.smartphone_outlined, label: l.fieldMobilePhone, value: _c.mobile),
            _DetailRow(icon: Icons.chat_bubble_outline, label: l.fieldWhatsapp, value: _c.whatsapp),
            _DetailRow(icon: Icons.call_outlined, label: l.fieldWorkPhone, value: _c.workPhone),
            _DetailRow(icon: Icons.print_outlined, label: l.fieldWorkFax, value: _c.fax),
            _DetailRow(icon: Icons.language, label: l.fieldWebsite, value: _c.website),
            SectionLabel(l.sectionAddress),
            _DetailRow(icon: Icons.place_outlined, label: l.fieldBusinessAddress, value: _address(_c)),
            SectionLabel(l.sectionOtherInfo),
            _DetailRow(icon: Icons.payments_outlined, label: l.fieldPaymentDueDays,
                value: _c.paymentDueDays?.toString()),
            _DetailRow(icon: Icons.notes_outlined, label: l.fieldDescription, value: _c.description),
            SectionLabel(l.sectionAccessRights),
            ListTile(
              leading: Icon(Icons.lock_outline, color: AppColors.access),
              title: Text(l.whoMayAccess),
              trailing: Icon(Icons.chevron_right, color: AppColors.muted),
              onTap: () => Navigator.of(context).push(slideRoute(
                AccessRightsPage(recordType: 'contact', recordId: _c.id, title: _c.fullName),
              )),
            ),
            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }

  static String? _address(Contact c) {
    final parts = [c.addressLine1, c.city, c.state, c.postalCode, c.country].where((s) => s != null && s.isNotEmpty);
    return parts.isEmpty ? null : parts.join(', ');
  }

  static Map<String, dynamic> _asJson(Contact c) => {
        'id': c.id,
        'firstName': c.firstName,
        'lastName': c.lastName,
        'jobTitle': c.jobTitle,
        'email': c.email,
        'mobile': c.mobile,
        'whatsapp': c.whatsapp,
        'workPhone': c.workPhone,
        'fax': c.fax,
        'website': c.website,
        'addressLine1': c.addressLine1,
        'city': c.city,
        'state': c.state,
        'postalCode': c.postalCode,
        'country': c.country,
        'description': c.description,
        'companyId': c.companyId,
        'starred': c.starred,
        'paymentDueDays': c.paymentDueDays,
      };
}

class _DetailRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final String? value;
  const _DetailRow({required this.icon, required this.label, this.value});

  @override
  Widget build(BuildContext context) {
    if (value == null || value!.isEmpty) return const SizedBox.shrink();
    return ListTile(
      leading: Icon(icon, color: AppColors.muted),
      title: Text(value!),
      subtitle: Text(label),
    );
  }
}

/// Create or edit a contact, with sections for name, contact details and address.
class ContactFormPage extends StatefulWidget {
  final Contact? existing;
  const ContactFormPage({super.key, this.existing});

  @override
  State<ContactFormPage> createState() => _ContactFormPageState();
}

class _ContactFormPageState extends State<ContactFormPage> {
  final _form = GlobalKey<FormState>();
  late final _first = TextEditingController(text: widget.existing?.firstName);
  late final _last = TextEditingController(text: widget.existing?.lastName);
  late final _title = TextEditingController(text: widget.existing?.jobTitle);
  late final _email = TextEditingController(text: widget.existing?.email);
  late final _mobile = TextEditingController(text: widget.existing?.mobile);
  late final _whatsapp = TextEditingController(text: widget.existing?.whatsapp);
  late final _workPhone = TextEditingController(text: widget.existing?.workPhone);
  late final _fax = TextEditingController(text: widget.existing?.fax);
  late final _website = TextEditingController(text: widget.existing?.website);
  late final _address = TextEditingController(text: widget.existing?.addressLine1);
  late final _city = TextEditingController(text: widget.existing?.city);
  late final _state = TextEditingController(text: widget.existing?.state);
  late final _postal = TextEditingController(text: widget.existing?.postalCode);
  late final _country = TextEditingController(text: widget.existing?.country);
  late final _description = TextEditingController(text: widget.existing?.description);
  late final _dueDays = TextEditingController(text: widget.existing?.paymentDueDays?.toString());
  late bool _starred = widget.existing?.starred ?? false;
  late String? _companyId = widget.existing?.companyId;
  String? _companyName;
  bool _saving = false;

  @override
  void initState() {
    super.initState();
    if (_companyId != null) {
      companyNameMap().then((m) {
        if (mounted) setState(() => _companyName = m[_companyId]);
      });
    }
  }

  @override
  void dispose() {
    for (final c in [_first, _last, _title, _email, _mobile, _whatsapp, _workPhone, _fax, _website, _address,
        _city, _state, _postal, _country, _description, _dueDays]) {
      c.dispose();
    }
    super.dispose();
  }

  String? _nullIfEmpty(TextEditingController c) => c.text.trim().isEmpty ? null : c.text.trim();

  Future<void> _save() async {
    if (!_form.currentState!.validate()) return;
    setState(() => _saving = true);
    final body = <String, dynamic>{
      'firstName': _first.text.trim(),
      'lastName': _last.text.trim(),
      'jobTitle': _nullIfEmpty(_title),
      'email': _nullIfEmpty(_email),
      'mobile': _nullIfEmpty(_mobile),
      'whatsapp': _nullIfEmpty(_whatsapp),
      'workPhone': _nullIfEmpty(_workPhone),
      'fax': _nullIfEmpty(_fax),
      'website': _nullIfEmpty(_website),
      'addressLine1': _nullIfEmpty(_address),
      'city': _nullIfEmpty(_city),
      'state': _nullIfEmpty(_state),
      'postalCode': _nullIfEmpty(_postal),
      'country': _nullIfEmpty(_country),
      'description': _nullIfEmpty(_description),
      'paymentDueDays': int.tryParse(_dueDays.text.trim()),
      'companyId': _companyId,
      'starred': _starred,
    };
    try {
      final saved = await CrmRepo.saveContact(widget.existing?.id, body);
      if (!mounted) return;
      if (widget.existing != null) {
        Navigator.pop(context, saved);
      } else {
        Navigator.pop(context, true);
      }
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
          child: Text(l.cancel, style: TextStyle(color: AppColors.brand)),
        ),
        leadingWidth: 96,
        title: Text(editing ? l.editContact : l.newContact),
        actions: [
          TextButton(
            onPressed: _saving ? null : _save,
            child: _saving
                ? const SizedBox(width: 18, height: 18, child: CircularProgressIndicator(strokeWidth: 2))
                : Text(l.save, style: TextStyle(color: AppColors.brand, fontWeight: FontWeight.w700)),
          ),
        ],
      ),
      body: Form(
        key: _form,
        child: ListView(
          padding: const EdgeInsets.only(bottom: 40),
          children: [
            SectionLabel(l.sectionName),
            FieldRow(controller: _first, label: l.fieldFirstName, required: true),
            FieldRow(controller: _last, label: l.fieldLastName, required: true),
            FieldRow(controller: _title, label: l.fieldJobTitle),
            FormRow(
              label: l.fieldCompany,
              value: _companyName,
              showChevron: true,
              onTap: () async {
                final companies = await CrmRepo.companies();
                if (!context.mounted) return;
                final picked = await pickFromList<Company>(
                  context,
                  title: l.fieldCompany,
                  items: companies,
                  labelOf: (c) => c.name,
                  idOf: (c) => c.id,
                  selectedId: _companyId,
                  allowClear: true,
                );
                if (picked != null) {
                  setState(() {
                    _companyId = picked.id;
                    _companyName = picked.name;
                  });
                }
              },
            ),
            SectionLabel(l.sectionContactDetails),
            FieldRow(controller: _email, label: l.fieldEmail, keyboard: TextInputType.emailAddress),
            FieldRow(controller: _mobile, label: l.fieldMobilePhone, keyboard: TextInputType.phone),
            FieldRow(controller: _whatsapp, label: l.fieldWhatsapp, keyboard: TextInputType.phone),
            FieldRow(controller: _workPhone, label: l.fieldWorkPhone, keyboard: TextInputType.phone),
            FieldRow(controller: _fax, label: l.fieldWorkFax, keyboard: TextInputType.phone),
            FieldRow(controller: _website, label: l.fieldWebsite, keyboard: TextInputType.url),
            SectionLabel(l.sectionBusinessAddress),
            FieldRow(controller: _address, label: l.fieldAddressLine),
            FieldRow(controller: _city, label: l.fieldCity),
            FieldRow(controller: _state, label: l.fieldStateRegion),
            FieldRow(controller: _postal, label: l.fieldPostalCode),
            FieldRow(controller: _country, label: l.fieldCountry),
            SectionLabel(l.sectionOtherInfo),
            FieldRow(controller: _dueDays, label: l.fieldPaymentDueDays, keyboard: TextInputType.number),
            FieldRow(controller: _description, label: l.fieldDescription, maxLines: 3),
            SwitchRow(label: l.starred, value: _starred, onChanged: (v) => setState(() => _starred = v)),
            if (editing) ...[
              SectionLabel(l.sectionAccessRights),
              ListTile(
                leading: Icon(Icons.lock_outline, color: AppColors.access),
                title: Text(l.whoMayAccess),
                trailing: Icon(Icons.chevron_right, color: AppColors.muted),
                onTap: () => Navigator.of(context).push(slideRoute(
                  AccessRightsPage(recordType: 'contact', recordId: widget.existing!.id, title: widget.existing!.fullName),
                )),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
