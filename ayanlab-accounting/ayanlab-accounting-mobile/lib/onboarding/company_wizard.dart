import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../auth/auth_validation.dart';
import '../auth/platform_auth.dart';
import '../core/i18n/l10n_context.dart';
import '../core/l10n/app_localizations.dart';
import 'legal_links.dart';
import 'onboarding_models.dart';

/// The sign-up wizard, in the same order as the web one:
///   1. Organisation: join an approved organisation (an admin approves), or create a new one.
///   2. Company: legal details with US identifiers and address (create path, or an unfinished organisation).
///   3. Agreements: the five acceptances, then the home page opens.
///
/// With [signup] false it is the company page of the home screen: it only edits the organisation the user administers.
class CompanyWizard extends StatefulWidget {
  const CompanyWizard({
    super.key,
    required this.auth,
    required this.session,
    required this.onSaved,
    this.signup = false,
  });

  final PlatformAuth auth;
  final AuthSession session;
  final VoidCallback onSaved;
  final bool signup;

  @override
  State<CompanyWizard> createState() => _CompanyWizardState();
}

enum _Step { org, company, agreements }

class _CompanyWizardState extends State<CompanyWizard> {
  final _formKey = GlobalKey<FormState>();
  final _orgQuery = TextEditingController();
  final _legalName = TextEditingController();
  final _dba = TextEditingController();
  final _ein = TextEditingController();
  final _address1 = TextEditingController();
  final _address2 = TextEditingController();
  final _city = TextEditingController();
  final _zip = TextEditingController();
  final _phone = TextEditingController();
  final _email = TextEditingController();
  final _website = TextEditingController();
  final _industry = TextEditingController();
  final _ownerName = TextEditingController();
  final _ownerTitle = TextEditingController();
  final _ownerPercent = TextEditingController();

  String? _entityType;
  String? _stateFormed;
  String? _stateCode;

  _Step _step = _Step.company;
  /// 'create' or 'join' once the user picked a path in this session; null when resuming.
  String? _path;
  /// The organisation the user administers, if any. Only its admin can save the profile.
  String? _adminOrgId;
  bool _adminApproved = false;
  bool _adminProfileComplete = false;
  String? _joinedName;
  List<FoundOrg>? _results;

  bool _loading = true;
  bool _busy = false;
  String? _error;
  bool _terms = false, _privacy = false, _esign = false, _comm = false, _accuracy = false;

  @override
  void initState() {
    super.initState();
    _load();
  }

  @override
  void dispose() {
    for (final c in [
      _orgQuery, _legalName, _dba, _ein, _address1, _address2, _city, _zip, _phone, _email, _website, _industry,
      _ownerName, _ownerTitle, _ownerPercent,
    ]) {
      c.dispose();
    }
    super.dispose();
  }

