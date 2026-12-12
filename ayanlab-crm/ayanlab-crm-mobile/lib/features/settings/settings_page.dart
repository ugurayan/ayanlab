import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../app/api/api_client.dart';
import '../../app/data/crm_repo.dart';
import '../../app/nav/transitions.dart';
import '../../app/session/session.dart';
import '../../app/theme/app_theme.dart';
import '../../app/widgets/app_scaffold.dart';
import '../../app/widgets/kit.dart';
import '../auth/login_page.dart';

const _locationKey = 'crm.mobile.notes.location';
const _notificationsKey = 'crm.mobile.notifications';

/// Account, note preferences, feedback and sign-out.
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

  @override
  Widget build(BuildContext context) {
    final s = AppSession.instance;
    return ModuleScaffold(
      moduleKey: 'settings',
      title: 'Settings',
      accent: AppColors.admin,
      body: ListView(
        children: [
          const SectionLabel('Accounts'),
          ListTile(
            leading: CircleAvatar(
              backgroundColor: AppColors.brand,
              child: Text(s.initials, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w700)),
            ),
            title: Text(s.displayName ?? s.email ?? ''),
            subtitle: Text(s.email ?? ''),
            trailing: const Icon(Icons.check, color: AppColors.success),
          ),
          ListTile(
            leading: const Icon(Icons.badge_outlined, color: AppColors.muted),
            title: const Text('Access'),
            subtitle: Text(s.restricted
                ? '${s.modules.length} modules through your access profile'
                : 'Full access for your role'),
          ),
          const SectionLabel('Notes'),
          SwitchRow(label: 'Add location to notes', value: _location, onChanged: _setLocation),
          const SectionLabel('Other'),
          ListTile(
            leading: const Icon(Icons.chat_bubble_outline, color: AppColors.muted),
            title: const Text('Send feedback'),
            trailing: const Icon(Icons.chevron_right, color: AppColors.muted),
            onTap: () => Navigator.of(context).push(slideRoute(const FeedbackPage())),
          ),
          ListTile(
            leading: const Icon(Icons.notifications_none, color: AppColors.muted),
            title: const Text('Notification settings'),
            trailing: const Icon(Icons.chevron_right, color: AppColors.muted),
            onTap: () => Navigator.of(context).push(slideRoute(const NotificationSettingsPage())),
          ),
          ListTile(
            leading: const Icon(Icons.power_settings_new, color: AppColors.danger),
            title: const Text('Logout', style: TextStyle(color: AppColors.danger)),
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
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Thanks — feedback sent')));
      Navigator.pop(context);
    } on ApiException catch (e) {
      if (mounted) ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(e.message)));
    } finally {
      if (mounted) setState(() => _sending = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: TextButton(onPressed: () => Navigator.pop(context),
            child: const Text('Cancel', style: TextStyle(color: AppColors.brand))),
        leadingWidth: 96,
        title: const Text('Feedback'),
        actions: [
          TextButton(
            onPressed: _sending ? null : _send,
            child: const Text('Send', style: TextStyle(color: AppColors.brand, fontWeight: FontWeight.w700)),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: TextField(
          controller: _text,
          maxLines: null,
          autofocus: true,
          decoration: const InputDecoration(hintText: 'Enter your comments here.'),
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
    final s = AppSession.instance;
    return Scaffold(
      appBar: AppBar(
        iconTheme: const IconThemeData(color: AppColors.brand),
        title: const Text('Notification settings'),
      ),
      body: ListView(
        children: [
          const SectionLabel('Accounts'),
          SwitchListTile(
            title: Text(s.displayName ?? s.email ?? ''),
            subtitle: Text(s.email ?? ''),
            value: _on,
            onChanged: _set,
          ),
          const Padding(
            padding: EdgeInsets.all(16),
            child: Text(
              'To receive notifications, allow notifications for ayanlab CRM in the iOS Settings app.',
              style: TextStyle(color: AppColors.muted),
            ),
          ),
        ],
      ),
    );
  }
}
