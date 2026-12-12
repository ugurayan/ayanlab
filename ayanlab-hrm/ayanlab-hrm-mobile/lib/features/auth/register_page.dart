import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/api/api_config.dart';
import '../../core/api/hrm_api_clients.dart';
import '../../core/l10n/app_localizations.dart';
import '../../core/security/profile_store.dart';
import '../../core/state/app_state.dart';
import '../staffing/job_wizard.dart' show kIndustries;
import '../staffing/staffing_store.dart';
import '../worker/worker_store.dart';
import 'signup_api.dart';
import 'signup_draft.dart';

/// Multi-step signup aligned with HRM web wizard + `docs/Flows.md`.
/// Create runs only on Finish → `POST /hrm/api/user/register`.
class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

enum _WizardStep { account, profileType, business, worker }

class _RegisterPageState extends State<RegisterPage> {
  final _formKey = GlobalKey<FormState>();
  final _firstName = TextEditingController();
  final _lastName = TextEditingController();
  final _email = TextEditingController();
  final _phone = TextEditingController();
  final _password = TextEditingController();
  final _confirm = TextEditingController();
  final _orgName = TextEditingController();
  final _orgQuery = TextEditingController();
  final _jobRole = TextEditingController();

  SignupDraft _draft = SignupDraft();
  _WizardStep _step = _WizardStep.account;
  DateTime? _birthday;
  String? _industry;
  bool _acceptedTerms = false;
  bool _loading = false;
  bool _booting = true;
  String? _error;

  @override
  void initState() {
    super.initState();
    _restoreDraft();
  }

  Future<void> _restoreDraft() async {
    final draft = await SignupDraft.load();
    if (!mounted) return;
    setState(() {
      _draft = draft;
      _firstName.text = draft.firstName;
      _lastName.text = draft.lastName;
      _email.text = draft.email;
      _phone.text = draft.phone;
      _password.text = draft.password;
      _confirm.text = draft.password;
      _birthday = draft.birthday;
      _orgName.text = draft.orgName;
      _orgQuery.text = draft.existingOrgQuery;
      _jobRole.text = draft.jobRole;
      _industry = draft.industry.isEmpty ? null : draft.industry;
      if (draft.profileType == 'BUSINESS') {
        _step = draft.orgMode == null ? _WizardStep.profileType : _WizardStep.business;
      } else if (draft.profileType == 'WORKER') {
        _step = _WizardStep.worker;
      } else if (draft.firstName.isNotEmpty) {
        _step = _WizardStep.profileType;
      }
      _booting = false;
    });
  }

  @override
  void dispose() {
    _firstName.dispose();
    _lastName.dispose();
    _email.dispose();
    _phone.dispose();
    _password.dispose();
    _confirm.dispose();
    _orgName.dispose();
    _orgQuery.dispose();
    _jobRole.dispose();
    super.dispose();
  }

  Future<void> _persist() async {
    _draft
      ..firstName = _firstName.text.trim()
      ..lastName = _lastName.text.trim()
      ..email = _email.text.trim()
      ..phone = _phone.text.trim()
      ..password = _password.text
      ..birthday = _birthday
      ..orgName = _orgName.text.trim()
      ..existingOrgQuery = _orgQuery.text.trim()
      ..industry = _industry ?? ''
      ..jobRole = _jobRole.text.trim();
    await _draft.save();
  }

  Future<void> _nextFromAccount() async {
    if (!_formKey.currentState!.validate()) return;
    if (!_acceptedTerms) {
      setState(() => _error = AppLocalizations.of(context)!.regAcceptTerms);
      return;
    }
    _draft.birthday = _birthday;
    if (_birthday == null || !_draft.isAtLeast18) {
      setState(() => _error = AppLocalizations.of(context)!.regAgeRequired);
      return;
    }
    setState(() {
      _error = null;
      _step = _WizardStep.profileType;
    });
    await _persist();
  }

  Future<void> _pickProfile(String type) async {
    setState(() {
      _draft.profileType = type;
      _error = null;
      _step = type == 'BUSINESS' ? _WizardStep.business : _WizardStep.worker;
    });
    await _persist();
  }

