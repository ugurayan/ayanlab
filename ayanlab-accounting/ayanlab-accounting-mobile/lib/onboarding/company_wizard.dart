import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../auth/auth_validation.dart';
import '../auth/platform_auth.dart';
import '../core/i18n/l10n_context.dart';
import '../core/l10n/app_localizations.dart';
import 'legal_links.dart';
import 'onboarding_models.dart';

/// The sign-up wizard, in the same order and with the same behaviour as the web one:
///   1. Organisation: join an approved organisation (an admin approves), or create a new one.
///   2. Company: legal details with US identifiers and address (create path, or an unfinished organisation).
///   3. Agreements: the five acceptances, then the home page opens.
///
/// Nothing is written to the server until the last step is submitted. Answers are kept in a local draft
/// (SharedPreferences, keyed by the user's email) so leaving the app keeps them.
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

  /// Form fields that are kept in the draft, by draft key.
  late final Map<String, TextEditingController> _fields = {
    'legalName': _legalName,
    'dba': _dba,
    'ein': _ein,
    'address1': _address1,
    'address2': _address2,
    'city': _city,
    'zip': _zip,
    'phone': _phone,
    'email': _email,
    'website': _website,
    'industry': _industry,
    'ownerName': _ownerName,
    'ownerTitle': _ownerTitle,
    'ownerPercent': _ownerPercent,
  };

  String? _entityType;
  String? _stateFormed;
  String? _stateCode;

  _Step _step = _Step.org;

  /// 1 when moving forward, -1 when moving back. Decides the side a step slides in from.
  int _dir = 1;

  /// 'create' or 'join'. Null until the user picks a path.
  String? _path;

  /// The organisation the user chose to join. Only sent to the server on the final submit.
  FoundOrg? _joinOrg;

  /// The organisation the user administers, if any. Only its admin can save the profile.
  String? _adminOrgId;
  bool _adminApproved = false;
  List<FoundOrg>? _results;

  SharedPreferences? _prefs;

  /// Drafts are written only after the saved draft (if any) has been read, so a half-loaded form never overwrites it.
  bool _restored = false;

  bool _loading = true;
  bool _busy = false;
  String? _error;
  bool _terms = false,
      _privacy = false,
      _esign = false,
      _comm = false,
      _accuracy = false;

  String get _draftKey =>
      'onboarding.draft.${widget.session.email.trim().toLowerCase()}';

  @override
  void initState() {
    super.initState();
    for (final c in _fields.values) {
      c.addListener(_persist);
    }
    _load();
  }

  @override
  void dispose() {
    _orgQuery.dispose();
    for (final c in _fields.values) {
      c.dispose();
    }
    super.dispose();
  }

  /// Where the wizard starts depends on the server state and on the saved draft.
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
      if (admin != null) await _fillProfile(admin.orgId);
      if (widget.signup) {
        _prefs = await SharedPreferences.getInstance();
        final draft = _readDraft();
        if (draft != null) _applyDraft(draft);
        if (admin != null && !admin.profileComplete) {
          _step = _Step.company;
          _path = 'create';
        } else if (draft == null) {
          if (statuses.isNotEmpty) {
            _step = _Step.agreements;
            _path = admin != null ? 'create' : 'join';
          } else {
            _step = _Step.org;
          }
        }
      } else {
        _step = _Step.company;
      }
    } catch (e) {
      _error = _errorText(e, l);
    } finally {
      _restored = true;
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
    _phone.text = s('businessPhone').isEmpty
        ? ''
        : formatUsPhone(s('businessPhone'));
    _email.text = s('businessEmail');
    _website.text = s('websiteUrl');
    _industry.text = s('industry');
    _ownerName.text = s('ownerName');
    _ownerTitle.text = s('ownerTitle');
    _ownerPercent.text = p['ownerOwnershipPercent']?.toString() ?? '';
  }

  // ---- Local draft -------------------------------------------------------------------------------------------

  Map<String, dynamic>? _readDraft() {
    final raw = _prefs?.getString(_draftKey);
    if (raw == null) return null;
    try {
      return jsonDecode(raw) as Map<String, dynamic>;
    } catch (_) {
      return null;
    }
  }

  void _applyDraft(Map<String, dynamic> d) {
    _step = _Step.values.firstWhere(
      (s) => s.name == d['step'],
      orElse: () => _Step.org,
    );
    _path = d['path'] as String?;
    final j = d['joinOrg'];
    if (j is Map) {
      _joinOrg = FoundOrg(
        id: j['id'] as String,
        name: (j['name'] as String?) ?? '',
        code: (j['code'] as String?) ?? '',
      );
    }
    final form = (d['form'] as Map?) ?? const {};
    for (final e in _fields.entries) {
      e.value.text = (form[e.key] as String?) ?? e.value.text;
    }
    _entityType = (form['entityType'] as String?) ?? _entityType;
    _stateFormed = (form['stateFormed'] as String?) ?? _stateFormed;
    _stateCode = (form['stateCode'] as String?) ?? _stateCode;
    final agree = (d['agree'] as Map?) ?? const {};
    _terms = agree['terms'] == true;
    _privacy = agree['privacy'] == true;
    _esign = agree['esign'] == true;
    _comm = agree['comm'] == true;
    _accuracy = agree['accuracy'] == true;
  }

  void _persist() {
    final prefs = _prefs;
    if (!widget.signup || !_restored || prefs == null) return;
    final draft = {
      'step': _step.name,
      'path': _path,
      'joinOrg': _joinOrg == null
          ? null
          : {
              'id': _joinOrg!.id,
              'name': _joinOrg!.name,
              'code': _joinOrg!.code,
            },
      'form': {
        for (final e in _fields.entries) e.key: e.value.text,
        'entityType': _entityType,
        'stateFormed': _stateFormed,
        'stateCode': _stateCode,
      },
      'agree': {
        'terms': _terms,
        'privacy': _privacy,
        'esign': _esign,
        'comm': _comm,
        'accuracy': _accuracy,
      },
    };
    prefs.setString(_draftKey, jsonEncode(draft));
  }

  // ---- Navigation and actions --------------------------------------------------------------------------------

  void _goTo(_Step next) {
    setState(() {
      _dir = next.index >= _step.index ? 1 : -1;
      _step = next;
    });
    _persist();
  }

  void _choosePath(String path) {
    setState(() => _path = path);
    _persist();
  }

  void _pickOrg(FoundOrg org) {
    setState(() => _joinOrg = org);
    _persist();
  }

  String _errorText(Object e, AppLocalizations l) =>
      e is AuthException ? e.message : l.commonUnexpectedError;

  String? _required(String? v, {int min = 1, int max = 120}) {
    final l = context.l10n;
    final t = (v ?? '').trim();
    if (t.isEmpty) return l.gsErrRequired;
    if (t.length < min || t.length > max) return l.gsErrLength(min, max);
    return null;
  }

  void _companyNext() {
    if (_formKey.currentState!.validate()) _goTo(_Step.agreements);
  }

  void _orgNext() =>
      _goTo(_path == 'create' ? _Step.company : _Step.agreements);

  void _agreementsBack() => _goTo(_path == 'join' ? _Step.org : _Step.company);

  Future<void> _runSearch() async {
    final l = context.l10n;
    final q = _orgQuery.text.trim();
    if (q.isEmpty) return;
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      final found = await widget.auth.searchOrganizations(widget.session, q);
      if (mounted) setState(() => _results = found);
    } catch (e) {
      if (mounted) setState(() => _error = _errorText(e, l));
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Map<String, dynamic> _profileBody({required bool edit}) => {
    'legalName': _legalName.text.trim(),
    'dbaName': _dba.text.trim().isEmpty ? null : _dba.text.trim(),
    'entityType': _entityType,
    'ein': _ein.text.trim(),
    'stateOfFormation': _stateFormed,
    'addressLine1': _address1.text.trim(),
    'addressLine2': _address2.text.trim().isEmpty
        ? null
        : _address2.text.trim(),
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
    'termsAccepted': edit || _terms,
    'privacyAccepted': edit || _privacy,
    'eSignAccepted': edit || _esign,
    'communicationsAccepted': edit || _comm,
    'accuracyCertified': edit || _accuracy,
  };

  /// The only place that writes to the server during sign-up. Order: organisation and profile, join request, agreements.
  /// The company page of the home screen only saves the profile; the agreements were accepted during sign-up.
  Future<void> _finish() async {
    final l = context.l10n;
    if (!widget.signup && !(_formKey.currentState?.validate() ?? false)) return;
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      if (!widget.signup) {
        await widget.auth.saveCompanyProfile(
          widget.session,
          _adminOrgId!,
          _profileBody(edit: true),
        );
      } else {
        final statuses = await widget.auth.orgStatuses(widget.session);
        OrgStatus? admin;
        for (final s in statuses) {
          if (s.isAdmin) admin = s;
        }
        if (admin == null && _path == 'create') {
          final orgId = await widget.auth.createOrganization(
            widget.session,
            _legalName.text.trim(),
          );
          await widget.auth.saveCompanyProfile(
            widget.session,
            orgId,
            _profileBody(edit: false),
          );
        } else if (admin != null) {
          // Saving the profile also records the agreements on the admin's link.
          await widget.auth.saveCompanyProfile(
            widget.session,
            admin.orgId,
            _profileBody(edit: false),
          );
        }
        // The join request carries the agreements. A request still waiting may be sent again to record them.
        final joinOrg = _joinOrg;
        if (admin == null && _path == 'join' && joinOrg != null) {
          final link = statuses.where((s) => s.orgId == joinOrg.id).firstOrNull;
          if (link == null ||
              (!link.agreementsAccepted &&
                  (link.membershipStatus == 'REQUESTED' ||
                      link.membershipStatus == 'ACTIVE'))) {
            await widget.auth.requestJoin(widget.session, joinOrg.id, {
              'termsAccepted': _terms,
              'privacyAccepted': _privacy,
              'eSignAccepted': _esign,
              'communicationsAccepted': _comm,
              'accuracyCertified': _accuracy,
            });
          }
        }
        await _prefs?.remove(_draftKey);
      }
      if (mounted) widget.onSaved();
    } catch (e) {
      if (mounted) setState(() => _error = _errorText(e, l));
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  // ---- Build -------------------------------------------------------------------------------------------------

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final theme = Theme.of(context);
    if (_loading) return const Center(child: CircularProgressIndicator());
    if (!widget.signup && _adminOrgId == null) {
      return Padding(
        padding: const EdgeInsets.all(20),
        child: Text(l.gsCompanyJoinedNote),
      );
    }
    final bottom = MediaQuery.of(context).viewInsets.bottom;
    final body = widget.signup ? _stepSwitcher(context) : _companyBody(context);
    return SingleChildScrollView(
      padding: EdgeInsets.fromLTRB(16, 16, 16, 16 + bottom),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 560),
          child: Card(
            margin: EdgeInsets.zero,
            elevation: 0,
            color: theme.colorScheme.surface,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
              side: BorderSide(color: theme.colorScheme.outlineVariant),
            ),
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  if (widget.signup)
                    _ProgressHeader(
                      step: _step.index,
                      labels: [
                        l.gsStepOrg,
                        l.gsStepCompany,
                        l.gsStepAgreements,
                      ],
                    ),
                  body,
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  /// Steps slide in from the side they belong to, and fade. Reduced motion turns the slide and fade off.
  Widget _stepSwitcher(BuildContext context) {
    final reduce = MediaQuery.of(context).disableAnimations;
    final body = switch (_step) {
      _Step.org => _orgBody(context),
      _Step.company => _companyBody(context),
      _Step.agreements => _agreementsBody(context),
    };
    return AnimatedSwitcher(
      duration: reduce ? Duration.zero : const Duration(milliseconds: 320),
      reverseDuration: reduce
          ? Duration.zero
          : const Duration(milliseconds: 220),
      switchInCurve: Curves.easeOutCubic,
      switchOutCurve: Curves.easeInCubic,
      layoutBuilder: (current, previous) => Stack(
        alignment: Alignment.topCenter,
        children: [...previous, ?current],
      ),
      transitionBuilder: (child, animation) {
        final incoming = child.key == ValueKey<_Step>(_step);
        final sign = incoming ? _dir : -_dir;
        final slide = Tween<Offset>(
          begin: Offset(sign * 0.08, 0),
          end: Offset.zero,
        ).animate(animation);
        return FadeTransition(
          opacity: animation,
          child: SlideTransition(position: slide, child: child),
        );
      },
      child: KeyedSubtree(key: ValueKey<_Step>(_step), child: body),
    );
  }

  Widget _title(String title, String sub, ThemeData theme) => Padding(
    padding: const EdgeInsets.only(bottom: 16),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: theme.textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 4),
        Text(sub, style: theme.textTheme.bodySmall),
      ],
    ),
  );

  Widget _errorView(BuildContext context) => _error == null
      ? const SizedBox.shrink()
      : Padding(
          padding: const EdgeInsets.only(top: 8),
          child: Text(
            _error!,
            style: TextStyle(color: Theme.of(context).colorScheme.error),
          ),
        );

  /// Back on the left, the primary action on the right. Both sit inside the card.
  Widget _footer({
    required Widget next,
    VoidCallback? onBack,
    required String backLabel,
  }) => Padding(
    padding: const EdgeInsets.only(top: 20),
    child: Row(
      children: [
        if (onBack != null) ...[
          OutlinedButton(
            onPressed: _busy ? null : onBack,
            child: Text(backLabel),
          ),
          const SizedBox(width: 12),
        ],
        Expanded(child: next),
      ],
    ),
  );

  Widget _orgBody(BuildContext context) {
    final l = context.l10n;
    final theme = Theme.of(context);
    final results = _results;
    final canContinue =
        !_busy && (_path == 'create' || (_path == 'join' && _joinOrg != null));
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _title(l.gsOrgTitle, l.gsOrgSub, theme),
        _OptionTile(
          selected: _path == 'join',
          title: l.gsOrgJoinTitle,
          onTap: () => _choosePath('join'),
        ),
        if (_path == 'join') ...[
          const SizedBox(height: 4),
          Row(
            children: [
              Expanded(
                child: TextField(
                  controller: _orgQuery,
                  decoration: _dec(l.gsOrgSearchHint),
                  onSubmitted: (_) => _runSearch(),
                ),
              ),
              const SizedBox(width: 8),
              FilledButton(
                onPressed: _busy ? null : _runSearch,
                child: Text(l.gsOrgSearch),
              ),
            ],
          ),
          const SizedBox(height: 8),
          if (results != null && results.isEmpty) Text(l.gsOrgNone),
          for (final o in results ?? const <FoundOrg>[])
            _OptionTile(
              selected: _joinOrg?.id == o.id,
              title: o.name,
              subtitle: o.code,
              onTap: () => _pickOrg(o),
            ),
          const SizedBox(height: 4),
        ],
        _OptionTile(
          selected: _path == 'create',
          title: l.gsOrgCreateTitle,
          subtitle: l.gsOrgCreateSub,
          onTap: () => _choosePath('create'),
        ),
        _errorView(context),
        _footer(
          backLabel: l.gsBack,
          next: FilledButton(
            onPressed: canContinue ? _orgNext : null,
            child: Text(l.gsContinue),
          ),
        ),
      ],
    );
  }

  Widget _companyBody(BuildContext context) {
    final l = context.l10n;
    final theme = Theme.of(context);
    return Form(
      key: _formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _title(
            l.gsCompanyTitle,
            widget.signup ? l.gsCompanySub : l.gsCompanyEditSub,
            theme,
          ),
          _field(
            _legalName,
            l.gsFLegalName,
            validator: (v) => _required(v, min: 2),
          ),
          _field(_dba, l.gsFDba),
          DropdownButtonFormField<String>(
            initialValue: _entityType,
            decoration: _dec(l.gsFEntityType),
            items: [
              for (final k in entityTypeKeys)
                DropdownMenuItem(value: k, child: Text(_entityLabel(l, k))),
            ],
            onChanged: (v) {
              setState(() => _entityType = v);
              _persist();
            },
            validator: (v) => v == null ? l.gsErrRequired : null,
          ),
          const SizedBox(height: 12),
          _field(
            _ein,
            l.gsFEin,
            hint: _adminApproved ? l.gsEinLocked : '12-3456789',
            enabled: !_adminApproved,
            keyboard: TextInputType.number,
            formatters: [
              FilteringTextInputFormatter.allow(RegExp(r'[0-9-]')),
              LengthLimitingTextInputFormatter(10),
            ],
            validator: (v) =>
                RegExp(r'^\d{2}-\d{7}$').hasMatch((v ?? '').trim())
                ? null
                : l.gsErrEin,
          ),
          DropdownButtonFormField<String>(
            initialValue: _stateFormed,
            decoration: _dec(l.gsFStateFormed),
            items: [
              for (final s in usStateCodes)
                DropdownMenuItem(value: s, child: Text(s)),
            ],
            onChanged: (v) {
              setState(() => _stateFormed = v);
              _persist();
            },
            validator: (v) => v == null ? l.gsErrRequired : null,
          ),
          const SizedBox(height: 16),
          Text(l.gsSectionAddress, style: theme.textTheme.titleSmall),
          const SizedBox(height: 8),
          _field(
            _address1,
            l.gsFAddress1,
            validator: (v) => _required(v, min: 3),
          ),
          _field(_address2, l.gsFAddress2),
          _field(
            _city,
            l.gsFCity,
            validator: (v) => _required(v, min: 2, max: 80),
          ),
          Row(
            children: [
              Expanded(
                child: DropdownButtonFormField<String>(
                  initialValue: _stateCode,
                  decoration: _dec(l.gsFState),
                  items: [
                    for (final s in usStateCodes)
                      DropdownMenuItem(value: s, child: Text(s)),
                  ],
                  onChanged: (v) {
                    setState(() => _stateCode = v);
                    _persist();
                  },
                  validator: (v) => v == null ? l.gsErrRequired : null,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _field(
                  _zip,
                  l.gsFZip,
                  keyboard: TextInputType.number,
                  formatters: [
                    FilteringTextInputFormatter.allow(RegExp(r'[0-9-]')),
                    LengthLimitingTextInputFormatter(10),
                  ],
                  validator: (v) =>
                      RegExp(r'^\d{5}(-\d{4})?$').hasMatch((v ?? '').trim())
                      ? null
                      : l.gsErrZip,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Text(l.gsSectionContact, style: theme.textTheme.titleSmall),
          const SizedBox(height: 8),
          _field(
            _phone,
            l.gsFPhone,
            keyboard: TextInputType.phone,
            formatters: [UsPhoneFormatter()],
            validator: (v) => isValidUsPhone(v ?? '') ? null : l.gsErrPhone,
          ),
          _field(
            _email,
            l.gsFBusinessEmail,
            keyboard: TextInputType.emailAddress,
            validator: (v) => (v ?? '').trim().isEmpty || isValidEmail(v!)
                ? null
                : l.gsErrEmail,
          ),
          _field(
            _website,
            l.gsFWebsite,
            keyboard: TextInputType.url,
            validator: (v) =>
                (v ?? '').trim().isEmpty ||
                    RegExp(r'^https?://').hasMatch(v!.trim())
                ? null
                : l.gsErrUrl,
          ),
          _field(_industry, l.gsFIndustry),
          const SizedBox(height: 16),
          Text(l.gsSectionOwner, style: theme.textTheme.titleSmall),
          const SizedBox(height: 8),
          _field(
            _ownerName,
            l.gsFOwnerName,
            validator: (v) => _required(v, min: 2),
          ),
          _field(
            _ownerTitle,
            l.gsFOwnerTitle,
            validator: (v) => _required(v, min: 2, max: 80),
          ),
          _field(
            _ownerPercent,
            l.gsFOwnerPercent,
            keyboard: TextInputType.number,
            formatters: [
              FilteringTextInputFormatter.digitsOnly,
              LengthLimitingTextInputFormatter(3),
            ],
            validator: (v) {
              final n = int.tryParse((v ?? '').trim());
              return n != null && n >= 1 && n <= 100 ? null : l.gsErrPercent;
            },
          ),
          _errorView(context),
          _footer(
            backLabel: l.gsBack,
            onBack: widget.signup && _adminOrgId == null
                ? () => _goTo(_Step.org)
                : null,
            next: FilledButton(
              onPressed: _busy
                  ? null
                  : (widget.signup ? _companyNext : _finish),
              child: Text(widget.signup ? l.gsContinue : l.gsSaveChanges),
            ),
          ),
        ],
      ),
    );
  }

  Widget _agreementsBody(BuildContext context) {
    final l = context.l10n;
    final theme = Theme.of(context);
    final all = _terms && _privacy && _esign && _comm && _accuracy;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _title(l.gsAgreementsTitle, l.gsAgreementsSub, theme),
        if (_path == 'join' && _joinOrg != null) ...[
          Text(
            l.gsJoinedPending(_joinOrg!.name),
            style: theme.textTheme.bodySmall,
          ),
          const SizedBox(height: 12),
        ],
        _agreeRow(
          context,
          _terms,
          (v) => _terms = v,
          l.gsAgreeTermsLink,
          l.gsAgreeTermsText,
          LegalLinks.terms,
        ),
        _agreeRow(
          context,
          _privacy,
          (v) => _privacy = v,
          l.gsAgreePrivacyLink,
          l.gsAgreePrivacyText,
          LegalLinks.privacy,
        ),
        _agreeRow(
          context,
          _esign,
          (v) => _esign = v,
          l.gsAgreeEsignLink,
          l.gsAgreeEsignText,
          LegalLinks.esign,
        ),
        _agreeRow(
          context,
          _comm,
          (v) => _comm = v,
          l.gsAgreeCommLink,
          l.gsAgreeCommText,
          LegalLinks.communications,
        ),
        _agreeRow(
          context,
          _accuracy,
          (v) => _accuracy = v,
          null,
          l.gsAgreeAccuracyText,
          null,
        ),
        _errorView(context),
        _footer(
          backLabel: l.gsBack,
          onBack: _adminOrgId == null ? _agreementsBack : null,
          next: FilledButton(
            onPressed: all && !_busy ? _finish : null,
            child: Text(l.gsSaveContinue),
          ),
        ),
      ],
    );
  }

  /// Every row has the same height and padding; a checked row gets the accent border.
  Widget _agreeRow(
    BuildContext context,
    bool value,
    void Function(bool) assign,
    String? linkLabel,
    String text,
    String? url,
  ) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: value ? scheme.primary : scheme.outlineVariant,
            width: value ? 1.5 : 1,
          ),
          color: value ? scheme.primary.withValues(alpha: 0.06) : null,
        ),
        child: CheckboxListTile(
          value: value,
          onChanged: (v) {
            setState(() => assign(v ?? false));
            _persist();
          },
          controlAffinity: ListTileControlAffinity.leading,
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 12,
            vertical: 6,
          ),
          title: Text.rich(
            TextSpan(
              children: [
                if (linkLabel != null)
                  TextSpan(
                    text: '$linkLabel ',
                    style: const TextStyle(
                      decoration: TextDecoration.underline,
                    ),
                  ),
                TextSpan(text: text),
              ],
            ),
          ),
          subtitle: url == null
              ? null
              : SelectableText(url, style: theme.textTheme.bodySmall),
        ),
      ),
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

  /// One decoration for every field and dropdown, so they share height, radius and padding.
  InputDecoration _dec(String label, {String? hint}) => InputDecoration(
    labelText: label,
    hintText: hint,
    isDense: false,
    contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
    border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
  );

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

