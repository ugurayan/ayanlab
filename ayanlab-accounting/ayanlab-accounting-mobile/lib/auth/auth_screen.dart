import 'package:flutter/material.dart';

import '../core/i18n/l10n_context.dart';
import 'platform_auth.dart';

enum AuthMode { login, signup, forgot, reset, username }

/// Giriş, kayıt, şifre sıfırlama ve kullanıcı adı hatırlatma. Web ekranlarıyla aynı akış.
class AuthScreen extends StatefulWidget {
  const AuthScreen({super.key, required this.auth, required this.onSignedIn});

  final PlatformAuth auth;
  final Future<void> Function(AuthSession session) onSignedIn;

  @override
  State<AuthScreen> createState() => _AuthScreenState();
}

class _AuthScreenState extends State<AuthScreen> {
  AuthMode _mode = AuthMode.login;
  String? _error;
  String? _notice;
  bool _busy = false;

  void _go(AuthMode m, {String? notice}) => setState(() {
        _mode = m;
        _error = null;
        _notice = notice;
      });

  Future<void> _run(Future<void> Function() action) async {
    final l = context.l10n;
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      await action();
    } on AuthException catch (e) {
      setState(() => _error = e.message);
    } catch (_) {
      setState(() => _error = l.commonUnexpectedError);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    return Scaffold(
      appBar: AppBar(title: Text(l.appName)),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 420),
            child: ListView(
              padding: const EdgeInsets.all(24),
              shrinkWrap: true,
              children: [
                if (_notice != null) _Banner(text: _notice!, error: false),
                if (_error != null) _Banner(text: _error!, error: true),
                switch (_mode) {
                  AuthMode.login => _LoginForm(busy: _busy, onSubmit: (e, p) => _run(() async {
                      await widget.onSignedIn(await widget.auth.login(e, p));
                    }), onGo: _go),
                  AuthMode.signup => _SignupForm(busy: _busy, onSubmit: (input) => _run(() async {
                      final session = await widget.auth.signup(
                        email: input.email,
                        password: input.password,
                        firstName: input.firstName,
                        lastName: input.lastName,
                        phone: input.phone,
                      );
                      if (session != null) {
                        await widget.onSignedIn(session);
                      } else {
                        _go(AuthMode.login, notice: l.authSignupDone);
                      }
                    }), onGo: _go),
                  AuthMode.forgot => _WhoForm(
                      title: l.authForgotTitle,
                      sub: l.authForgotSub,
                      submit: l.authSendLink,
                      busy: _busy,
                      onSubmit: (who) => _run(() async {
                        await widget.auth.requestPasswordReset(who);
                        _go(AuthMode.reset, notice: l.authSentGeneric);
                      }),
                      onBack: () => _go(AuthMode.login),
                    ),
                  AuthMode.reset => _ResetForm(busy: _busy, onSubmit: (token, password) => _run(() async {
                      await widget.auth.resetPassword(token, password);
                      _go(AuthMode.login, notice: l.authResetDone);
                    }), onBack: () => _go(AuthMode.login)),
                  AuthMode.username => _WhoForm(
                      title: l.authUsernameTitle,
                      sub: l.authUsernameSub,
                      submit: l.authUsernameSubmit,
                      busy: _busy,
                      onSubmit: (who) => _run(() async {
                        await widget.auth.requestUsernameReminder(who);
                        _go(AuthMode.login, notice: l.authUsernameSent);
                      }),
                      onBack: () => _go(AuthMode.login),
                    ),
                },
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _Banner extends StatelessWidget {
  const _Banner({required this.text, required this.error});
  final String text;
  final bool error;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Semantics(
      liveRegion: true,
      child: Container(
        margin: const EdgeInsets.only(bottom: 16),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: error ? scheme.errorContainer : scheme.primaryContainer,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Text(text, style: TextStyle(color: error ? scheme.onErrorContainer : scheme.onPrimaryContainer)),
      ),
    );
  }
}

class _LoginForm extends StatefulWidget {
  const _LoginForm({required this.busy, required this.onSubmit, required this.onGo});
  final bool busy;
  final void Function(String email, String password) onSubmit;
  final void Function(AuthMode, {String? notice}) onGo;

  @override
  State<_LoginForm> createState() => _LoginFormState();
}

class _LoginFormState extends State<_LoginForm> {
  final _email = TextEditingController();
  final _password = TextEditingController();

  @override
  void dispose() {
    _email.dispose();
    _password.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(l.loginTitle, style: Theme.of(context).textTheme.headlineSmall),
        const SizedBox(height: 4),
        Text(l.loginSubtitle),
        const SizedBox(height: 20),
        TextField(
          controller: _email,
          keyboardType: TextInputType.emailAddress,
          autofillHints: const [AutofillHints.username, AutofillHints.email],
          decoration: InputDecoration(labelText: l.loginEmail, border: const OutlineInputBorder()),
        ),
        const SizedBox(height: 12),
        TextField(
          controller: _password,
          obscureText: true,
          autofillHints: const [AutofillHints.password],
          onSubmitted: (_) => widget.onSubmit(_email.text.trim(), _password.text),
          decoration: InputDecoration(labelText: l.loginPassword, border: const OutlineInputBorder()),
        ),
        const SizedBox(height: 20),
        FilledButton(
          onPressed: widget.busy ? null : () => widget.onSubmit(_email.text.trim(), _password.text),
          child: Text(widget.busy ? l.loginSigningIn : l.loginSubmit),
        ),
        const SizedBox(height: 12),
        Wrap(
          alignment: WrapAlignment.center,
          spacing: 8,
          children: [
            TextButton(onPressed: () => widget.onGo(AuthMode.signup), child: Text(l.authCreateAccount)),
            TextButton(onPressed: () => widget.onGo(AuthMode.forgot), child: Text(l.authForgotPassword)),
            TextButton(onPressed: () => widget.onGo(AuthMode.username), child: Text(l.authForgotUsername)),
          ],
        ),
      ],
    );
  }
}

class _SignupInput {
  const _SignupInput(this.firstName, this.lastName, this.email, this.phone, this.password);
  final String firstName;
  final String lastName;
  final String email;
  final String phone;
  final String password;
}

class _SignupForm extends StatefulWidget {
  const _SignupForm({required this.busy, required this.onSubmit, required this.onGo});
  final bool busy;
  final void Function(_SignupInput input) onSubmit;
  final void Function(AuthMode, {String? notice}) onGo;

