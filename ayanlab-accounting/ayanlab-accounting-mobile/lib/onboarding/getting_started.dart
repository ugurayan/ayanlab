import 'dart:async';

import 'package:flutter/material.dart';

import '../auth/platform_auth.dart';
import '../auth/verify_channel_page.dart';
import '../core/i18n/l10n_context.dart';
import 'company_wizard.dart';
import 'onboarding_models.dart';

enum _Page { home, company, documents, verifyEmail, verifyMobile, profile }

/// Shown until the email and mobile are verified and the organisation is approved (access granted).
/// The menu lists every workspace page; those not open yet are listed but disabled.
class GettingStartedScreen extends StatefulWidget {
  const GettingStartedScreen({
    super.key,
    required this.auth,
    required this.session,
    required this.onChanged,
    required this.onSignOut,
  });

  final PlatformAuth auth;
  final AuthSession session;

  /// Asks the gate to re-check access; called after a verification or a profile save.
  final Future<void> Function() onChanged;
  final VoidCallback onSignOut;

  @override
  State<GettingStartedScreen> createState() => _GettingStartedScreenState();
}

class _GettingStartedScreenState extends State<GettingStartedScreen> {
  _Page _page = _Page.home;
  MeInfo? _me;
  List<OrgStatus>? _statuses;
  String? _error;
  Timer? _poll;

  @override
  void initState() {
    super.initState();
    _load();
    _poll = Timer.periodic(const Duration(seconds: 20), (_) => _load());
  }

  @override
  void dispose() {
    _poll?.cancel();
    super.dispose();
  }

  Future<void> _load() async {
    try {
      final me = await widget.auth.me(widget.session);
      final statuses = await widget.auth.orgStatuses(widget.session);
      if (!mounted) return;
      setState(() {
        _me = me;
        _statuses = statuses;
        _error = null;
      });
    } catch (e) {
      if (mounted) setState(() => _error = e.toString());
    }
  }

  /// Something changed that may open the workspace: refresh here and let the gate re-check.
  Future<void> _changed() async {
    await _load();
    await widget.onChanged();
  }

  void _go(_Page p) {
    setState(() => _page = p);
    Navigator.of(context).maybePop();
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final me = _me;
    final statuses = _statuses;
    return Scaffold(
      appBar: AppBar(
        title: Text(_title(l)),
        actions: [
          IconButton(
            tooltip: l.navLogout,
            icon: const Icon(Icons.logout),
            onPressed: widget.onSignOut,
          ),
        ],
      ),
      drawer: Drawer(
        child: SafeArea(
          child: ListView(
            children: [
              DrawerHeader(
                margin: EdgeInsets.zero,
                decoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.primaryContainer,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Text(
                      l.appName,
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                    Text(
                      l.appTagline,
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                  ],
                ),
              ),
              for (final (p, label, icon) in [
                (_Page.home, l.gsNavHome, Icons.flag_outlined),
                (_Page.company, l.gsNavCompany, Icons.apartment_outlined),
                (_Page.documents, l.gsNavDocuments, Icons.folder_open_outlined),
                (
                  _Page.verifyEmail,
                  l.gsNavVerifyEmail,
                  Icons.mark_email_read_outlined,
                ),
                (
                  _Page.verifyMobile,
                  l.gsNavVerifyMobile,
                  Icons.phone_iphone_outlined,
                ),
                (_Page.profile, l.gsNavProfile, Icons.person_outline),
              ])
                ListTile(
                  leading: Icon(icon),
                  title: Text(label),
                  selected: _page == p,
                  onTap: () => _go(p),
                ),
              const Divider(),
              for (final label in _lockedTitles(l))
                ListTile(
                  enabled: false,
                  leading: const Icon(Icons.lock_outline),
                  title: Text(label),
                  subtitle: Text(
                    l.gsLockedHint,
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                ),
            ],
          ),
        ),
      ),
      body: _error != null
          ? Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Text(_error!, textAlign: TextAlign.center),
              ),
            )
          : me == null || statuses == null
          ? const Center(child: CircularProgressIndicator())
          : switch (_page) {
              _Page.home => _HomePage(me: me, statuses: statuses, go: _go),
              _Page.company => CompanyWizard(
                auth: widget.auth,
                session: widget.session,
                onSaved: () {
                  _changed();
                  _go(_Page.documents);
                },
              ),
              _Page.documents => _DocumentsPage(
                auth: widget.auth,
                session: widget.session,
                statuses: statuses,
                onChanged: _changed,
              ),
              _Page.verifyEmail => VerifyChannelPage(
                auth: widget.auth,
                session: widget.session,
                channel: 'email',
                label: l.gsVerifyEmailLabel,
                sub: l.gsVerifyEmailSub,
                target: me.email,
                onVerified: _changed,
              ),
              _Page.verifyMobile => VerifyChannelPage(
                auth: widget.auth,
                session: widget.session,
                channel: 'sms',
                label: l.gsVerifyMobileLabel,
                sub: l.gsVerifyMobileSub,
                onVerified: _changed,
              ),
              _Page.profile => _ProfilePage(me: me, statuses: statuses),
            },
    );
  }

  String _title(dynamic l) => switch (_page) {
    _Page.home => l.gsNavHome,
    _Page.company => l.gsNavCompany,
    _Page.documents => l.gsNavDocuments,
    _Page.verifyEmail => l.gsNavVerifyEmail,
    _Page.verifyMobile => l.gsNavVerifyMobile,
    _Page.profile => l.gsNavProfile,
  };

  List<String> _lockedTitles(dynamic l) => [
    l.navDashboard,
    l.navInvoices,
    l.navQuotes,
    l.navCustomers,
    l.navProducts,
    l.navCash,
    l.navTemplates,
    l.navReportsHub,
    l.navReports,
    l.navSettings,
    l.navSuppliers,
    l.navEmployees,
    l.navExpenses,
    l.navChecks,
    l.navCashBankReport,
    l.navCashFlow,
    l.navStockCount,
  ];
}

