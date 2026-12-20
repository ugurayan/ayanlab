import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../app/api/api_client.dart';
import '../../app/data/crm_repo.dart';
import '../../app/nav/transitions.dart';
import '../../app/session/session.dart';
import '../../app/theme/app_theme.dart';
import '../../app/theme/theme_controller.dart';
import '../../app/widgets/app_scaffold.dart';
import '../../app/widgets/kit.dart';
import '../../core/i18n/l10n_context.dart';
import '../../core/state/app_state.dart';
import '../../core/widgets/language_sheet.dart';
import '../auth/login_page.dart';

const _locationKey = 'crm.mobile.notes.location';
const _notificationsKey = 'crm.mobile.notifications';

/// Account, language, note preferences, feedback and sign-out.
class SettingsPage extends StatefulWidget {
  const SettingsPage({super.key});

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  bool _location = false;

  @override
  void initState() {
    super.initState();
    SharedPreferences.getInstance().then((p) {
      if (mounted) setState(() => _location = p.getBool(_locationKey) ?? false);
    });
  }

  Future<void> _setLocation(bool v) async {
    setState(() => _location = v);
    final p = await SharedPreferences.getInstance();
    await p.setBool(_locationKey, v);
  }

  Future<void> _logout() async {
    await AppSession.instance.signOut();
    if (!mounted) return;
    Navigator.of(context).pushAndRemoveUntil(slideRoute(const LoginPage()), (_) => false);
  }

  /// Company property: how long a new in-app notification stays in the top-right panel.
  Future<void> _editRetention() async {
    final l = context.l10n;
    final messenger = ScaffoldMessenger.of(context);
    var current = 7;
    try {
      current = await CrmRepo.notificationRetentionDays();
    } on ApiException catch (_) {
      // Fall back to the default shown in the field.
    }
    if (!mounted) return;
    final controller = TextEditingController(text: '$current');
    final value = await showDialog<int>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(l.retentionTitle),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(l.retentionHint, style: TextStyle(color: AppColors.muted)),
            const SizedBox(height: 12),
            TextField(
              controller: controller,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(labelText: l.retentionDays),
            ),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: Text(l.cancel)),
          FilledButton(
            onPressed: () {
              final v = int.tryParse(controller.text.trim());
              if (v == null || v < 1 || v > 365) {
                messenger.showSnackBar(SnackBar(content: Text(l.retentionRange(365))));
                return;
              }
              Navigator.pop(ctx, v);
            },
            child: Text(l.save),
          ),
        ],
      ),
    );
    controller.dispose();
    if (value == null) return;
    try {
      await CrmRepo.saveNotificationRetentionDays(value);
      messenger.showSnackBar(SnackBar(content: Text(l.retentionSaved)));
    } on ApiException catch (e) {
      messenger.showSnackBar(SnackBar(content: Text(e.message)));
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final s = AppSession.instance;
    final locale = context.watch<LocaleNotifier>();
    final theme = context.watch<ThemeController>();
    final languageName = locale.tag == null
        ? l.systemDefault
        : (LocaleNotifier.displayNames[locale.tag!] ?? locale.tag!);
    return ModuleScaffold(
      moduleKey: 'settings',
      title: l.settingsTitle,
      accent: AppColors.brand,
      body: ListView(
        children: [
          SectionLabel(l.sectionAccounts),
          ListTile(
            leading: CircleAvatar(
              backgroundColor: AppColors.brand,
              child: Text(s.initials, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w700)),
            ),
            title: Text(s.displayName ?? s.email ?? ''),
            subtitle: Text(s.email ?? ''),
            trailing: Icon(Icons.check, color: AppColors.success),
          ),
          ListTile(
            leading: Icon(Icons.badge_outlined, color: AppColors.muted),
            title: Text(l.settingsAccess),
            subtitle: Text(s.restricted ? l.settingsAccessProfile(s.modules.length) : l.settingsAccessFull),
          ),
          SectionLabel(l.language),
          ListTile(
            leading: Icon(Icons.language, color: AppColors.muted),
            title: Text(l.language),
            subtitle: Text(languageName),
            trailing: Icon(Icons.chevron_right, color: AppColors.muted),
            onTap: () => showLanguageSheet(context),
          ),
          SectionLabel(l.theme),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 4, 16, 12),
            child: SegmentedButton<bool>(
              style: SegmentedButton.styleFrom(
                selectedBackgroundColor: AppColors.brandSoft,
                selectedForegroundColor: AppColors.brand,
              ),
              showSelectedIcon: false,
              segments: [
                ButtonSegment<bool>(
                  value: false,
                  icon: const Icon(Icons.light_mode_outlined),
                  label: Text(l.themeLight),
                ),
                ButtonSegment<bool>(
                  value: true,
                  icon: const Icon(Icons.dark_mode_outlined),
                  label: Text(l.themeDark),
                ),
              ],
              selected: {theme.isDark},
              onSelectionChanged: (s) => theme.setDark(s.first),
            ),
          ),
          SectionLabel(l.sectionNotes),
          SwitchRow(label: l.addLocationToNotes, value: _location, onChanged: _setLocation),
          SectionLabel(l.sectionOther),
          ListTile(
            leading: Icon(Icons.chat_bubble_outline, color: AppColors.muted),
            title: Text(l.sendFeedback),
            trailing: Icon(Icons.chevron_right, color: AppColors.muted),
            onTap: () => Navigator.of(context).push(slideRoute(const FeedbackPage())),
          ),
          ListTile(
            leading: Icon(Icons.notifications_none, color: AppColors.muted),
            title: Text(l.notificationSettings),
            trailing: Icon(Icons.chevron_right, color: AppColors.muted),
            onTap: () => Navigator.of(context).push(slideRoute(const NotificationSettingsPage())),
          ),
          if (AppSession.instance.can('crm:settings:update'))
            ListTile(
              leading: Icon(Icons.timer_outlined, color: AppColors.muted),
              title: Text(context.l10n.retentionTitle),
              subtitle: Text(context.l10n.retentionSubtitle),
              trailing: Icon(Icons.chevron_right, color: AppColors.muted),
              onTap: _editRetention,
            ),
          ListTile(
            leading: Icon(Icons.power_settings_new, color: AppColors.danger),
            title: Text(l.logout, style: TextStyle(color: AppColors.danger)),
            onTap: _logout,
          ),
        ],
      ),
    );
  }
}

