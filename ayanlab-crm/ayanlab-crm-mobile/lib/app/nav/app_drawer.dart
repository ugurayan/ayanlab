import 'package:flutter/material.dart';

import '../../core/i18n/l10n_context.dart';
import '../../features/auth/login_page.dart';
import '../../features/settings/settings_page.dart';
import '../session/session.dart';
import '../theme/app_theme.dart';
import 'modules.dart';
import 'transitions.dart';

/// Dark navigation drawer. Only modules the signed-in profile may open are listed.
/// Every icon uses the same tone; the current module is the only one highlighted.
class AppDrawer extends StatefulWidget {
  final String? currentKey;
  const AppDrawer({super.key, this.currentKey});

  @override
  State<AppDrawer> createState() => _AppDrawerState();
}

class _AppDrawerState extends State<AppDrawer> {
  String _query = '';

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final session = AppSession.instance;
    final q = _query.trim().toLowerCase();
    // Settings and sign-out sit in the fixed footer below, whatever the access profile.
    final visible = appModules
        .where((m) => m.key != 'settings')
        .where((m) => session.canOpen(m.key))
        .where((m) => q.isEmpty || m.label(l).toLowerCase().contains(q))
        .toList();
    final groups = <ModuleGroup, List<AppModule>>{};
    for (final m in visible) {
      groups.putIfAbsent(m.group, () => []).add(m);
    }
    final roleText = session.roles.isEmpty
        ? l.roleMember
        : session.roles.first.replaceAll('_', ' ').toLowerCase();
    return Drawer(
      backgroundColor: AppColors.navBackground,
      child: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(12, 12, 12, 8),
              child: TextField(
                onChanged: (v) => setState(() => _query = v),
                style: const TextStyle(color: AppColors.navText),
                decoration: InputDecoration(
                  isDense: true,
                  hintText: l.drawerSearch,
                  hintStyle: const TextStyle(color: AppColors.navIcon),
                  prefixIcon: const Icon(Icons.search, color: AppColors.navIcon),
                  filled: true,
                  fillColor: Colors.white.withValues(alpha: 0.06),
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
                  contentPadding: const EdgeInsets.symmetric(vertical: 10),
                ),
              ),
            ),
            Expanded(
              child: ListView(
                padding: EdgeInsets.zero,
                children: [
                  for (final entry in groups.entries) ...[
                    if (entry.key != ModuleGroup.overview && entry.key != ModuleGroup.sales)
                      _GroupLabel(groupLabel(l, entry.key)),
                    for (final m in entry.value)
                      _DrawerItem(module: m, label: m.label(l), selected: m.key == widget.currentKey),
                  ],
                ],
              ),
            ),
            const Divider(color: AppColors.navDivider, height: 1),
            _FooterItem(
              icon: Icons.settings_outlined,
              label: l.settingsTitle,
              onTap: () {
                Navigator.of(context).pop();
                Navigator.of(context).push(slideRoute(const SettingsPage()));
              },
            ),
            ListTile(
              leading: CircleAvatar(
                backgroundColor: AppColors.brand,
                child: Text(session.initials,
                    style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w700)),
              ),
              title: Text(session.displayName ?? session.email ?? '',
                  style: const TextStyle(color: AppColors.navText), overflow: TextOverflow.ellipsis),
              subtitle: Text(roleText, style: const TextStyle(color: AppColors.navIcon)),
            ),
            _FooterItem(
              icon: Icons.logout_rounded,
              label: l.logout,
              danger: true,
              onTap: () async {
                await AppSession.instance.signOut();
                if (!context.mounted) return;
                // Root navigator: clears the tab shell as well as any drill-down inside it.
                Navigator.of(context, rootNavigator: true)
                    .pushAndRemoveUntil(slideRoute(const LoginPage()), (_) => false);
              },
            ),
            const SizedBox(height: 4),
          ],
        ),
      ),
    );
  }
}

class _GroupLabel extends StatelessWidget {
  final String text;
  const _GroupLabel(this.text);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 14, 16, 6),
      child: Text(text.toUpperCase(),
          style: const TextStyle(color: AppColors.navIcon, fontSize: 11, letterSpacing: 0.6, fontWeight: FontWeight.w600)),
    );
  }
}

class _DrawerItem extends StatelessWidget {
  final AppModule module;
  final String label;
  final bool selected;
  const _DrawerItem({required this.module, required this.label, required this.selected});

  @override
  Widget build(BuildContext context) {
    final tone = selected ? AppColors.navSelected : AppColors.navIcon;
    return Material(
      color: selected ? AppColors.navSelectedFill : Colors.transparent,
      child: InkWell(
        onTap: () {
          Navigator.of(context).pop();
          if (selected) return;
          Navigator.of(context).pushReplacement(slideRoute(module.page()));
        },
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 11),
          child: Row(
            children: [
              Icon(module.icon, color: tone, size: 22),
              const SizedBox(width: 14),
              Expanded(
                child: Text(label,
                    style: TextStyle(
                      color: selected ? Colors.white : AppColors.navText,
                      fontSize: 15,
                      fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
                    )),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Fixed footer row (settings, sign-out). Not tied to the access profile.
class _FooterItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;
  final bool danger;
  const _FooterItem({required this.icon, required this.label, required this.onTap, this.danger = false});

  @override
  Widget build(BuildContext context) {
    final color = danger ? const Color(0xFFF97066) : AppColors.navText;
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        child: Row(
          children: [
            Icon(icon, color: danger ? color : AppColors.navIcon, size: 22),
            const SizedBox(width: 14),
            Expanded(
              child: Text(label, style: TextStyle(color: color, fontSize: 15, fontWeight: FontWeight.w500)),
            ),
          ],
        ),
      ),
    );
  }
}