  Future<void> _finish({bool workerSkip = false}) async {
    if (_draft.profileType == 'BUSINESS') {
      if (_draft.orgMode == null) {
        setState(() => _error = AppLocalizations.of(context)!.regChooseOrgMode);
        return;
      }
      if (_draft.orgMode == 'new' && _orgName.text.trim().isEmpty) {
        setState(() => _error = AppLocalizations.of(context)!.regOrgNameRequired);
        return;
      }
      if (_draft.orgMode == 'existing' && _orgQuery.text.trim().length < 3) {
        setState(() => _error = AppLocalizations.of(context)!.regOrgSearchMin);
        return;
      }
    }
    if (_draft.profileType == 'WORKER') {
      _draft.workerSkipped = workerSkip;
      if (!workerSkip && _jobRole.text.trim().isEmpty && (_industry == null || _industry!.isEmpty)) {
        // allow empty only via Skip
      }
    }

    setState(() {
      _loading = true;
      _error = null;
    });
    await _persist();

    try {
      final result = await registerViaHrm(_draft);
      if (!mounted) return;

      HrmApiClients.setTokens(access: result.accessToken, refresh: result.refreshToken);
      final session = context.read<SessionNotifier>();
      final displayEmail = _draft.email.trim();
      session.login(email: displayEmail);
      context.read<ProfileStore>().bootstrapForUser(
            email: session.email,
            name: [
              result.firstName ?? _draft.firstName,
              result.lastName ?? _draft.lastName,
            ].where((s) => s.trim().isNotEmpty).join(' '),
          );

      if (ApiConfig.useRemote) {
        // ignore: discarded_futures
        context.read<WorkerStore>().refreshFromApi();
        // ignore: discarded_futures
        context.read<StaffingStore>().refreshFromApi();
      }

      await SignupDraft.clear();
      if (!mounted) return;
      Navigator.of(context).pushNamedAndRemoveUntil('/shell', (_) => false);
    } catch (e) {
      if (!mounted) return;
      setState(() {
        var msg = e.toString();
        msg = msg.replaceFirst('HrmApiException(', '');
        if (msg.endsWith(')')) msg = msg.substring(0, msg.length - 1);
        msg = msg.replaceFirst(RegExp(r'^\d+:\s*'), '');
        _error = msg;
        _loading = false;
      });
    }
  }

  void _back() {
    setState(() {
      _error = null;
      switch (_step) {
        case _WizardStep.account:
          break;
        case _WizardStep.profileType:
          _step = _WizardStep.account;
          break;
        case _WizardStep.business:
        case _WizardStep.worker:
          _step = _WizardStep.profileType;
          break;
      }
    });
  }

  Future<void> _pickBirthday() async {
    final now = DateTime.now();
    final initial = _birthday ?? DateTime(now.year - 25, now.month, now.day);
    final picked = await showDatePicker(
      context: context,
      initialDate: initial,
      firstDate: DateTime(now.year - 100),
      lastDate: DateTime(now.year - 18, now.month, now.day),
    );
    if (picked != null) {
      setState(() => _birthday = picked);
    }
  }

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;
    if (_booting) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(loc.signUp),
        leading: _step == _WizardStep.account
            ? null
            : IconButton(
                icon: const Icon(Icons.arrow_back),
                onPressed: _loading ? null : _back,
              ),
      ),
      body: SafeArea(
        child: Column(
          children: [
            _StepHeader(step: _step),
            if (_error != null)
              MaterialBanner(
                content: Text(_error!),
                actions: [
                  TextButton(onPressed: () => setState(() => _error = null), child: Text(loc.cancel)),
                ],
              ),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(24),
                child: switch (_step) {
                  _WizardStep.account => _AccountStep(
                      formKey: _formKey,
                      loc: loc,
                      firstName: _firstName,
                      lastName: _lastName,
                      email: _email,
                      phone: _phone,
                      password: _password,
                      confirm: _confirm,
                      birthday: _birthday,
                      acceptedTerms: _acceptedTerms,
                      onPickBirthday: _pickBirthday,
                      onTerms: (v) => setState(() => _acceptedTerms = v ?? false),
                      onOpenTerms: () => Navigator.of(context).pushNamed('/terms'),
                    ),
                  _WizardStep.profileType => _ProfileTypeStep(
                      onBusiness: () => _pickProfile('BUSINESS'),
                      onWorker: () => _pickProfile('WORKER'),
                    ),
                  _WizardStep.business => _BusinessStep(
                      orgMode: _draft.orgMode,
                      orgName: _orgName,
                      orgQuery: _orgQuery,
                      onMode: (mode) async {
                        setState(() => _draft.orgMode = mode);
                        await _persist();
                      },
                    ),
                  _WizardStep.worker => _WorkerStep(
                      industries: kIndustries,
                      industry: _industry,
                      jobRole: _jobRole,
                      onIndustry: (v) async {
                        setState(() => _industry = v);
                        await _persist();
                      },
                    ),
                },
              ),
            ),
            SafeArea(
              top: false,
              child: Padding(
                padding: const EdgeInsets.fromLTRB(24, 8, 24, 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    if (_step == _WizardStep.account)
                      FilledButton(
                        onPressed: _loading ? null : _nextFromAccount,
                        child: Text(loc.next),
                      ),
                    if (_step == _WizardStep.business)
                      FilledButton(
                        onPressed: _loading ? null : () => _finish(),
                        child: _loading
                            ? const SizedBox(
                                height: 22,
                                width: 22,
                                child: CircularProgressIndicator(strokeWidth: 2),
                              )
                            : Text(loc.uiFinishGoToHome),
                      ),
                    if (_step == _WizardStep.worker) ...[
                      FilledButton(
                        onPressed: _loading ? null : () => _finish(workerSkip: false),
                        child: _loading
                            ? const SizedBox(
                                height: 22,
                                width: 22,
                                child: CircularProgressIndicator(strokeWidth: 2),
                              )
                            : Text(loc.uiFinishGoToHome),
                      ),
                      const SizedBox(height: 8),
                      TextButton(
                        onPressed: _loading ? null : () => _finish(workerSkip: true),
                        child: Text(loc.skip),
                      ),
                    ],
                    if (_step == _WizardStep.account) ...[
                      const SizedBox(height: 8),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(loc.haveAccountPrompt),
                          TextButton(
                            onPressed: () =>
                                Navigator.of(context).pushReplacementNamed('/login'),
                            child: Text(loc.signIn),
                          ),
                        ],
                      ),
                    ],
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _StepHeader extends StatelessWidget {
  const _StepHeader({required this.step});

  final _WizardStep step;

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;
    final labels = {
      _WizardStep.account: loc.regStepAccount,
      _WizardStep.profileType: loc.regStepProfileType,
      _WizardStep.business: loc.regStepBusiness,
      _WizardStep.worker: loc.regStepWorker,
    };
    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 12, 24, 0),
      child: Align(
        alignment: AlignmentDirectional.centerStart,
        child: Text(
          labels[step]!,
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                color: Theme.of(context).colorScheme.primary,
              ),
        ),
      ),
    );
  }
}

