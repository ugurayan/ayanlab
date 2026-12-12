import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/api/api_config.dart';
import '../../core/api/hrm_api_clients.dart';
import '../../core/security/profile_store.dart';
import '../../core/state/app_state.dart';
import '../staffing/staffing_store.dart';
import '../staffing/staffing_theme.dart';
import 'worker_store.dart';
import 'package:ayanlab_hrm_mobile/core/l10n/app_localizations.dart';

/// OTP login UI (FR-AUTH-001..002). Mock verify — platform OTP later.
class OtpLoginPage extends StatefulWidget {
  const OtpLoginPage({super.key});

  @override
  State<OtpLoginPage> createState() => _OtpLoginPageState();
}

class _OtpLoginPageState extends State<OtpLoginPage> {
  final _phone = TextEditingController();
  final _code = TextEditingController();
  var _sent = false;
  var _busy = false;
  String? _error;

  @override
  void dispose() {
    _phone.dispose();
    _code.dispose();
    super.dispose();
  }

  Future<void> _request() async {
    final loc = AppLocalizations.of(context)!;
    setState(() {
      _busy = true;
      _error = null;
    });
    await Future<void>.delayed(const Duration(milliseconds: 400));
    if (!mounted) return;
    setState(() {
      _busy = false;
      _sent = true;
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(loc.uiMockOtpSentUse123456)),
    );
  }

  Future<void> _verify() async {
    setState(() {
      _busy = true;
      _error = null;
    });
    await Future<void>.delayed(const Duration(milliseconds: 400));
    if (!mounted) return;
    if (_code.text.trim() != '123456') {
      setState(() {
        _busy = false;
        _error = AppLocalizations.of(context)!.otpInvalidCode;
      });
      return;
    }
    final session = context.read<SessionNotifier>();
    final email =
        '${_phone.text.trim().isEmpty ? 'worker' : _phone.text.trim()}@mock.local';
    session.login(email: email);
    context.read<ProfileStore>().bootstrapForUser(
          email: session.email,
          name: session.name,
        );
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
    if (!mounted) return;
    Navigator.of(context).pushNamedAndRemoveUntil('/shell', (_) => false);
  }

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;
    return Scaffold(
      backgroundColor: S.bg(context),
      appBar: AppBar(
        title: Text(loc.uiSignInWithOtp, style: S.title(context)),
        backgroundColor: S.bg(context),
        foregroundColor: S.ink(context),
        elevation: 0,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(
            loc.uiEnterYourPhoneNumberWe,
            style: S.caption(context),
          ),
          const SizedBox(height: 16),
          TextField(
            controller: _phone,
            keyboardType: TextInputType.phone,
            decoration: staffField(context, hint: '+1 …'),
          ),
          const SizedBox(height: 12),
          if (_sent) ...[
            TextField(
              controller: _code,
              keyboardType: TextInputType.number,
              maxLength: 6,
              decoration: staffField(context, hint: AppLocalizations.of(context)!.otpCodeHint),
            ),
            const SizedBox(height: 8),
          ],
          if (_error != null)
            Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: Text(_error!, style: TextStyle(color: S.danger)),
            ),
          FilledButton(
            onPressed: _busy
                ? null
                : (_sent ? _verify : _request),
            style: FilledButton.styleFrom(
              backgroundColor: const Color(0xFF0037B0),
              minimumSize: const Size.fromHeight(48),
            ),
            child: Text(_sent ? loc.uiVerifyContinue : loc.uiSendCode),
          ),
        ],
      ),
    );
  }
}