class _HomePage extends StatelessWidget {
  const _HomePage({required this.me, required this.statuses, required this.go});
  final MeInfo me;
  final List<OrgStatus> statuses;
  final void Function(_Page) go;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final profileSaved = statuses.any((s) => s.profileComplete);
    final docsReady =
        statuses.isNotEmpty &&
        statuses.every((s) => s.missingDocuments.isEmpty);
    final approved = statuses.any((s) => s.accessAllowed);
    final steps = <({bool done, String label, _Page page})>[
      (done: me.emailVerified, label: l.gsCheckEmail, page: _Page.verifyEmail),
      (
        done: me.mobileVerified,
        label: l.gsCheckMobile,
        page: _Page.verifyMobile,
      ),
      (done: profileSaved, label: l.gsCheckCompany, page: _Page.company),
      (done: docsReady, label: l.gsCheckDocuments, page: _Page.documents),
      (done: approved, label: l.gsCheckApproval, page: _Page.documents),
    ];
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        Text(
          l.gsHomeTitle(me.firstName ?? me.email),
          style: Theme.of(context).textTheme.titleLarge,
        ),
        const SizedBox(height: 4),
        Text(l.gsHomeSub, style: Theme.of(context).textTheme.bodySmall),
        const SizedBox(height: 16),
        for (final s in steps)
          Card(
            child: ListTile(
              leading: CircleAvatar(
                radius: 14,
                backgroundColor: s.done ? Colors.green : null,
                child: s.done
                    ? const Icon(Icons.check, size: 16, color: Colors.white)
                    : null,
              ),
              title: Text(s.label),
              trailing: s.done
                  ? null
                  : TextButton(
                      onPressed: () => go(s.page),
                      child: Text(l.gsOpen),
                    ),
            ),
          ),
        const SizedBox(height: 12),
        Text(
          approved ? l.gsHomeOpening : l.gsHomeWaiting,
          style: Theme.of(context).textTheme.bodyMedium,
        ),
      ],
    );
  }
}

class _DocumentsPage extends StatefulWidget {
  const _DocumentsPage({
    required this.auth,
    required this.session,
    required this.statuses,
    required this.onChanged,
  });
  final PlatformAuth auth;
  final AuthSession session;
  final List<OrgStatus> statuses;
  final Future<void> Function() onChanged;