class _AccountStep extends StatelessWidget {
  const _AccountStep({
    required this.formKey,
    required this.loc,
    required this.firstName,
    required this.lastName,
    required this.email,
    required this.phone,
    required this.password,
    required this.confirm,
    required this.birthday,
    required this.acceptedTerms,
    required this.onPickBirthday,
    required this.onTerms,
    required this.onOpenTerms,
  });

  final GlobalKey<FormState> formKey;
  final AppLocalizations loc;
  final TextEditingController firstName;
  final TextEditingController lastName;
  final TextEditingController email;
  final TextEditingController phone;
  final TextEditingController password;
  final TextEditingController confirm;
  final DateTime? birthday;
  final bool acceptedTerms;
  final VoidCallback onPickBirthday;
  final ValueChanged<bool?> onTerms;
  final VoidCallback onOpenTerms;

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;
    return Form(
      key: formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          TextFormField(
            controller: firstName,
            decoration: InputDecoration(
              labelText: loc.uiFirstName,
              border: OutlineInputBorder(),
            ),
            validator: (v) => (v == null || v.trim().isEmpty) ? loc.uiRequired : null,
          ),
          const SizedBox(height: 12),
          TextFormField(
            controller: lastName,
            decoration: InputDecoration(
              labelText: loc.uiLastName,
              border: OutlineInputBorder(),
            ),
            validator: (v) => (v == null || v.trim().isEmpty) ? loc.uiRequired : null,
          ),
          const SizedBox(height: 12),
          OutlinedButton.icon(
            onPressed: onPickBirthday,
            icon: const Icon(Icons.cake_outlined),
            label: Text(
              birthday == null
                  ? loc.regBirthday
                  : '${birthday!.year}-${birthday!.month.toString().padLeft(2, '0')}-${birthday!.day.toString().padLeft(2, '0')}',
            ),
          ),
          const SizedBox(height: 12),
          TextFormField(
            controller: email,
            decoration: InputDecoration(
              labelText: loc.emailHint,
              border: const OutlineInputBorder(),
            ),
            keyboardType: TextInputType.emailAddress,
            validator: (v) =>
                (v == null || !v.contains('@')) ? loc.emailHint : null,
          ),
          const SizedBox(height: 12),
          TextFormField(
            controller: phone,
            decoration: InputDecoration(
              labelText: loc.uiMobile,
              hintText: loc.ui1Or10Digits,
              border: OutlineInputBorder(),
            ),
            keyboardType: TextInputType.phone,
            validator: (v) {
              final digits = (v ?? '').replaceAll(RegExp(r'\D'), '');
              if (digits.length < 10) return loc.regMobileInvalid;
              return null;
            },
          ),
          const SizedBox(height: 12),
          TextFormField(
            controller: password,
            obscureText: true,
            decoration: InputDecoration(
              labelText: loc.passwordHint,
              border: const OutlineInputBorder(),
            ),
            validator: (v) =>
                (v == null || v.length < 8) ? loc.regPasswordMin : null,
          ),
          const SizedBox(height: 12),
          TextFormField(
            controller: confirm,
            obscureText: true,
            decoration: InputDecoration(
              labelText: loc.confirmPasswordHint,
              border: const OutlineInputBorder(),
            ),
            validator: (v) =>
                (v == null || v != password.text) ? loc.confirmPasswordHint : null,
          ),
          CheckboxListTile(
            value: acceptedTerms,
            onChanged: onTerms,
            controlAffinity: ListTileControlAffinity.leading,
            contentPadding: EdgeInsets.zero,
            title: GestureDetector(
              onTap: onOpenTerms,
              child: Text(loc.termsTitle),
            ),
          ),
        ],
      ),
    );
  }
}

