import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../core/i18n/l10n_context.dart';
import 'auth_validation.dart';
import 'platform_auth.dart';

/// Kayıttan sonra e-posta ve telefon doğrulaması. Kodlar platformun e-posta ve SMS servisiyle gönderilir.
class VerifyPanel extends StatefulWidget {
  const VerifyPanel({
    super.key,
    required this.auth,
    required this.session,
    required this.email,
    required this.phone,
    required this.onDone,
  });

  final PlatformAuth auth;
  final AuthSession session;
  final String email;
  final String phone;
  final VoidCallback onDone;

  @override
  State<VerifyPanel> createState() => _VerifyPanelState();
}

class _Channel {
  final code = TextEditingController();
  bool sent = false;
  bool verified = false;
  bool busy = false;
  String? note;
  String? error;

  void dispose() => code.dispose();
}

class _VerifyPanelState extends State<VerifyPanel> {
  final Map<String, _Channel> _ch = {'email': _Channel(), 'sms': _Channel()};

  @override
  void dispose() {
    for (final c in _ch.values) {
      c.dispose();
    }
    super.dispose();
  }

  bool get _bothVerified => _ch['email']!.verified && _ch['sms']!.verified;

  Future<void> _run(String channel, Future<void> Function(_Channel c) action) async {
    final c = _ch[channel]!;
    setState(() {
      c.busy = true;
      c.error = null;
      c.note = null;
    });
    try {
      await action(c);
    } on AuthException catch (e) {
      if (mounted) setState(() => c.error = e.message);
    } catch (_) {
      if (mounted) setState(() => c.error = context.l10n.commonUnexpectedError);
    } finally {
      if (mounted) setState(() => c.busy = false);
    }
  }

  Future<void> _send(String channel) => _run(channel, (c) async {
        final l = context.l10n;
        final sent = await widget.auth.sendVerification(widget.session.accessToken, widget.session.refreshToken, channel);
        if (!mounted) return;
        setState(() {
          c.sent = true;
          c.note = sent ? l.authVerifySent : l.authVerifyNotDelivered;
        });
      });

  Future<void> _confirm(String channel) => _run(channel, (c) async {
        final l = context.l10n;
        final ok = await widget.auth.confirmVerification(widget.session.accessToken, widget.session.refreshToken, channel, c.code.text.trim());
        if (!mounted) return;
        setState(() {
          if (ok) {
            c.verified = true;
            c.code.clear();
            c.note = null;
          } else {
            c.error = l.authVerifyWrongCode;
          }
        });
      });

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final rows = [
      ('email', l.authVerifyEmailLabel, widget.email, l.authVerifySendEmail),
      ('sms', l.authVerifySmsLabel, formatUsPhone(widget.phone), l.authVerifySendSms),
    ];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(l.authVerifyTitle, style: Theme.of(context).textTheme.headlineSmall),
        const SizedBox(height: 4),
        Text(l.authVerifySub),
        const SizedBox(height: 16),
        for (final (channel, label, target, sendLabel) in rows) ...[
          _row(channel, label, target, sendLabel),
          const SizedBox(height: 12),
        ],
        if (!_bothVerified) Text(l.authVerifyNeedBoth, style: Theme.of(context).textTheme.bodySmall),
        const SizedBox(height: 12),
        FilledButton(
          onPressed: _bothVerified ? widget.onDone : null,
          child: Text(l.authVerifyContinue),
        ),
      ],
    );
  }

  Widget _row(String channel, String label, String target, String sendLabel) {
    final l = context.l10n;
    final c = _ch[channel]!;
    final scheme = Theme.of(context).colorScheme;
    return DecoratedBox(
      decoration: BoxDecoration(
        border: Border.all(color: scheme.outlineVariant),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(children: [
              Expanded(child: Text('$label: $target')),
              if (c.verified) Text('✓ ${l.authVerifyDone}', style: TextStyle(color: Colors.green.shade700, fontWeight: FontWeight.w600)),
            ]),
            if (!c.verified) ...[
              const SizedBox(height: 8),
              OutlinedButton(
                onPressed: c.busy ? null : () => _send(channel),
                child: Text(c.sent ? l.authVerifyResend : sendLabel),
              ),
              if (c.note != null) Padding(padding: const EdgeInsets.only(top: 6), child: Text(c.note!)),
              if (c.sent) ...[
                const SizedBox(height: 8),
                TextField(
                  controller: c.code,
                  keyboardType: TextInputType.number,
                  autofillHints: const [AutofillHints.oneTimeCode],
                  inputFormatters: [FilteringTextInputFormatter.digitsOnly, LengthLimitingTextInputFormatter(6)],
                  onChanged: (_) => setState(() {}),
                  decoration: InputDecoration(labelText: l.authVerifyCode, border: const OutlineInputBorder()),
                ),
                const SizedBox(height: 8),
                FilledButton(
                  onPressed: c.busy || !RegExp(r'^\d{6}$').hasMatch(c.code.text.trim()) ? null : () => _confirm(channel),
                  child: Text(l.authVerifyConfirm),
                ),
              ],
              if (c.error != null)
                Padding(
                  padding: const EdgeInsets.only(top: 6),
                  child: Text(c.error!, style: TextStyle(color: scheme.error)),
                ),
            ],
          ],
        ),
      ),
    );
  }
}