/// Step names and a progress bar at the top of the card. The bar fills to the current step.
class _ProgressHeader extends StatelessWidget {
  const _ProgressHeader({required this.step, required this.labels});
  final int step;
  final List<String> labels;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final reduce = MediaQuery.of(context).disableAnimations;
    final target = (step + 1) / labels.length;
    return Padding(
      padding: const EdgeInsets.only(bottom: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              for (var i = 0; i < labels.length; i++)
                Expanded(
                  child: Text(
                    labels[i],
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 12.5,
                      fontWeight: i == step ? FontWeight.w600 : FontWeight.w400,
                      color: i <= step
                          ? scheme.primary
                          : scheme.onSurfaceVariant,
                    ),
                  ),
                ),
            ],
          ),
          const SizedBox(height: 8),
          TweenAnimationBuilder<double>(
            tween: Tween(begin: target, end: target),
            duration: reduce
                ? Duration.zero
                : const Duration(milliseconds: 480),
            curve: Curves.easeOutCubic,
            builder: (context, value, _) => ClipRRect(
              borderRadius: BorderRadius.circular(999),
              child: LinearProgressIndicator(
                value: value,
                minHeight: 4,
                backgroundColor: scheme.outlineVariant,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// A selectable row used for the organisation choice and for the search results. Its radio icon shows the selection.
class _OptionTile extends StatelessWidget {
  const _OptionTile({
    required this.selected,
    required this.title,
    required this.onTap,
    this.subtitle,
  });
  final bool selected;
  final String title;
  final String? subtitle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Semantics(
        button: true,
        selected: selected,
        child: Material(
          color: selected
              ? scheme.primary.withValues(alpha: 0.06)
              : Colors.transparent,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
            side: BorderSide(
              color: selected ? scheme.primary : scheme.outlineVariant,
              width: selected ? 1.5 : 1,
            ),
          ),
          child: InkWell(
            borderRadius: BorderRadius.circular(12),
            onTap: onTap,
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Row(
                children: [
                  Icon(
                    selected
                        ? Icons.radio_button_checked
                        : Icons.radio_button_unchecked,
                    color: selected ? scheme.primary : scheme.onSurfaceVariant,
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          title,
                          style: const TextStyle(fontWeight: FontWeight.w600),
                        ),
                        if (subtitle != null)
                          Text(
                            subtitle!,
                            style: Theme.of(context).textTheme.bodySmall,
                          ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
