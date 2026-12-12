import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/state/app_state.dart';
import '../worker/worker_store.dart';
import 'staffing_chrome.dart';
import 'staffing_theme.dart';
import 'package:ayanlab_hrm_mobile/core/l10n/app_localizations.dart';

class ChangePasswordPage extends StatefulWidget {
  const ChangePasswordPage({super.key});

  @override
  State<ChangePasswordPage> createState() => _ChangePasswordPageState();
}

class _ChangePasswordPageState extends State<ChangePasswordPage> {
  final _old = TextEditingController();
  final _next = TextEditingController();
  final _repeat = TextEditingController();
  var _hideOld = true;
  var _hideNext = true;
  var _hideRepeat = true;

  @override
  void dispose() {
    _old.dispose();
    _next.dispose();
    _repeat.dispose();
    super.dispose();
  }

  int get _strength {
    final value = _next.text;
    var score = 0;
    if (value.length >= 8) score++;
    if (RegExp(r'[A-Z]').hasMatch(value)) score++;
    if (RegExp(r'[0-9]').hasMatch(value)) score++;
    if (RegExp(r'[^A-Za-z0-9]').hasMatch(value)) score++;
    return score;
  }

  String _strengthLabel(AppLocalizations loc) => switch (_strength) {
        0 => '',
        1 => loc.uiWeak,
        2 => loc.uiFair,
        3 => loc.uiGood,
        _ => loc.uiStrong,
      };

  Color get _strengthColor => switch (_strength) {
        0 => S.line(context),
        1 => S.danger,
        2 => const Color(0xFFE2A100),
        3 => const Color(0xFF2F9E44),
        _ => const Color(0xFF0B8F4D),
      };

  bool get _mismatch =>
      _repeat.text.isNotEmpty && _next.text != _repeat.text;

  bool get _ready =>
      _old.text.length >= 8 &&
      _next.text.length >= 8 &&
      _next.text == _repeat.text &&
      _strength >= 2;

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;
    return FlowPage(
      title: loc.changePassword,
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
        children: [
          _field(AppLocalizations.of(context)!.oldPassword, _old, _hideOld, () => setState(() => _hideOld = !_hideOld)),
          Align(
            alignment: Alignment.centerLeft,
            child: TextButton(
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(
                      loc.uiForgotPasswordNeedsTheAccount,
                    ),
                  ),
                );
              },
              child: Text(loc.forgotPassword),
            ),
          ),
          const SizedBox(height: 8),
          _field(AppLocalizations.of(context)!.newPassword, _next, _hideNext, () => setState(() => _hideNext = !_hideNext)),
          if (_next.text.isNotEmpty) ...[
            const SizedBox(height: 8),
            ClipRRect(
              borderRadius: BorderRadius.circular(4),
              child: LinearProgressIndicator(
                value: (_strength / 4).clamp(0.05, 1),
                minHeight: 6,
                backgroundColor: S.line(context),
                color: _strengthColor,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              _strengthLabel(AppLocalizations.of(context)!).isEmpty
                  ? AppLocalizations.of(context)!.passwordHelpText
                  : AppLocalizations.of(context)!.strengthLabel(_strengthLabel(AppLocalizations.of(context)!)),
              style: S.caption(context).copyWith(color: _strengthColor),
            ),
          ],
          const SizedBox(height: 16),
          _field(
            AppLocalizations.of(context)!.repeatNewPassword,
            _repeat,
            _hideRepeat,
            () => setState(() => _hideRepeat = !_hideRepeat),
          ),
          if (_mismatch)
            Padding(
              padding: const EdgeInsets.only(top: 8),
              child: Text(
                loc.uiPasswordsDoNotMatch,
                style: S.caption(context).copyWith(color: S.danger),
              ),
            ),
          const SizedBox(height: 12),
          Text(
            loc.uiUseAtLeast8Characters,
            style: S.caption(context),
          ),
        ],
      ),
      footer: StaffFooter(
        label: loc.uiApply,
        onPressed: _ready
            ? () {
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text(loc.uiPasswordUpdatedForThisDemo)),
                );
              }
            : null,
      ),
    );
  }

  Widget _field(String label, TextEditingController controller, bool hidden, VoidCallback toggle) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: S.body(context)),
        const SizedBox(height: 8),
        TextField(
          controller: controller,
          obscureText: hidden,
          onChanged: (_) => setState(() {}),
          decoration: staffField(context).copyWith(
            suffixIcon: IconButton(
              onPressed: toggle,
              icon: Icon(hidden ? Icons.visibility_outlined : Icons.visibility_off_outlined),
            ),
          ),
        ),
      ],
    );
  }
}

class DeleteAccountPage extends StatefulWidget {
  const DeleteAccountPage({super.key});

  @override
  State<DeleteAccountPage> createState() => _DeleteAccountPageState();
}

class _DeleteAccountPageState extends State<DeleteAccountPage> {
  final _confirm = TextEditingController();

  @override
  void dispose() {
    _confirm.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;
    final ready = _confirm.text.trim().toUpperCase() == 'DELETE';
    return FlowPage(
      title: loc.uiDeleteAccount3,
      closeIcon: true,
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
        children: [
          Text(
            loc.uiPermanentlyDeleteAccount,
            textAlign: TextAlign.center,
            style: S.section(context).copyWith(fontSize: 20),
          ),
          const SizedBox(height: 8),
          Text(
            loc.uiWeQueueADeletionRequest,
            textAlign: TextAlign.center,
            style: S.caption(context),
          ),
          const SizedBox(height: 20),
          Text(loc.typeToConfirm('DELETE'), style: S.body(context)),
          const SizedBox(height: 8),
          TextField(
            controller: _confirm,
            textCapitalization: TextCapitalization.characters,
            onChanged: (_) => setState(() {}),
            decoration: staffField(context).copyWith(
              hintText: loc.uiDelete,
              errorText: _confirm.text.isNotEmpty && !ready
                  ? loc.typeWordToEnable('DELETE')
                  : null,
            ),
          ),
        ],
      ),
      footer: StaffFooter(
        label: loc.uiKeepAccount,
        onPressed: () => Navigator.pop(context),
        secondary: SizedBox(
          width: double.infinity,
          height: 48,
          child: TextButton(
            onPressed: ready
                ? () {
                    try {
                      context.read<WorkerStore>().requestAccountDeletion();
                    } catch (_) {
                      // Worker store may be absent outside worker shell.
                    }
                    context.read<SessionNotifier>().logout();
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(loc.uiDeletionRequestedSignedOutMock),
                      ),
                    );
                    Navigator.of(context).pushNamedAndRemoveUntil('/login', (_) => false);
                  }
                : null,
            child: Text(
              loc.uiDeleteAccount,
              style: TextStyle(
                color: ready ? S.danger : S.muted(context),
                fontWeight: FontWeight.w700,
                letterSpacing: 0.6,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
