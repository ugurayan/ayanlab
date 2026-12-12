import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/l10n/app_localizations.dart';
import '../../core/mock/mock_data.dart';
import '../../core/security/profile_store.dart';
import '../../core/state/app_state.dart';
import '../../core/widgets/design_system.dart';
import '../staffing/staffing_theme.dart';
import 'dashboard_widgets.dart';

/// Narrow-access user dashboard: account summary, notifications and help.
class UserDashboardPage extends StatelessWidget {
  const UserDashboardPage({super.key, required this.onNavigate});

  /// Switches the shell to another menu destination by id.
  final ValueChanged<String> onNavigate;

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;
    final session = context.watch<SessionNotifier>();
    final profile = context.watch<ProfileStore>().activeProfile;
    final unread = mockNotifications.where((n) => n.unread).length;

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        DashHero(
          title: loc.homeGreeting(session.name),
          subtitle: loc.dashUserSubtitle,
        ),
        const SizedBox(height: 16),
        VpCard(
          padding: const EdgeInsets.all(14),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(Icons.info_outline_rounded, color: S.accent, size: 20),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  loc.dashUserLimitedHint,
                  style: S.body(context),
                ),
              ),
            ],
          ),
        ),
        DashSection(
          title: loc.dashAccountCard,
          child: VpCard(
            padding: const EdgeInsets.all(14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(session.name, style: S.section(context)),
                const SizedBox(height: 4),
                if (profile != null)
                  Text(
                    loc.rolesLabel(profile.roles.join(', ')),
                    style: S.caption(context),
                  ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton.icon(
                        onPressed: () => onNavigate('profile'),
                        icon: const Icon(Icons.person_outline, size: 18),
                        label: Text(loc.dashEditProfile),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: OutlinedButton.icon(
                        onPressed: () => onNavigate('support'),
                        icon: const Icon(Icons.support_agent_outlined, size: 18),
                        label: Text(loc.dashGetHelp),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
        DashSection(
          title: loc.tabNotifications,
          actionLabel: loc.dashViewAll,
          onAction: () => onNavigate('notifications'),
          child: Column(
            children: [
              DashListTile(
                icon: Icons.notifications_active_outlined,
                title: loc.dashUnreadCount(unread),
                tone: unread > 0 ? S.accent : S.muted(context),
                onTap: () => onNavigate('notifications'),
              ),
              for (final n in mockNotifications.take(2))
                DashListTile(
                  icon: Icons.notifications_none_rounded,
                  title: n.title,
                  subtitle: n.body,
                  tone: S.muted(context),
                  onTap: () => onNavigate('notifications'),
                ),
            ],
          ),
        ),
      ],
    );
  }
}
