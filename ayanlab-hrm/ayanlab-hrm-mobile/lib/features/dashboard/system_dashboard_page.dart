import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/l10n/app_localizations.dart';
import '../../core/mock/role_mock_data.dart';
import '../../core/state/app_state.dart';
import '../staffing/staffing_theme.dart';
import 'dashboard_widgets.dart';

/// Platform admin dashboard: review queues, catalog health and audit trail.
class SystemDashboardPage extends StatelessWidget {
  const SystemDashboardPage({super.key, required this.onNavigate});

  /// Switches the shell to another menu destination by id.
  final ValueChanged<String> onNavigate;

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;
    final session = context.watch<SessionNotifier>();
    const m = systemOverviewMock;

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        DashHero(
          title: loc.homeGreeting(session.name),
          subtitle: loc.dashSysSubtitle,
        ),
        const SizedBox(height: 16),
        DashStatGrid(
          items: [
            DashStat(
              icon: Icons.groups_outlined,
              value: '${m.activeWorkers}',
              label: loc.dashStatActiveWorkers,
              onTap: () => onNavigate('workers'),
            ),
            DashStat(
              icon: Icons.apartment_outlined,
              value: '${m.organizations}',
              label: loc.dashStatOrganizations,
              tone: S.sky,
              onTap: () => onNavigate('organizations'),
            ),
            DashStat(
              icon: Icons.policy_outlined,
              value: '${m.auditsToday}',
              label: loc.dashStatAuditsToday,
              tone: S.secondary,
              onTap: () => onNavigate('audits'),
            ),
            DashStat(
              icon: Icons.fact_check_outlined,
              value: '${m.pendingReviews}',
              label: loc.dashStatPendingReviews,
              tone: S.warning,
              onTap: () => onNavigate('reviews'),
            ),
          ],
        ),
        DashSection(
          title: loc.dashReviewQueue,
          actionLabel: loc.reviews,
          onAction: () => onNavigate('reviews'),
          child: Column(
            children: [
              DashListTile(
                icon: Icons.videocam_outlined,
                title: loc.dashQueueSkillVideo,
                trailing: _Count(value: m.pendingSkillVideo),
                tone: S.warning,
                onTap: () => onNavigate('reviews'),
              ),
              DashListTile(
                icon: Icons.call_outlined,
                title: loc.dashQueueSkillPhone,
                trailing: _Count(value: m.pendingSkillPhone),
                tone: S.warning,
                onTap: () => onNavigate('reviews'),
              ),
              DashListTile(
                icon: Icons.checkroom_outlined,
                title: loc.dashQueueAttire,
                trailing: _Count(value: m.pendingAttire),
                tone: S.warning,
                onTap: () => onNavigate('reviews'),
              ),
              DashListTile(
                icon: Icons.workspace_premium_outlined,
                title: loc.dashQueueCertificates,
                trailing: _Count(value: m.pendingCertificates),
                tone: S.warning,
                onTap: () => onNavigate('reviews'),
              ),
              DashListTile(
                icon: Icons.verified_user_outlined,
                title: loc.dashQueueOrgVerification,
                trailing: _Count(value: m.pendingOrgVerification),
                tone: S.warning,
                onTap: () => onNavigate('organizations'),
              ),
            ],
          ),
        ),
        DashSection(
          title: loc.dashCatalogHealth,
          child: DashStatGrid(
            items: [
              DashStat(
                icon: Icons.badge_outlined,
                value: '${m.roles}',
                label: loc.jobRoles,
                onTap: () => onNavigate('catalog-roles'),
              ),
              DashStat(
                icon: Icons.psychology_outlined,
                value: '${m.skills}',
                label: loc.skills,
                tone: S.sky,
                onTap: () => onNavigate('catalog-skills'),
              ),
              DashStat(
                icon: Icons.storefront_outlined,
                value: '${m.brands}',
                label: loc.brands,
                tone: S.tertiary,
                onTap: () => onNavigate('catalog-brands'),
              ),
            ],
          ),
        ),
        DashSection(
          title: loc.dashRecentAudits,
          actionLabel: loc.audits,
          onAction: () => onNavigate('audits'),
          child: Column(
            children: [
              for (final e in m.recentAudits)
                DashListTile(
                  icon: Icons.history_rounded,
                  title: e.action,
                  subtitle: '${e.time} · ${e.actor}',
                  onTap: () => onNavigate('audits'),
                ),
            ],
          ),
        ),
      ],
    );
  }
}

class _Count extends StatelessWidget {
  const _Count({required this.value});

  final int value;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: S.warningSoft,
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text(
        '$value',
        style: const TextStyle(
          color: S.warning,
          fontWeight: FontWeight.w700,
          fontSize: 13,
        ),
      ),
    );
  }
}
