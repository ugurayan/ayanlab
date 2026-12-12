import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/l10n/app_localizations.dart';
import '../../core/nav/menu_catalog.dart';
import '../../core/security/hrm_profile.dart';
import '../../core/security/profile_store.dart';
import '../../core/state/app_state.dart';
import '../staffing/staffing_theme.dart';

/// Always-available left navigation. Content depends on the active work profile.
class AppDrawer extends StatelessWidget {
  const AppDrawer({
    super.key,
    required this.selectedId,
    required this.onSelect,
  });

  final String selectedId;
  final ValueChanged<String> onSelect;

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;
    final session = context.watch<SessionNotifier>();
    final profiles = context.watch<ProfileStore>();
    final active = profiles.activeProfile;
    if (active == null) {
      return const Drawer(child: SizedBox.shrink());
    }

    final items = MenuCatalog.visibleFor(active);
    final sections = <MenuSection, List<MenuItemDef>>{};
    for (final item in items) {
      sections.putIfAbsent(item.section, () => []).add(item);
    }

    return Drawer(
      backgroundColor: S.bg(context),
      child: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _DrawerHeader(
              session: session,
              profile: active,
              hasMultiple: profiles.hasMultipleProfiles,
              onSwitchProfile: () => _showProfilePicker(context, profiles),
            ),
            const Divider(height: 1),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.symmetric(vertical: 8),
                children: [
                  for (final section in MenuSection.values)
                    if (sections[section]?.isNotEmpty ?? false) ...[
                      if (section != MenuSection.main)
                        Padding(
                          padding: const EdgeInsets.fromLTRB(16, 16, 16, 4),
                          child: Text(
                            section.localizedLabel(loc).toUpperCase(),
                            style: TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.w700,
                              letterSpacing: 0.6,
                              color: S.muted(context),
                            ),
                          ),
                        ),
                      for (final item in sections[section]!)
                        _DrawerTile(
                          label: menuItemLabel(
                            loc,
                            item.id,
                            kind: active.kind,
                          ),
                          icon: item.icon,
                          selected: item.id == selectedId,
                          onTap: () {
                            Navigator.of(context).pop();
                            onSelect(item.id);
                          },
                        ),
                    ],
                ],
              ),
            ),
            const Divider(height: 1),
            ListTile(
              leading: Icon(Icons.logout, color: S.danger),
              title: Text(
                loc.signOut,
                style: TextStyle(color: S.danger, fontWeight: FontWeight.w600),
              ),
              onTap: () {
                Navigator.of(context).pop();
                context.read<SessionNotifier>().logout();
                context.read<ProfileStore>().clear();
                Navigator.of(context)
                    .pushNamedAndRemoveUntil('/login', (_) => false);
              },
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _showProfilePicker(
    BuildContext context,
    ProfileStore store,
  ) async {
    final loc = AppLocalizations.of(context)!;
    final chosen = await showModalBottomSheet<String>(
      context: context,
      showDragHandle: true,
      builder: (ctx) {
        final sheetLoc = AppLocalizations.of(ctx) ?? loc;
        return SafeArea(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
                child: Text(
                  sheetLoc.switchWorkProfile,
                  style: Theme.of(ctx).textTheme.titleMedium,
                ),
              ),
              for (final p in store.profiles)
                ListTile(
                  leading: Icon(_kindIcon(p.kind)),
                  title: Text(profileKindLabel(sheetLoc, p.kind)),
                  subtitle: Text(
                    [
                      profileKindSubtitle(sheetLoc, p.kind),
                      if (p.organizationName != null) p.organizationName!,
                      sheetLoc.rolesLabel(p.roles.join(', ')),
                    ].join(' · '),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  trailing: p.id == store.activeProfile?.id
                      ? Icon(Icons.check_circle, color: S.accent)
                      : null,
                  selected: p.id == store.activeProfile?.id,
                  onTap: () => Navigator.of(ctx).pop(p.id),
                ),
              const SizedBox(height: 8),
            ],
          ),
        );
      },
    );
    if (chosen != null) {
      store.setActiveProfile(chosen);
    }
  }

  static IconData _kindIcon(HrmProfileKind kind) {
    switch (kind) {
      case HrmProfileKind.worker:
        return Icons.badge_outlined;
      case HrmProfileKind.organization:
        return Icons.business_outlined;
      case HrmProfileKind.system:
        return Icons.admin_panel_settings_outlined;
      case HrmProfileKind.user:
        return Icons.person_outline;
    }
  }
}

class _DrawerHeader extends StatelessWidget {
  const _DrawerHeader({
    required this.session,
    required this.profile,
    required this.hasMultiple,
    required this.onSwitchProfile,
  });

  final SessionNotifier session;
  final WorkProfile profile;
  final bool hasMultiple;
  final VoidCallback onSwitchProfile;

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;
    final initial =
        session.name.isNotEmpty ? session.name[0].toUpperCase() : 'A';

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 16, 12, 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CircleAvatar(
                radius: 26,
                backgroundColor: S.accent.withValues(alpha: 0.12),
                child: Text(
                  initial,
                  style: const TextStyle(
                    color: S.accent,
                    fontWeight: FontWeight.w700,
                    fontSize: 20,
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      session.name.isEmpty ? AppLocalizations.of(context)!.uiGuest : session.name,
                      style: S.section(context),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    Text(
                      session.email,
                      style: S.caption(context),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          InkWell(
            onTap: hasMultiple ? onSwitchProfile : null,
            borderRadius: BorderRadius.circular(10),
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
              decoration: BoxDecoration(
                color: S.field(context),
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: S.line(context)),
              ),
              child: Row(
                children: [
                  Icon(
                    AppDrawer._kindIcon(profile.kind),
                    size: 20,
                    color: S.accent,
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          profileKindLabel(loc, profile.kind),
                          style: S.body(context).copyWith(
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        Text(
                          profile.organizationName ??
                              profileKindSubtitle(loc, profile.kind),
                          style: S.caption(context),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                  ),
                  if (hasMultiple)
                    Icon(Icons.swap_horiz, color: S.muted(context)),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _DrawerTile extends StatelessWidget {
  const _DrawerTile({
    required this.label,
    required this.icon,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final IconData icon;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Icon(
        icon,
        color: selected ? S.accent : S.ink(context),
      ),
      title: Text(
        label,
        style: TextStyle(
          fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
          color: selected ? S.accent : S.ink(context),
        ),
      ),
      selected: selected,
      selectedTileColor: S.accent.withValues(alpha: 0.08),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      onTap: onTap,
    );
  }
}
