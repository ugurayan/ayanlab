import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../core/i18n/l10n_context.dart';
import 'auth_validation.dart';
import 'platform_auth.dart';
import 'verify_panel.dart';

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
  AuthSession? _verifying;
  String _verifyEmail = '';
  String _verifyPhone = '';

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
                if (_verifying != null)
                  VerifyPanel(
                    auth: widget.auth,
                    session: _verifying!,
                    email: _verifyEmail,
                    phone: _verifyPhone,
                    onDone: () => widget.onSignedIn(_verifying!),
                  )
                else
                switch (_mode) {
                  AuthMode.login => _LoginForm(busy: _busy, onSubmit: (e, p) => _run(() async {
                      await widget.onSignedIn(await widget.auth.login(e, p));
                    }), onGo: _go),
                  AuthMode.signup => _SignupForm(auth: widget.auth, busy: _busy, onSubmit: (input) => _run(() async {
                      final session = await widget.auth.signup(
                        email: input.email,
                        password: input.password,
                        firstName: input.firstName,
                        lastName: input.lastName,
                        phone: input.phone,
                      );
                      if (session != null) {
                        // Yeni hesap: e-posta ve telefon doğrulanmadan uygulamaya girilmez.
                        setState(() {
                          _verifying = session;
                          _verifyEmail = input.email;
                          _verifyPhone = input.phone;
                        });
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
    final email = _email.text;
    final valid = isValidEmail(email) && _password.text.isNotEmpty;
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
          onChanged: (_) => setState(() {}),
          decoration: InputDecoration(
            labelText: l.loginEmail,
            border: const OutlineInputBorder(),
            errorText: email.isNotEmpty && !isValidEmail(email) ? l.authEmailInvalid : null,
          ),
        ),
        const SizedBox(height: 12),
        TextField(
          controller: _password,
          obscureText: true,
          autofillHints: const [AutofillHints.password],
          onChanged: (_) => setState(() {}),
          onSubmitted: (_) {
            if (valid && !widget.busy) widget.onSubmit(_email.text.trim(), _password.text);
          },
          decoration: InputDecoration(labelText: l.loginPassword, border: const OutlineInputBorder()),
        ),
        const SizedBox(height: 20),
        FilledButton(
          onPressed: widget.busy || !valid ? null : () => widget.onSubmit(_email.text.trim(), _password.text),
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
  const _SignupForm({required this.auth, required this.busy, required this.onSubmit, required this.onGo});
  final PlatformAuth auth;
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
  final _emailFocus = FocusNode();
  final _phoneFocus = FocusNode();
  // Son kontrol edilen değer ve sonucu. Değer değişirse yeniden kontrol gerekir.
  String? _emailChecked;
  bool _emailTaken = false;
  String? _mobileChecked;
  bool _mobileTaken = false;
  // Kontrol isteği başarısız olduysa alanın altında söylenir; buton açılmaz.
  String? _emailFailedFor;
  String? _mobileFailedFor;

  @override
  void initState() {
    super.initState();
    _emailFocus.addListener(() {
      if (!_emailFocus.hasFocus) _checkEmail();
    });
    _phoneFocus.addListener(() {
      if (!_phoneFocus.hasFocus) _checkMobile();
    });
  }

  @override
  void dispose() {
    for (final c in [_first, _last, _email, _phone, _password, _confirm]) {
      c.dispose();
    }
    _emailFocus.dispose();
    _phoneFocus.dispose();
    super.dispose();
  }

  Future<void> _checkEmail() async {
    final value = _email.text.trim();
    if (!isValidEmail(value)) return;
    try {
      final r = await widget.auth.checkAvailability(email: value);
      if (!mounted || _email.text.trim() != value) return;
      setState(() {
        _emailChecked = value;
        _emailTaken = r.emailTaken;
        _emailFailedFor = null;
      });
    } catch (_) {
      if (mounted) setState(() => _emailFailedFor = value);
    }
  }

  Future<void> _checkMobile() async {
    final value = phoneDigits(_phone.text);
    if (!isValidUsPhone(value)) return;
    try {
      final r = await widget.auth.checkAvailability(mobile: value);
      if (!mounted || phoneDigits(_phone.text) != value) return;
      setState(() {
        _mobileChecked = value;
        _mobileTaken = r.mobileTaken;
        _mobileFailedFor = null;
      });
    } catch (_) {
      if (mounted) setState(() => _mobileFailedFor = value);
    }
  }

  bool get _emailOk => _emailChecked == _email.text.trim() && !_emailTaken;
  bool get _mobileOk => _mobileChecked == phoneDigits(_phone.text) && !_mobileTaken;

  // Buton yalnızca e-posta ve telefon platformda kontrol edilip boş çıktığında açılır.
  bool get _valid =>
      isValidName(_first.text) &&
      isValidName(_last.text) &&
      isValidEmail(_email.text) &&
      isValidUsPhone(_phone.text) &&
      isStrongPassword(_password.text) &&
      _confirm.text == _password.text &&
      _emailOk &&
      _mobileOk;

  void _submit() {
    if (!_valid) return;
    widget.onSubmit(_SignupInput(
      _first.text.trim(),
      _last.text.trim(),
      _email.text.trim(),
      phoneDigits(_phone.text),
      _password.text,
    ));
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final scheme = Theme.of(context).colorScheme;
    String? nameError(TextEditingController c) => c.text.isNotEmpty && !isValidName(c.text) ? l.authNameShort : null;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(l.authSignupTitle, style: Theme.of(context).textTheme.headlineSmall),
        const SizedBox(height: 4),
        Text(l.authSignupSub),
        const SizedBox(height: 16),
        Row(children: [
          Expanded(child: _field(_first, l.authFirstName, error: nameError(_first), capitalize: true)),
          const SizedBox(width: 12),
          Expanded(child: _field(_last, l.authLastName, error: nameError(_last), capitalize: true)),
        ]),
        const SizedBox(height: 12),
        _field(
          _email,
          l.loginEmail,
          keyboard: TextInputType.emailAddress,
          focus: _emailFocus,
          error: _email.text.isNotEmpty && !isValidEmail(_email.text)
              ? l.authEmailInvalid
              : (_emailChecked == _email.text.trim() && _emailTaken
                  ? l.authEmailTaken
                  : (_emailFailedFor == _email.text.trim() ? l.authCheckFailed : null)),
        ),
        const SizedBox(height: 12),
        _field(
          _phone,
          l.authPhone,
          keyboard: TextInputType.phone,
          formatters: const [UsPhoneFormatter()],
          hint: '(555) 555-5555',
          focus: _phoneFocus,
          error: _phone.text.isNotEmpty && !isValidUsPhone(_phone.text)
              ? l.authPhoneInvalid
              : (_mobileChecked == phoneDigits(_phone.text) && _mobileTaken
                  ? l.authMobileTaken
                  : (_mobileFailedFor == phoneDigits(_phone.text) ? l.authCheckFailed : null)),
        ),
        const SizedBox(height: 12),
        _field(
          _password,
          l.loginPassword,
          obscure: true,
          error: _password.text.isNotEmpty && !isStrongPassword(_password.text) ? l.authPasswordRules : null,
        ),
        _PasswordRules(password: _password.text),
        const SizedBox(height: 12),
        _field(
          _confirm,
          l.authConfirmPassword,
          obscure: true,
          error: _confirm.text.isNotEmpty && _confirm.text != _password.text ? l.authPasswordMismatch : null,
        ),
        const SizedBox(height: 20),
        FilledButton(onPressed: widget.busy || !_valid ? null : _submit, child: Text(l.authCreateAccount)),
        TextButton(onPressed: () => widget.onGo(AuthMode.login), child: Text(l.authHaveAccount)),
        if (!_valid) Padding(
          padding: const EdgeInsets.only(top: 4),
          child: Text(l.authPasswordRules, textAlign: TextAlign.center, style: TextStyle(fontSize: 12, color: scheme.onSurfaceVariant)),
        ),
      ],
    );
  }

  Widget _field(
    TextEditingController c,
    String label, {
    bool obscure = false,
    TextInputType? keyboard,
    List<TextInputFormatter>? formatters,
    bool capitalize = false,
    String? hint,
    String? error,
    FocusNode? focus,
  }) =>
      TextField(
        controller: c,
        focusNode: focus,
        obscureText: obscure,
        keyboardType: keyboard,
        inputFormatters: formatters,
        textCapitalization: capitalize ? TextCapitalization.words : TextCapitalization.none,
        onChanged: (_) => setState(() {}),
        decoration: InputDecoration(
          labelText: label,
          hintText: hint,
          errorText: error,
          border: const OutlineInputBorder(),
        ),
      );
}

/// Şifre kuralları: her kural geçince işaretlenir.
class _PasswordRules extends StatelessWidget {
  const _PasswordRules({required this.password});
  final String password;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final scheme = Theme.of(context).colorScheme;
    final r = checkPassword(password);
    final items = <(bool, String)>[
      (r.length, l.authRuleLength),
      (r.upper, l.authRuleUpper),
      (r.lower, l.authRuleLower),
      (r.digit, l.authRuleDigit),
    ];
    return Padding(
      padding: const EdgeInsets.only(top: 8),
      child: Wrap(
        spacing: 12,
        runSpacing: 4,
        children: [
          for (final (ok, text) in items)
            Text(
              '${ok ? '✓' : '○'} $text',
              style: TextStyle(fontSize: 12, color: ok ? Colors.green.shade700 : scheme.onSurfaceVariant),
            ),
        ],
      ),
    );
  }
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
    final who = _who.text.trim();
    final valid = isValidEmail(who) || isValidUsPhone(who);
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
          onChanged: (_) => setState(() {}),
          decoration: InputDecoration(
            labelText: l.authEmailOrPhone,
            border: const OutlineInputBorder(),
            errorText: who.isNotEmpty && !valid ? l.authEmailInvalid : null,
          ),
        ),
        const SizedBox(height: 20),
        FilledButton(
          onPressed: widget.busy || !valid ? null : () => widget.onSubmit(who),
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

  @override
  void dispose() {
    _token.dispose();
    _password.dispose();
    _confirm.dispose();
    super.dispose();
  }

  bool get _valid =>
      _token.text.trim().isNotEmpty && isStrongPassword(_password.text) && _confirm.text == _password.text;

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
        TextField(
          controller: _token,
          onChanged: (_) => setState(() {}),
          decoration: InputDecoration(labelText: l.authResetToken, border: const OutlineInputBorder()),
        ),
        const SizedBox(height: 12),
        TextField(
          controller: _password,
          obscureText: true,
          onChanged: (_) => setState(() {}),
          decoration: InputDecoration(
            labelText: l.authNewPassword,
            border: const OutlineInputBorder(),
            errorText: _password.text.isNotEmpty && !isStrongPassword(_password.text) ? l.authPasswordRules : null,
          ),
        ),
        _PasswordRules(password: _password.text),
        const SizedBox(height: 12),
        TextField(
          controller: _confirm,
          obscureText: true,
          onChanged: (_) => setState(() {}),
          decoration: InputDecoration(
            labelText: l.authConfirmPassword,
            border: const OutlineInputBorder(),
            errorText: _confirm.text.isNotEmpty && _confirm.text != _password.text ? l.authPasswordMismatch : null,
          ),
        ),
        const SizedBox(height: 20),
        FilledButton(
          onPressed: widget.busy || !_valid ? null : () => widget.onSubmit(_token.text.trim(), _password.text),
          child: Text(l.authResetSubmit),
        ),
        TextButton(onPressed: widget.onBack, child: Text(l.authBackToLogin)),
      ],
    );
  }
}