class FeedbackPage extends StatefulWidget {
  const FeedbackPage({super.key});

  @override
  State<FeedbackPage> createState() => _FeedbackPageState();
}

class _FeedbackPageState extends State<FeedbackPage> {
  final _text = TextEditingController();
  bool _sending = false;

  @override
  void dispose() {
    _text.dispose();
    super.dispose();
  }

  Future<void> _send() async {
    final msg = _text.text.trim();
    if (msg.isEmpty) return;
    setState(() => _sending = true);
    try {
      await CrmRepo.sendFeedback(msg);
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(context.l10n.feedbackSent)));
      Navigator.pop(context);
    } on ApiException catch (e) {
      if (mounted) ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(e.message)));
    } finally {
      if (mounted) setState(() => _sending = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    return Scaffold(
      appBar: AppBar(
        leading: TextButton(
          onPressed: () => Navigator.pop(context),
          child: Text(l.cancel, style: TextStyle(color: AppColors.brand)),
        ),
        leadingWidth: 96,
        title: Text(l.feedbackTitle),
        actions: [
          TextButton(
            onPressed: _sending ? null : _send,
            child: Text(l.send, style: TextStyle(color: AppColors.brand, fontWeight: FontWeight.w700)),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: TextField(
          controller: _text,
          maxLines: null,
          autofocus: true,
          decoration: InputDecoration(hintText: l.feedbackHint),
        ),
      ),
    );
  }
}

class NotificationSettingsPage extends StatefulWidget {
  const NotificationSettingsPage({super.key});

  @override
  State<NotificationSettingsPage> createState() => _NotificationSettingsPageState();
}

class _NotificationSettingsPageState extends State<NotificationSettingsPage> {
  bool _on = true;

  @override
  void initState() {
    super.initState();
    SharedPreferences.getInstance().then((p) {
      if (mounted) setState(() => _on = p.getBool(_notificationsKey) ?? true);
    });
  }

  Future<void> _set(bool v) async {
    setState(() => _on = v);
    final p = await SharedPreferences.getInstance();
    await p.setBool(_notificationsKey, v);
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final s = AppSession.instance;
    return Scaffold(
      appBar: AppBar(title: Text(l.notificationSettings)),
      body: ListView(
        children: [
          SectionLabel(l.sectionAccounts),
          SwitchListTile(
            title: Text(s.displayName ?? s.email ?? ''),
            subtitle: Text(s.email ?? ''),
            value: _on,
            onChanged: _set,
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Text(l.notificationSettingsHint, style: TextStyle(color: AppColors.muted)),
          ),
        ],
      ),
    );
  }
}