  /// Where the wizard starts depends on the server state, so reopening the app resumes the same step.
  Future<void> _load() async {
    final l = context.l10n;
    try {
      final statuses = await widget.auth.orgStatuses(widget.session);
      OrgStatus? admin;
      for (final s in statuses) {
        if (s.isAdmin) admin = s;
      }
      _adminOrgId = admin?.orgId;
      _adminApproved = admin?.verificationStatus == 'APPROVED';
      _adminProfileComplete = admin?.profileComplete ?? false;
      if (widget.signup) {
        if (statuses.isEmpty) {
          _step = _Step.org;
        } else if (admin != null && !admin.profileComplete) {
          _step = _Step.company;
        } else {
          _step = _Step.agreements;
        }
      } else {
        _step = _Step.company;
      }
      if (admin != null && (_step == _Step.company || !widget.signup)) {
        await _fillProfile(admin.orgId);
      }
    } catch (e) {
      _error = _errorText(e, l);
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  Future<void> _fillProfile(String orgId) async {
    final p = await widget.auth.companyProfile(widget.session, orgId);
    String s(String k) => (p[k] as String?) ?? '';
    _legalName.text = s('legalName');
    _dba.text = s('dbaName');
    _entityType = p['entityType'] as String?;
    _ein.text = s('ein');
    _stateFormed = p['stateOfFormation'] as String?;
    _address1.text = s('addressLine1');
    _address2.text = s('addressLine2');
    _city.text = s('city');
    _stateCode = p['stateCode'] as String?;
    _zip.text = s('postalCode');
    _phone.text = s('businessPhone').isEmpty ? '' : formatUsPhone(s('businessPhone'));
    _email.text = s('businessEmail');
    _website.text = s('websiteUrl');
    _industry.text = s('industry');
    _ownerName.text = s('ownerName');
    _ownerTitle.text = s('ownerTitle');
    _ownerPercent.text = p['ownerOwnershipPercent']?.toString() ?? '';
  }

  String _errorText(Object e, AppLocalizations l) => e is AuthException ? e.message : l.commonUnexpectedError;

  String? _required(String? v, {int min = 1, int max = 120}) {
    final l = context.l10n;
    final t = (v ?? '').trim();
    if (t.isEmpty) return l.gsErrRequired;
    if (t.length < min || t.length > max) return l.gsErrLength(min, max);
    return null;
  }

  void _next() {
    if (_formKey.currentState!.validate()) setState(() => _step = _Step.agreements);
  }

  Future<void> _runSearch() async {
    final l = context.l10n;
    final q = _orgQuery.text.trim();
    if (q.isEmpty) return;
    setState(() { _busy = true; _error = null; });
    try {
      final found = await widget.auth.searchOrganizations(widget.session, q);
      if (mounted) setState(() => _results = found);
    } catch (e) {
      if (mounted) setState(() => _error = _errorText(e, l));
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _requestJoin(FoundOrg org) async {
    final l = context.l10n;
    setState(() { _busy = true; _error = null; });
    try {
      await widget.auth.requestJoin(widget.session, org.id);
      if (mounted) {
        setState(() {
          _joinedName = org.name;
          _path = 'join';
          _step = _Step.agreements;
        });
      }
    } catch (e) {
      if (mounted) setState(() => _error = _errorText(e, l));
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Map<String, dynamic> _profileBody({required bool terms, required bool privacy, required bool esign, required bool comm, required bool accuracy}) => {
        'legalName': _legalName.text.trim(),
        'dbaName': _dba.text.trim().isEmpty ? null : _dba.text.trim(),
        'entityType': _entityType,
        'ein': _ein.text.trim(),
        'stateOfFormation': _stateFormed,
        'addressLine1': _address1.text.trim(),
        'addressLine2': _address2.text.trim().isEmpty ? null : _address2.text.trim(),
        'city': _city.text.trim(),
        'stateCode': _stateCode,
        'postalCode': _zip.text.trim(),
        'businessPhone': '+1${phoneDigits(_phone.text)}',
        'businessEmail': _email.text.trim().isEmpty ? null : _email.text.trim(),
        'websiteUrl': _website.text.trim().isEmpty ? null : _website.text.trim(),
        'industry': _industry.text.trim().isEmpty ? null : _industry.text.trim(),
        'ownerName': _ownerName.text.trim(),
        'ownerTitle': _ownerTitle.text.trim(),
        'ownerOwnershipPercent': int.tryParse(_ownerPercent.text.trim()),
        'termsAccepted': terms,
        'privacyAccepted': privacy,
        'eSignAccepted': esign,
        'communicationsAccepted': comm,
        'accuracyCertified': accuracy,
      };

  /// Saves the company profile (creating the organisation first on the create path), then records the agreements.
  /// The company page of the home screen only saves the profile; the agreements were accepted during sign-up.
  Future<void> _finish() async {
    final l = context.l10n;
    if (!widget.signup && !(_formKey.currentState?.validate() ?? false)) return;
    setState(() { _busy = true; _error = null; });
    try {
      final edit = !widget.signup;
      final needsProfile = edit || _path == 'create' || (_adminOrgId != null && !_adminProfileComplete);
      if (needsProfile) {
        final orgId = _adminOrgId ?? await widget.auth.createOrganization(widget.session, _legalName.text.trim());
        await widget.auth.saveCompanyProfile(
          widget.session,
          orgId,
          _profileBody(
            terms: edit || _terms, privacy: edit || _privacy, esign: edit || _esign, comm: edit || _comm, accuracy: edit || _accuracy,
          ),
        );
      }
      if (!edit) {
        await widget.auth.acceptAgreements(widget.session, {
          'termsAccepted': _terms,
          'privacyAccepted': _privacy,
          'eSignAccepted': _esign,
          'communicationsAccepted': _comm,
          'accuracyCertified': _accuracy,
        });
      }
      if (mounted) widget.onSaved();
    } catch (e) {
      if (mounted) setState(() => _error = _errorText(e, l));
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    if (_loading) return const Center(child: CircularProgressIndicator());
    if (!widget.signup) {
      if (_adminOrgId == null) {
        return Padding(padding: const EdgeInsets.all(20), child: Text(l.gsCompanyJoinedNote));
      }
      return _details(context);
    }
    return Column(
      children: [
        _StepBar(step: _step.index + 1, labels: [l.gsStepOrg, l.gsStepCompany, l.gsStepAgreements]),
        Expanded(
          child: switch (_step) {
            _Step.org => _orgStep(context),
            _Step.company => _details(context),
            _Step.agreements => _agreements(context),
          },
        ),
      ],
    );
  }

  Widget _orgStep(BuildContext context) {
    final l = context.l10n;
    final results = _results;
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        Text(l.gsOrgTitle, style: Theme.of(context).textTheme.titleLarge),
        const SizedBox(height: 4),
        Text(l.gsOrgSub, style: Theme.of(context).textTheme.bodySmall),
        const SizedBox(height: 16),
        Text(l.gsOrgJoinTitle, style: Theme.of(context).textTheme.titleSmall),
        const SizedBox(height: 8),
        Row(children: [
          Expanded(
            child: TextField(
              controller: _orgQuery,
              decoration: _dec(l.gsOrgSearchHint),
              onSubmitted: (_) => _runSearch(),
            ),
          ),
          const SizedBox(width: 8),
          FilledButton(onPressed: _busy ? null : _runSearch, child: Text(l.gsOrgSearch)),
        ]),
        const SizedBox(height: 8),
        if (results != null && results.isEmpty) Text(l.gsOrgNone),
        for (final o in results ?? const <FoundOrg>[])
          ListTile(
            contentPadding: EdgeInsets.zero,
            title: Text(o.name),
            subtitle: Text(o.code),
            trailing: OutlinedButton(
              onPressed: _busy ? null : () => _requestJoin(o),
              child: Text(l.gsOrgRequest),
            ),
          ),
        const Divider(height: 32),
        Text(l.gsOrgCreateTitle, style: Theme.of(context).textTheme.titleSmall),
        const SizedBox(height: 4),
        Text(l.gsOrgCreateSub, style: Theme.of(context).textTheme.bodySmall),
        const SizedBox(height: 8),
        FilledButton(
          onPressed: _busy ? null : () => setState(() { _path = 'create'; _step = _Step.company; }),
          child: Text(l.gsOrgCreateButton),
        ),
        if (_error != null) Padding(
          padding: const EdgeInsets.only(top: 12),
          child: Text(_error!, style: TextStyle(color: Theme.of(context).colorScheme.error)),
        ),
      ],
    );
  }

  Widget _details(BuildContext context) {
    final l = context.l10n;
    final bottom = MediaQuery.of(context).viewInsets.bottom;
    return Form(
      key: _formKey,
      child: ListView(
        padding: EdgeInsets.fromLTRB(20, 12, 20, 20 + bottom),
        children: [
          Text(l.gsCompanyTitle, style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: 4),
          Text(widget.signup ? l.gsCompanySub : l.gsCompanyEditSub, style: Theme.of(context).textTheme.bodySmall),
          const SizedBox(height: 12),
          _field(_legalName, l.gsFLegalName, validator: (v) => _required(v, min: 2)),
          _field(_dba, l.gsFDba),
          DropdownButtonFormField<String>(
            initialValue: _entityType,
            decoration: _dec(l.gsFEntityType),
            items: [for (final k in entityTypeKeys) DropdownMenuItem(value: k, child: Text(_entityLabel(l, k)))],
            onChanged: (v) => setState(() => _entityType = v),
            validator: (v) => v == null ? l.gsErrRequired : null,
          ),
          const SizedBox(height: 12),
          _field(
            _ein, l.gsFEin,
            hint: _adminApproved ? l.gsEinLocked : '12-3456789',
            enabled: !_adminApproved,
            keyboard: TextInputType.number,
            formatters: [FilteringTextInputFormatter.allow(RegExp(r'[0-9-]')), LengthLimitingTextInputFormatter(10)],
            validator: (v) => RegExp(r'^\d{2}-\d{7}$').hasMatch((v ?? '').trim()) ? null : l.gsErrEin,
          ),
          DropdownButtonFormField<String>(
            initialValue: _stateFormed,
            decoration: _dec(l.gsFStateFormed),
            items: [for (final s in usStateCodes) DropdownMenuItem(value: s, child: Text(s))],
            onChanged: (v) => setState(() => _stateFormed = v),
            validator: (v) => v == null ? l.gsErrRequired : null,
          ),
          const SizedBox(height: 16),
          Text(l.gsSectionAddress, style: Theme.of(context).textTheme.titleSmall),
          _field(_address1, l.gsFAddress1, validator: (v) => _required(v, min: 3)),
          _field(_address2, l.gsFAddress2),
          _field(_city, l.gsFCity, validator: (v) => _required(v, min: 2, max: 80)),
          Row(children: [
            Expanded(
              child: DropdownButtonFormField<String>(
                initialValue: _stateCode,
                decoration: _dec(l.gsFState),
                items: [for (final s in usStateCodes) DropdownMenuItem(value: s, child: Text(s))],
                onChanged: (v) => setState(() => _stateCode = v),
                validator: (v) => v == null ? l.gsErrRequired : null,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _field(_zip, l.gsFZip,
                  keyboard: TextInputType.number,
                  formatters: [FilteringTextInputFormatter.allow(RegExp(r'[0-9-]')), LengthLimitingTextInputFormatter(10)],
                  validator: (v) => RegExp(r'^\d{5}(-\d{4})?$').hasMatch((v ?? '').trim()) ? null : l.gsErrZip),
            ),
          ]),
          const SizedBox(height: 16),
          Text(l.gsSectionContact, style: Theme.of(context).textTheme.titleSmall),
          _field(_phone, l.gsFPhone, keyboard: TextInputType.phone, formatters: [UsPhoneFormatter()],
              validator: (v) => isValidUsPhone(v ?? '') ? null : l.gsErrPhone),
          _field(_email, l.gsFBusinessEmail, keyboard: TextInputType.emailAddress,
              validator: (v) => (v ?? '').trim().isEmpty || isValidEmail(v!) ? null : l.gsErrEmail),
          _field(_website, l.gsFWebsite, keyboard: TextInputType.url,
              validator: (v) => (v ?? '').trim().isEmpty || RegExp(r'^https?://').hasMatch(v!.trim()) ? null : l.gsErrUrl),
          _field(_industry, l.gsFIndustry),
          const SizedBox(height: 16),
          Text(l.gsSectionOwner, style: Theme.of(context).textTheme.titleSmall),
          _field(_ownerName, l.gsFOwnerName, validator: (v) => _required(v, min: 2)),
          _field(_ownerTitle, l.gsFOwnerTitle, validator: (v) => _required(v, min: 2, max: 80)),
          _field(_ownerPercent, l.gsFOwnerPercent, keyboard: TextInputType.number,
              formatters: [FilteringTextInputFormatter.digitsOnly, LengthLimitingTextInputFormatter(3)],
              validator: (v) {
                final n = int.tryParse((v ?? '').trim());
                return n != null && n >= 1 && n <= 100 ? null : l.gsErrPercent;
              }),
          if (_error != null) Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: Text(_error!, style: TextStyle(color: Theme.of(context).colorScheme.error)),
          ),
          Row(children: [
            if (widget.signup && _adminOrgId == null)
              OutlinedButton(onPressed: _busy ? null : () => setState(() => _step = _Step.org), child: Text(l.gsBack)),
            if (widget.signup && _adminOrgId == null) const SizedBox(width: 12),
            Expanded(
              child: FilledButton(
                onPressed: _busy ? null : (widget.signup ? _next : _finish),
                child: Text(widget.signup ? l.gsContinue : l.gsSaveChanges),
              ),
            ),
          ]),
        ],
      ),
    );
  }

  Widget _agreements(BuildContext context) {
    final l = context.l10n;
    final all = _terms && _privacy && _esign && _comm && _accuracy;
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        Text(l.gsAgreementsTitle, style: Theme.of(context).textTheme.titleLarge),
        const SizedBox(height: 4),
        Text(l.gsAgreementsSub, style: Theme.of(context).textTheme.bodySmall),
        if (_joinedName != null) ...[
          const SizedBox(height: 8),
          Text(l.gsJoinedPending(_joinedName!), style: Theme.of(context).textTheme.bodySmall),
        ],
        const SizedBox(height: 12),
        _agree(_terms, (v) => setState(() => _terms = v), l.gsAgreeTermsLink, l.gsAgreeTermsText, LegalLinks.terms),
        _agree(_privacy, (v) => setState(() => _privacy = v), l.gsAgreePrivacyLink, l.gsAgreePrivacyText, LegalLinks.privacy),
        _agree(_esign, (v) => setState(() => _esign = v), l.gsAgreeEsignLink, l.gsAgreeEsignText, LegalLinks.esign),
        _agree(_comm, (v) => setState(() => _comm = v), l.gsAgreeCommLink, l.gsAgreeCommText, LegalLinks.communications),
        _agree(_accuracy, (v) => setState(() => _accuracy = v), null, l.gsAgreeAccuracyText, null),
        if (_error != null) Padding(
          padding: const EdgeInsets.only(top: 8),
          child: Text(_error!, style: TextStyle(color: Theme.of(context).colorScheme.error)),
        ),
        const SizedBox(height: 12),
        Row(children: [
          if (_path == 'create' && _adminOrgId == null)
            OutlinedButton(onPressed: _busy ? null : () => setState(() => _step = _Step.company), child: Text(l.gsBack)),
          const Spacer(),
          FilledButton(onPressed: all && !_busy ? _finish : null, child: Text(l.gsSaveContinue)),
        ]),
      ],
    );
  }

  Widget _agree(bool value, ValueChanged<bool> onChanged, String? linkLabel, String text, String? url) {
    return CheckboxListTile(
      value: value,
      onChanged: (v) => onChanged(v ?? false),
      controlAffinity: ListTileControlAffinity.leading,
      contentPadding: EdgeInsets.zero,
      title: Text.rich(TextSpan(children: [
        if (linkLabel != null) TextSpan(text: '$linkLabel ', style: const TextStyle(decoration: TextDecoration.underline)),
        TextSpan(text: text),
      ])),
      subtitle: url == null ? null : SelectableText(url, style: Theme.of(context).textTheme.bodySmall),
    );
  }

  String _entityLabel(dynamic l, String k) => switch (k) {
        'LLC' => l.gsEntityLLC,
        'C_CORPORATION' => l.gsEntityCCorporation,
        'S_CORPORATION' => l.gsEntitySCorporation,
        'PARTNERSHIP' => l.gsEntityPartnership,
        'SOLE_PROPRIETORSHIP' => l.gsEntitySoleProprietorship,
        _ => l.gsEntityNonprofit,
      };

  InputDecoration _dec(String label, {String? hint}) =>
      InputDecoration(labelText: label, hintText: hint, border: const OutlineInputBorder());

  Widget _field(
    TextEditingController c,
    String label, {
    String? hint,
    bool enabled = true,
    TextInputType? keyboard,
    List<TextInputFormatter>? formatters,
    String? Function(String?)? validator,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: TextFormField(
        controller: c,
        enabled: enabled,
        keyboardType: keyboard,
        inputFormatters: formatters,
        validator: validator,
        decoration: _dec(label, hint: hint),
      ),
    );
  }
}

class _StepBar extends StatelessWidget {
  const _StepBar({required this.step, required this.labels});
  final int step;
  final List<String> labels;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Row(
      children: [
        for (var i = 0; i < labels.length; i++)
          Expanded(
            child: Container(
              padding: const EdgeInsets.symmetric(vertical: 10),
              decoration: BoxDecoration(
                border: Border(bottom: BorderSide(color: i + 1 == step ? theme.colorScheme.primary : theme.dividerColor, width: 2)),
              ),
              alignment: Alignment.center,
              child: Text(labels[i], style: TextStyle(
                fontWeight: i + 1 == step ? FontWeight.w600 : FontWeight.normal,
                color: i + 1 == step ? theme.colorScheme.primary : null,
              )),
            ),
          ),
      ],
    );
  }
}
