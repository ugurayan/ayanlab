import 'package:flutter/material.dart';

import '../api/accounting_api.dart';
import '../core/i18n/locale_notifier.dart';
import '../core/i18n/l10n_context.dart';
import '../onboarding/company_wizard.dart';
import '../onboarding/getting_started.dart';
import '../onboarding/onboarding_models.dart';
import '../onboarding/vertical_steps.dart';
import '../screens/home_shell.dart';
import 'auth_screen.dart';
import 'permissions.dart';
import 'platform_auth.dart';

/// Oturum yoksa giriş. Varsa izinler ve doğrulama durumu yüklenir: e-posta ve telefon doğrulanmamışsa ya da
/// izin yoksa başlangıç ekranı açılır; ikisi de tamamsa ana kabuk.
class AuthGate extends StatefulWidget {
  const AuthGate({
    super.key,
    required this.store,
    required this.auth,
    required this.api,
    required this.locale,
  });

  final SessionStore store;
  final PlatformAuth auth;
  final AccountingApi api;
  final LocaleNotifier locale;

  @override
  State<AuthGate> createState() => _AuthGateState();
}

class _AuthGateState extends State<AuthGate> {
  List<String>? _grants;
  MeInfo? _me;
  bool _failed = false;

  @override
  void initState() {
    super.initState();
    widget.store.addListener(_onStoreChanged);
    if (widget.store.current != null) _loadGrants();
  }

  @override
  void dispose() {
    widget.store.removeListener(_onStoreChanged);
    super.dispose();
  }

  void _onStoreChanged() {
    if (widget.store.current == null && mounted) {
      setState(() {
        _grants = null;
        _me = null;
        _failed = false;
      });
    }
  }

  Future<void> _loadGrants() async {
    setState(() => _failed = false);
    try {
      final grants = await widget.api.authPermissions();
      final session = widget.store.current;
      final me = session == null ? null : await widget.auth.me(session);
      if (mounted) {
        setState(() {
          _grants = grants;
          _me = me;
        });
      }
    } catch (_) {
      if (mounted) setState(() => _failed = true);
    }
  }

  Future<void> _signedIn(AuthSession session) async {
    await widget.store.save(session);
    await _loadGrants();
  }

  Future<void> _signOut() => widget.store.clear();

  @override
  Widget build(BuildContext context) {
    if (widget.store.current == null) {
      return AuthScreen(auth: widget.auth, onSignedIn: _signedIn);
    }
    if (_failed) {
      return Scaffold(
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  context.l10n.commonUnexpectedError,
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 12),
                FilledButton(onPressed: _loadGrants, child: const Text('↻')),
                TextButton(
                  onPressed: _signOut,
                  child: Text(context.l10n.navLogout),
                ),
              ],
            ),
          ),
        ),
      );
    }
    final grants = _grants;
    final me = _me;
    if (grants == null || me == null) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }
    // Right after sign-up: choose or create an organisation, then accept the agreements. The home screen opens after.
    if (!me.agreementsAccepted && !me.operator) {
      return Scaffold(
        appBar: AppBar(
          title: const WizardBrand(),
          actions: [
            TextButton(
              onPressed: _signOut,
              child: Text(context.l10n.navLogout),
            ),
          ],
        ),
        body: CompanyWizard(
          auth: widget.auth,
          session: widget.store.current!,
          signup: true,
          onSaved: _loadGrants,
        ),
      );
    }
    final ready = grants.isNotEmpty && me.emailVerified && me.mobileVerified;
    if (!ready) {
      return GettingStartedScreen(
        auth: widget.auth,
        session: widget.store.current!,
        onChanged: _loadGrants,
        onSignOut: _signOut,
      );
    }
    return HomeShell(
      api: widget.api,
      locale: widget.locale,
      can: (p) => canPermission(grants, p),
      onSignOut: _signOut,
    );
  }
}
