import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/api/api_config.dart';
import '../../core/api/hrm_api_clients.dart';
import '../../core/i18n/locale_catalog.dart';
import '../../core/l10n/app_localizations.dart';
import '../../core/security/profile_store.dart';
import '../../core/state/app_state.dart';
import '../../core/widgets/language_sheet.dart';
import '../staffing/staffing_store.dart';
import '../worker/worker_store.dart';
import 'oauth.dart';

/// Mock login: any input signs in and opens the main shell.
class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _formKey = GlobalKey<FormState>();
  final _email = TextEditingController();
  final _password = TextEditingController();

  @override
  void dispose() {
    _email.dispose();
    _password.dispose();
    super.dispose();
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) return;
    final email = _email.text.trim();
    final session = context.read<SessionNotifier>();
    session.login(email: email);
    context.read<ProfileStore>().bootstrapForUser(
          email: session.email,
          name: session.name,
        );
    // Demo: stamp local tokens for HRM headers; platform OTP JWT when available.
    HrmApiClients.setTokens(
      access: 'demo-access-${email.hashCode}',
      refresh: 'demo-refresh-${email.hashCode}',
    );
    if (ApiConfig.useRemote) {
      // ignore: discarded_futures
      context.read<WorkerStore>().refreshFromApi();
      // ignore: discarded_futures
      context.read<StaffingStore>().refreshFromApi();
    }
    Navigator.of(context).pushNamedAndRemoveUntil('/shell', (_) => false);
  }

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;
    final localeNotifier = context.watch<LocaleNotifier>();
    final uiLang = localeNotifier.tag ??
        Localizations.localeOf(context).languageCode;
    final languageLabel = localeNotifier.tag == null
        ? loc.systemDefault
        : localeOptionLabel(localeNotifier.tag!, uiLang);

    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Align(
                    alignment: AlignmentDirectional.centerEnd,
                    child: TextButton.icon(
                      onPressed: () => showLanguageSheet(context),
                      icon: const Icon(Icons.language),
                      label: Text(languageLabel),
                    ),
                  ),
                  Icon(
                    Icons.lock_rounded,
                    size: 72,
                    color: Theme.of(context).colorScheme.primary,
                  ),
                  const SizedBox(height: 16),
                  Text(
                    loc.loginTitle,
                    style: Theme.of(context).textTheme.headlineSmall,
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    loc.loginSubtitle,
                    style: Theme.of(context).textTheme.bodyMedium,
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 12),
                  TextButton(
                    onPressed: () =>
                        Navigator.of(context).pushNamed('/auth/otp'),
                    child: Text(loc.uiSignInWithOtpPhone),
                  ),
                  const SizedBox(height: 20),
                  TextFormField(
                    controller: _email,
                    decoration: InputDecoration(
                      labelText: loc.emailHint,
                      prefixIcon: const Icon(Icons.email_rounded),
                      border: const OutlineInputBorder(),
                    ),
                    keyboardType: TextInputType.emailAddress,
                    validator: (v) =>
                        (v == null || !v.contains('@')) ? loc.emailHint : null,
                  ),
                  const SizedBox(height: 16),
                  TextFormField(
                    controller: _password,
                    obscureText: true,
                    decoration: InputDecoration(
                      labelText: loc.passwordHint,
                      prefixIcon: const Icon(Icons.lock_rounded),
                      border: const OutlineInputBorder(),
                    ),
                    validator: (v) =>
                        (v == null || v.isEmpty) ? loc.passwordHint : null,
                  ),
                  Align(
                    alignment: AlignmentDirectional.centerEnd,
                    child: TextButton(
                      onPressed: () => Navigator.of(context).pushNamed('/forgot'),
                      child: Text(loc.forgotPassword),
                    ),
                  ),
                  const SizedBox(height: 8),
                  FilledButton(
                    onPressed: _submit,
                    child: Text(loc.signIn),
                  ),
                  const SizedBox(height: 20),
                  Row(
                    children: [
                      const Expanded(child: Divider()),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 8),
                        child: Text(
                          loc.uiOrContinueWith,
                          style: Theme.of(context).textTheme.bodySmall,
                        ),
                      ),
                      const Expanded(child: Divider()),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    alignment: WrapAlignment.center,
                    children: [
                      for (final provider in oauthProviders)
                        OutlinedButton(
                          onPressed: () async {
                            final ok = await launchOauth(provider);
                            if (!ok && context.mounted) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text(
                                    loc.oauthCouldNotOpen(provider),
                                  ),
                                ),
                              );
                            }
                          },
                          child: Text(
                            provider[0].toUpperCase() + provider.substring(1),
                          ),
                        ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(loc.noAccountPrompt),
                      TextButton(
                        onPressed: () =>
                            Navigator.of(context).pushNamed('/register'),
                        child: Text(loc.createOne),
                      ),
                    ],
                  ),
                  Text(
                    loc.mockNotice,
                    style: Theme.of(context).textTheme.bodySmall,
                    textAlign: TextAlign.center,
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
