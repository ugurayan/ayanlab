import 'package:flutter/material.dart';

import '../api/accounting_api.dart';
import '../core/i18n/l10n_context.dart';
import '../core/i18n/locale_notifier.dart';
import '../screens/home_shell.dart';
import 'auth_screen.dart';
import 'permissions.dart';
import 'platform_auth.dart';

/// Oturum yoksa giriş; varsa izinleri yükler: izin yoksa bekleme ekranı, varsa ana kabuk.
class AuthGate extends StatefulWidget {
  const AuthGate({super.key, required this.store, required this.auth, required this.api, required this.locale});

  final SessionStore store;
  final PlatformAuth auth;
  final AccountingApi api;
  final LocaleNotifier locale;

  @override
  State<AuthGate> createState() => _AuthGateState();
}

class _AuthGateState extends State<AuthGate> {
  List<String>? _grants;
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
        _failed = false;
      });
    }
  }

  Future<void> _loadGrants() async {
    setState(() => _failed = false);
    try {
      final grants = await widget.api.authPermissions();
      if (mounted) setState(() => _grants = grants);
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
            child: Column(mainAxisSize: MainAxisSize.min, children: [
              Text(context.l10n.commonUnexpectedError, textAlign: TextAlign.center),
              const SizedBox(height: 12),
              FilledButton(onPressed: _loadGrants, child: const Text('↻')),
              TextButton(onPressed: _signOut, child: Text(context.l10n.navLogout)),
            ]),
          ),
        ),
      );
    }
    final grants = _grants;
    if (grants == null) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }
    if (grants.isEmpty) {
      return _PendingAccess(onSignOut: _signOut);
    }
    return HomeShell(
      api: widget.api,
      locale: widget.locale,
      can: (p) => canPermission(grants, p),
      onSignOut: _signOut,
    );
  }
}

/// Oturum açıldı ama hiçbir rol atanmadı: kullanıcı yöneticisinden erişim istemeli.
class _PendingAccess extends StatelessWidget {
  const _PendingAccess({required this.onSignOut});
  final VoidCallback onSignOut;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(mainAxisSize: MainAxisSize.min, children: [
              Icon(Icons.hourglass_empty, size: 48, color: Theme.of(context).colorScheme.primary),
              const SizedBox(height: 16),
              Text(l.authPendingAccess, textAlign: TextAlign.center),
              const SizedBox(height: 16),
              OutlinedButton(onPressed: onSignOut, child: Text(l.navLogout)),
            ]),
          ),
        ),
      ),
    );
  }
}
