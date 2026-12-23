import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../auth/auth_validation.dart';
import '../auth/platform_auth.dart';
import '../core/i18n/l10n_context.dart';
import 'legal_links.dart';
import 'onboarding_models.dart';

/// Two steps, like the web wizard: company details (with US identifiers and address), then the agreements.
/// The organisation is created on the first save if the user has none yet.
class CompanyWizard extends StatefulWidget {
  const CompanyWizard({
    super.key,
    required this.auth,
    required this.session,
    required this.orgId,
    required this.approved,
    required this.profileSaved,
    required this.onSaved,
  });

  final PlatformAuth auth;
  final AuthSession session;
  final String? orgId;
  /// True once an approver has accepted the organisation: the EIN is then locked.
  final bool approved;
  /// True when a profile was saved before: the agreements are pre-ticked and must be confirmed again on save.
  final bool profileSaved;
  final VoidCallback onSaved;

  @override
  State<CompanyWizard> createState() => _CompanyWizardState();
}

class _CompanyWizardState extends State<CompanyWizard> {
  final _formKey = GlobalKey<FormState>();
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
  int _step = 1;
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
      _legalName, _dba, _ein, _address1, _address2, _city, _zip, _phone, _email, _website, _industry,
      _ownerName, _ownerTitle, _ownerPercent,
    ]) {
      c.dispose();
    }
    super.dispose();
  }

  Future<void> _load() async {
    final orgId = widget.orgId;
    if (orgId == null) {
      setState(() => _loading = false);
      return;
    }
    try {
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
      if (widget.profileSaved) {
        _terms = _privacy = _esign = _comm = _accuracy = true;
      }
    } catch (e) {
      _error = e.toString();
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  String? _required(String? v, {int min = 1, int max = 120}) {
    final l = context.l10n;
    final t = (v ?? '').trim();
    if (t.isEmpty) return l.gsErrRequired;
    if (t.length < min || t.length > max) return l.gsErrLength(min, max);
    return null;
  }

  void _next() {
    if (_formKey.currentState!.validate()) setState(() => _step = 2);
  }

  Future<void> _save() async {
    final l = context.l10n;
    setState(() { _busy = true; _error = null; });
    try {
      final orgId = widget.orgId ?? await widget.auth.createOrganization(widget.session, _legalName.text.trim());
      await widget.auth.saveCompanyProfile(widget.session, orgId, {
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
        'termsAccepted': _terms,
        'privacyAccepted': _privacy,
        'eSignAccepted': _esign,
        'communicationsAccepted': _comm,
        'accuracyCertified': _accuracy,
      });
      if (mounted) widget.onSaved();
    } catch (e) {
      setState(() => _error = e is AuthException ? e.message : l.commonUnexpectedError);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    if (_loading) return const Center(child: CircularProgressIndicator());
    return Column(
      children: [
        _StepBar(step: _step, labels: [l.gsStepCompany, l.gsStepAgreements]),
        Expanded(child: _step == 1 ? _details(context) : _agreements(context)),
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
          Text(l.gsCompanySub, style: Theme.of(context).textTheme.bodySmall),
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
            hint: widget.approved ? l.gsEinLocked : '12-3456789',
            enabled: !widget.approved,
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
          const SizedBox(height: 12),
          FilledButton(onPressed: _next, child: Text(l.gsContinue)),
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
          OutlinedButton(onPressed: _busy ? null : () => setState(() => _step = 1), child: Text(l.gsBack)),
          const Spacer(),
          FilledButton(onPressed: all && !_busy ? _save : null, child: Text(l.gsSaveContinue)),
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
