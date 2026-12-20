import 'package:flutter/material.dart';

import '../../app/nav/modules.dart';
import '../../app/nav/transitions.dart';
import '../../app/session/session.dart';
import '../../app/theme/app_theme.dart';
import '../../core/i18n/l10n_context.dart';
import 'about_page.dart';
import 'edit_profile_page.dart';
import 'help_page.dart';
import 'security_page.dart';
import 'terms_page.dart';

/// Profile tab: who is signed in, what their access profile opens, and account pages.
/// The module chips and the role line come from the session, so each profile sees its own list.
class MyProfileTab extends StatelessWidget {
  const MyProfileTab({super.key});

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final s = AppSession.instance;
    final name = s.displayName ?? s.email ?? '';
    final roles = s.roles.isEmpty
        ? [l.roleMember]
        : s.roles.map((r) => r.replaceAll('_', ' ').toLowerCase()).toList();
    final modules = appModules.where((m) => m.key != 'settings' && s.canOpen(m.key)).toList();
    final access = s.restricted ? l.settingsAccessProfile(s.modules.length) : l.settingsAccessFull;

    return Scaffold(
      appBar: AppBar(title: Text(l.tabProfile)),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
        children: [
          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(color: AppColors.card, borderRadius: BorderRadius.circular(16)),
            child: Row(
              children: [
                CircleAvatar(
                  radius: 30,
                  backgroundColor: AppColors.brand,
                  child: Text(s.initials,
                      style: TextStyle(color: AppColors.onBrand, fontSize: 20, fontWeight: FontWeight.w800)),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(name, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w800),
                          overflow: TextOverflow.ellipsis),
                      if (s.email != null)
                        Text(s.email!, style: TextStyle(color: AppColors.muted), overflow: TextOverflow.ellipsis),
                      const SizedBox(height: 6),
                      Wrap(
                        spacing: 6,
                        runSpacing: 6,
                        children: [for (final r in roles) _Pill(text: r)],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          _Card(
            title: l.sectionAccounts,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(access, style: TextStyle(color: AppColors.muted)),
                const SizedBox(height: 12),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    for (final m in modules)
                      Chip(
                        avatar: Icon(m.icon, size: 16, color: AppColors.brand),
                        label: Text(m.label(l)),
                        side: BorderSide(color: AppColors.divider),
                        backgroundColor: AppColors.surface,
                        visualDensity: VisualDensity.compact,
                      ),
                    if (modules.isEmpty) Text(l.homeNoModules, style: TextStyle(color: AppColors.muted)),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          _Card(
            title: l.profileEdit,
            child: Column(
              children: [
                _Link(icon: Icons.edit_outlined, label: l.profileEdit,
                    onTap: () => Navigator.of(context).push(slideRoute(const EditProfilePage()))),
                _Link(icon: Icons.security_rounded, label: l.securityTitle,
                    onTap: () => Navigator.of(context).push(slideRoute(const SecurityPage()))),
              ],
            ),
          ),
          const SizedBox(height: 16),
          _Card(
            title: l.helpTitle,
            child: Column(
              children: [
                _Link(icon: Icons.help_outline_rounded, label: l.helpTitle,
                    onTap: () => Navigator.of(context).push(slideRoute(const HelpPage()))),
                _Link(icon: Icons.info_outline_rounded, label: l.aboutTitle,
                    onTap: () => Navigator.of(context).push(slideRoute(const AboutPage()))),
                _Link(icon: Icons.gavel_rounded, label: l.termsTitle,
                    onTap: () => Navigator.of(context).push(slideRoute(const TermsPage()))),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _Card extends StatelessWidget {
  final String title;
  final Widget child;
  const _Card({required this.title, required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: AppColors.card, borderRadius: BorderRadius.circular(16)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w700)),
          const SizedBox(height: 10),
          child,
        ],
      ),
    );
  }
}

class _Link extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;
  const _Link({required this.icon, required this.label, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: Icon(icon, color: AppColors.muted),
      title: Text(label),
      trailing: Icon(Icons.chevron_right, color: AppColors.muted),
      onTap: onTap,
    );
  }
}

class _Pill extends StatelessWidget {
  final String text;
  const _Pill({required this.text});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(color: AppColors.brandSoft, borderRadius: BorderRadius.circular(999)),
      child: Text(text, style: TextStyle(color: AppColors.brand, fontSize: 12, fontWeight: FontWeight.w600)),
    );
  }
}