  @override
  State<_DocumentsPage> createState() => _DocumentsPageState();
}

class _DocumentsPageState extends State<_DocumentsPage> {
  List<DocRequirement>? _requirements;
  bool _busy = false;
  String? _error;

  @override
  void initState() {
    super.initState();
    widget.auth
        .documentRequirements(widget.session)
        .then((r) {
          if (mounted) setState(() => _requirements = r);
        })
        .catchError((Object e) {
          if (mounted) setState(() => _error = e.toString());
        });
  }

  Future<void> _submit(String orgId) async {
    final l = context.l10n;
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      await widget.auth.submitOrganization(widget.session, orgId);
      await widget.onChanged();
    } catch (e) {
      if (mounted) {
        setState(
          () =>
              _error = e is AuthException ? e.message : l.commonUnexpectedError,
        );
      }
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final requirements = _requirements;
    final status = widget.statuses.isEmpty ? null : widget.statuses.first;
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        Text(l.gsDocumentsTitle, style: Theme.of(context).textTheme.titleLarge),
        const SizedBox(height: 4),
        Text(l.gsDocumentsSub, style: Theme.of(context).textTheme.bodySmall),
        const SizedBox(height: 12),
        if (status == null) Text(l.gsDocumentsNeedCompany),
        if (requirements != null && status != null)
          for (final r in requirements)
            Card(
              child: ListTile(
                leading: Icon(
                  status.missingDocuments.contains(r.key)
                      ? Icons.radio_button_unchecked
                      : Icons.check_circle,
                  color: status.missingDocuments.contains(r.key)
                      ? null
                      : Colors.green,
                ),
                title: Text(r.label),
                subtitle: Text(r.required ? l.gsDocRequired : l.gsDocOptional),
              ),
            ),
        if (status != null) ...[
          const SizedBox(height: 8),
          Text(l.gsDocsWebOnly, style: Theme.of(context).textTheme.bodySmall),
          const SizedBox(height: 12),
          FilledButton(
            onPressed:
                _busy ||
                    status.missingDocuments.isNotEmpty ||
                    status.verificationStatus == 'SUBMITTED'
                ? null
                : () => _submit(status.orgId),
            child: Text(l.gsSubmitReview),
          ),
          if (status.verificationStatus != null)
            Padding(
              padding: const EdgeInsets.only(top: 8),
              child: Text(l.gsReviewStatus(status.verificationStatus!)),
            ),
        ],
        if (_error != null)
          Padding(
            padding: const EdgeInsets.only(top: 8),
            child: Text(
              _error!,
              style: TextStyle(color: Theme.of(context).colorScheme.error),
            ),
          ),
      ],
    );
  }
}

class _ProfilePage extends StatelessWidget {
  const _ProfilePage({required this.me, required this.statuses});
  final MeInfo me;
  final List<OrgStatus> statuses;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final name = [
      me.firstName,
      me.lastName,
    ].where((s) => s != null && s.isNotEmpty).join(' ');
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        Text(l.gsProfileTitle, style: Theme.of(context).textTheme.titleLarge),
        const SizedBox(height: 4),
        Text(l.gsProfileSub, style: Theme.of(context).textTheme.bodySmall),
        const SizedBox(height: 12),
        ListTile(
          title: Text(l.gsProfileName),
          subtitle: Text(name.isEmpty ? '—' : name),
        ),
        ListTile(title: Text(l.authEmailLabel), subtitle: Text(me.email)),
        ListTile(
          title: Text(l.gsCheckEmail),
          trailing: Text(me.emailVerified ? l.gsYes : l.gsNo),
        ),
        ListTile(
          title: Text(l.gsCheckMobile),
          trailing: Text(me.mobileVerified ? l.gsYes : l.gsNo),
        ),
        for (final s in statuses)
          ListTile(
            title: Text(l.gsProfileOrg),
            subtitle: Text(s.orgName ?? '—'),
          ),
      ],
    );
  }
}
