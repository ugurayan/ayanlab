import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../core/i18n/l10n_context.dart';
import 'platform_auth.dart';

/// One verification page: sends a 6-digit code to the signed-in user's email or mobile, then confirms it.
/// The user asked for the code here, so a failure is shown to them.
class VerifyChannelPage extends StatefulWidget {
  const VerifyChannelPage({
    super.key,
    required this.auth,
    required this.session,
    required this.channel,
    required this.label,
    required this.sub,
    required this.onVerified,
    this.target,
  });

  final PlatformAuth auth;
  final AuthSession session;

  /// 'email' or 'sms'.
  final String channel;
  final String label;
  final String sub;
  final String? target;
  final VoidCallback onVerified;

  @override
  State<VerifyChannelPage> createState() => _VerifyChannelPageState();
}

class _VerifyChannelPageState extends State<VerifyChannelPage> {
  final _code = TextEditingController();
  bool _sent = false;
  bool _busy = false;
  bool _verified = false;
  String? _note;
  String? _error;

  @override
  void dispose() {
    _code.dispose();
    super.dispose();
  }

  Future<void> _send() async {
    final l = context.l10n;
    setState(() {
      _busy = true;
      _error = null;
      _note = null;
    });
    try {
      final sent = await widget.auth.sendVerification(
        widget.session,
        widget.channel,
      );
      setState(() {
        _sent = true;
        _note = sent ? l.authVerifySent : l.authVerifyNotDelivered;
      });
    } catch (e) {
      setState(() => _error = e.toString());
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _confirm() async {
    final l = context.l10n;
    final code = _code.text.trim();
    if (!RegExp(r'^\d{6}$').hasMatch(code)) return;
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      final ok = await widget.auth.confirmVerification(
        widget.session,
        widget.channel,
        code,
      );
      if (ok) {
        setState(() {
          _verified = true;
          _code.clear();
        });
        widget.onVerified();
      } else {
        setState(() => _error = l.authVerifyWrongCode);
      }
    } catch (e) {
      setState(() => _error = e.toString());
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final theme = Theme.of(context);
    final sendLabel = widget.channel == 'email'
        ? l.authVerifySendEmail
        : l.authVerifySendSms;
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        Text(widget.label, style: theme.textTheme.headlineSmall),
        const SizedBox(height: 6),
        Text(widget.sub, style: theme.textTheme.bodyMedium),
        const SizedBox(height: 16),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        widget.target == null
                            ? widget.label
                            : '${widget.label}: ${widget.target}',
                      ),
                    ),
                    if (_verified)
                      Text(
                        '✓ ${l.authVerifyDone}',
                        style: const TextStyle(color: Colors.green),
                      ),
                  ],
                ),
                if (!_verified) ...[
                  const SizedBox(height: 12),
                  OutlinedButton(
                    onPressed: _busy ? null : _send,
                    child: Text(_sent ? l.authVerifyResend : sendLabel),
                  ),
                  if (_note != null)
                    Padding(
                      padding: const EdgeInsets.only(top: 6),
                      child: Text(_note!, style: theme.textTheme.bodySmall),
                    ),
                  if (_sent) ...[
                    const SizedBox(height: 12),
                    TextField(
                      controller: _code,
                      keyboardType: TextInputType.number,
                      inputFormatters: [
                        FilteringTextInputFormatter.digitsOnly,
                        LengthLimitingTextInputFormatter(6),
                      ],
                      decoration: InputDecoration(
                        labelText: l.authVerifyCode,
                        border: const OutlineInputBorder(),
                      ),
                      onChanged: (_) => setState(() {}),
                    ),
                    const SizedBox(height: 8),
                    FilledButton(
                      onPressed:
                          _busy ||
                              !RegExp(r'^\d{6}$').hasMatch(_code.text.trim())
                          ? null
                          : _confirm,
                      child: Text(l.authVerifyConfirm),
                    ),
                  ],
                  if (_error != null)
                    Padding(
                      padding: const EdgeInsets.only(top: 8),
                      child: Text(
                        _error!,
                        style: TextStyle(color: theme.colorScheme.error),
                      ),
                    ),
                ],
              ],
            ),
          ),
        ),
      ],
    );
  }
}