  @override
  State<_SignupForm> createState() => _SignupFormState();
}

class _SignupFormState extends State<_SignupForm> {
  final _first = TextEditingController();
  final _last = TextEditingController();
  final _email = TextEditingController();
  final _phone = TextEditingController();
  final _password = TextEditingController();
  final _confirm = TextEditingController();
  String? _local;

  @override
  void dispose() {
    for (final c in [_first, _last, _email, _phone, _password, _confirm]) {
      c.dispose();
    }
    super.dispose();
  }

  void _submit() {
    final l = context.l10n;
    if (_password.text.length < 8) {
      setState(() => _local = l.authPasswordShort);
      return;
    }
    if (_password.text != _confirm.text) {
      setState(() => _local = l.authPasswordMismatch);
      return;
    }
    setState(() => _local = null);
    widget.onSubmit(_SignupInput(_first.text.trim(), _last.text.trim(), _email.text.trim(), _phone.text.trim(), _password.text));
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(l.authSignupTitle, style: Theme.of(context).textTheme.headlineSmall),
        const SizedBox(height: 4),
        Text(l.authSignupSub),
        const SizedBox(height: 16),
        if (_local != null) Padding(padding: const EdgeInsets.only(bottom: 12), child: Text(_local!, style: TextStyle(color: Theme.of(context).colorScheme.error))),
        Row(children: [
          Expanded(child: _field(_first, l.authFirstName)),
          const SizedBox(width: 12),
          Expanded(child: _field(_last, l.authLastName)),
        ]),
        const SizedBox(height: 12),
        _field(_email, l.loginEmail, keyboard: TextInputType.emailAddress),
        const SizedBox(height: 12),
        _field(_phone, l.authPhone, keyboard: TextInputType.phone),
        const SizedBox(height: 12),
        _field(_password, l.loginPassword, obscure: true),
        const SizedBox(height: 12),
        _field(_confirm, l.authConfirmPassword, obscure: true),
        const SizedBox(height: 20),
        FilledButton(onPressed: widget.busy ? null : _submit, child: Text(l.authCreateAccount)),
        TextButton(onPressed: () => widget.onGo(AuthMode.login), child: Text(l.authHaveAccount)),
      ],
    );
  }

  Widget _field(TextEditingController c, String label, {bool obscure = false, TextInputType? keyboard}) => TextField(
        controller: c,
        obscureText: obscure,
        keyboardType: keyboard,
        decoration: InputDecoration(labelText: label, border: const OutlineInputBorder()),
      );
}