class _ProfileTypeStep extends StatelessWidget {
  const _ProfileTypeStep({required this.onBusiness, required this.onWorker});

  final VoidCallback onBusiness;
  final VoidCallback onWorker;

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          loc.uiHowWillYouUseHrm,
          style: Theme.of(context).textTheme.titleLarge,
        ),
        const SizedBox(height: 16),
        Card(
          child: ListTile(
            leading: const Icon(Icons.business_rounded),
            title: Text(loc.uiBusiness),
            subtitle: Text(loc.uiHireAndManageWorkers),
            onTap: onBusiness,
          ),
        ),
        const SizedBox(height: 8),
        Card(
          child: ListTile(
            leading: const Icon(Icons.badge_rounded),
            title: Text(loc.uiWorker),
            subtitle: Text(loc.uiFindShiftsAndJobs),
            onTap: onWorker,
          ),
        ),
      ],
    );
  }
}

class _BusinessStep extends StatelessWidget {
  const _BusinessStep({
    required this.orgMode,
    required this.orgName,
    required this.orgQuery,
    required this.onMode,
  });

  final String? orgMode;
  final TextEditingController orgName;
  final TextEditingController orgQuery;
  final ValueChanged<String> onMode;

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(loc.profileOrganization, style: Theme.of(context).textTheme.titleLarge),
        SizedBox(height: 12),
        SegmentedButton<String>(
          segments: [
            ButtonSegment(value: 'new', label: Text(loc.fabLabel)),
            ButtonSegment(value: 'existing', label: Text(loc.uiExisting)),
          ],
          emptySelectionAllowed: true,
          selected: orgMode == null ? <String>{} : {orgMode!},
          onSelectionChanged: (s) {
            if (s.isNotEmpty) onMode(s.first);
          },
        ),
        const SizedBox(height: 16),
        if (orgMode == 'new')
          TextField(
            controller: orgName,
            decoration: InputDecoration(
              labelText: loc.uiOrganizationName,
              border: OutlineInputBorder(),
            ),
          ),
        if (orgMode == 'existing')
          TextField(
            controller: orgQuery,
            decoration: InputDecoration(
              labelText: loc.uiSearchOrganization3Chars,
              border: OutlineInputBorder(),
            ),
          ),
      ],
    );
  }
}

class _WorkerStep extends StatelessWidget {
  const _WorkerStep({
    required this.industries,
    required this.industry,
    required this.jobRole,
    required this.onIndustry,
  });

  final List<String> industries;
  final String? industry;
  final TextEditingController jobRole;
  final ValueChanged<String?> onIndustry;

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(loc.uiIndustryJobRole, style: Theme.of(context).textTheme.titleLarge),
        const SizedBox(height: 8),
        Text(
          loc.uiOptionalYouCanSkipAnd,
          style: Theme.of(context).textTheme.bodyMedium,
        ),
        const SizedBox(height: 16),
        DropdownButtonFormField<String>(
          key: ValueKey(industry ?? 'none'),
          initialValue: industry,
          decoration: InputDecoration(
            labelText: loc.uiIndustry,
            border: OutlineInputBorder(),
          ),
          items: industries
              .map((i) => DropdownMenuItem(value: i, child: Text(i)))
              .toList(),
          onChanged: onIndustry,
        ),
        const SizedBox(height: 12),
        TextField(
          controller: jobRole,
          decoration: InputDecoration(
            labelText: loc.uiJobRole,
            border: OutlineInputBorder(),
          ),
        ),
      ],
    );
  }
}