class _WhoForm extends StatefulWidget {
  const _WhoForm({required this.title, required this.sub, required this.submit, required this.busy, required this.onSubmit, required this.onBack});
  final String title;
  final String sub;
  final String submit;
  final bool busy;
  final void Function(String who) onSubmit;
  final VoidCallback onBack;

  @override
  State<_WhoForm> createState() => _WhoFormState();
}

class _WhoFormState extends State<_WhoForm> {
  final _who = TextEditingController();

  @override
  void dispose() {
    _who.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(widget.title, style: Theme.of(context).textTheme.headlineSmall),
        const SizedBox(height: 4),
        Text(widget.sub),
        const SizedBox(height: 16),
        TextField(
          controller: _who,
          keyboardType: TextInputType.emailAddress,
          decoration: InputDecoration(labelText: l.authEmailOrPhone, border: const OutlineInputBorder()),
        ),
        const SizedBox(height: 20),
        FilledButton(
          onPressed: widget.busy ? null : () => widget.onSubmit(_who.text.trim()),
          child: Text(widget.submit),
        ),
        TextButton(onPressed: widget.onBack, child: Text(l.authBackToLogin)),
      ],
    );
  }
}

class _ResetForm extends StatefulWidget {
  const _ResetForm({required this.busy, required this.onSubmit, required this.onBack});
  final bool busy;
  final void Function(String token, String password) onSubmit;
  final VoidCallback onBack;

  @override
  State<_ResetForm> createState() => _ResetFormState();
}

class _ResetFormState extends State<_ResetForm> {
  final _token = TextEditingController();
  final _password = TextEditingController();
  final _confirm = TextEditingController();
  String? _local;

  @override
  void dispose() {
    _token.dispose();
    _password.dispose();
    _confirm.dispose();
    super.dispose();
  }

  void _submit() {
    final l = context.l10n;
    if (_password.text.length < 8) return setState(() => _local = l.authPasswordShort);
    if (_password.text != _confirm.text) return setState(() => _local = l.authPasswordMismatch);
    setState(() => _local = null);
    widget.onSubmit(_token.text.trim(), _password.text);
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(l.authResetTitle, style: Theme.of(context).textTheme.headlineSmall),
        const SizedBox(height: 4),
        Text(l.authResetSub),
        const SizedBox(height: 16),
        if (_local != null) Padding(padding: const EdgeInsets.only(bottom: 12), child: Text(_local!, style: TextStyle(color: Theme.of(context).colorScheme.error))),
        TextField(controller: _token, decoration: InputDecoration(labelText: l.authResetToken, border: const OutlineInputBorder())),
        const SizedBox(height: 12),
        TextField(controller: _password, obscureText: true, decoration: InputDecoration(labelText: l.authNewPassword, border: const OutlineInputBorder())),
        const SizedBox(height: 12),
        TextField(controller: _confirm, obscureText: true, decoration: InputDecoration(labelText: l.authConfirmPassword, border: const OutlineInputBorder())),
        const SizedBox(height: 20),
        FilledButton(onPressed: widget.busy ? null : _submit, child: Text(l.authResetSubmit)),
        TextButton(onPressed: widget.onBack, child: Text(l.authBackToLogin)),
      ],
    );
  }
}
