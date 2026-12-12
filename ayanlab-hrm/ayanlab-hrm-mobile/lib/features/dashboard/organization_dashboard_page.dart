import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/l10n/app_localizations.dart';
import '../../core/widgets/design_system.dart';
import '../staffing/staffing_store.dart';
import '../staffing/staffing_theme.dart';
import 'dashboard_widgets.dart';

/// Employer dashboard: what needs a decision today and how staffed shifts are.
class OrganizationDashboardPage extends StatelessWidget {
  const OrganizationDashboardPage({super.key, required this.onNavigate});

  /// Switches the shell to another menu destination by id.
  final ValueChanged<String> onNavigate;

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;
    final store = context.watch<StaffingStore>();

    final open = store.jobs.where((j) => j.open).toList();
    final stopped = store.jobs.where((j) => j.status == 'stopped').length;
    final waiting = store.jobs.fold<int>(0, (s, j) => s + j.appliedCount);
    final hoursToApprove = store.hours.where((h) => !h.approved).length;
    final needed = open.fold<int>(0, (s, j) => s + j.needed);
    final hired = open.fold<int>(0, (s, j) => s + j.hired);
    final fillRate = needed == 0 ? 0 : (hired * 100 / needed).round();
    final autoCount = open.where((j) => j.autoHire).length;
    final manualCount = open.length - autoCount;

    final today = dateOnly(DateTime.now());
    final todays = <(StaffJob, ShiftSlot)>[
      for (final j in store.jobs)
        for (final s in j.shifts)
          if (sameDay(s.date, today)) (j, s),
    ]..sort((a, b) => a.$2.startMin.compareTo(b.$2.startMin));

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        DashHero(
          title: kCompanyName,
          subtitle: loc.dashOrgSubtitle(open.length),
          footer: DashHeroProgress(
            label: loc.dashFillRateLabel(fillRate),
            fraction: fillRate / 100,
          ),
        ),
        const SizedBox(height: 16),
        DashStatGrid(
          items: [
            DashStat(
              icon: Icons.work_outline,
              value: '${open.length}',
              label: loc.dashStatOpenJobs,
              onTap: () => onNavigate('jobs'),
            ),
            DashStat(
              icon: Icons.how_to_reg_outlined,
              value: '$waiting',
              label: loc.dashStatWaitingApplicants,
              tone: S.tertiary,
              onTap: () => onNavigate('applications'),
            ),
            DashStat(
              icon: Icons.access_time_outlined,
              value: '$hoursToApprove',
              label: loc.dashStatHoursToApprove,
              tone: S.warning,
              onTap: () => onNavigate('hours'),
            ),
            DashStat(
              icon: Icons.groups_outlined,
              value: '$fillRate%',
              label: loc.dashStatFillRate,
              tone: S.green,
              onTap: () => onNavigate('schedule'),
            ),
          ],
        ),
        DashSection(
          title: loc.dashAttention,
          child: (waiting == 0 && hoursToApprove == 0 && stopped == 0)
              ? DashEmptyCard(
                  icon: Icons.verified_outlined,
                  message: loc.dashAttentionNone,
                )
              : Column(
                  children: [
                    if (waiting > 0)
                      DashListTile(
                        icon: Icons.how_to_reg_outlined,
                        title: loc.dashAttentionApplicants(waiting),
                        tone: S.tertiary,
                        onTap: () => onNavigate('applications'),
                      ),
                    if (hoursToApprove > 0)
                      DashListTile(
                        icon: Icons.access_time_outlined,
                        title: loc.dashAttentionHours(hoursToApprove),
                        tone: S.warning,
                        onTap: () => onNavigate('hours'),
                      ),
                    if (stopped > 0)
                      DashListTile(
                        icon: Icons.pause_circle_outline,
                        title: loc.dashAttentionPaused(stopped),
                        tone: S.danger,
                        onTap: () => onNavigate('jobs'),
                      ),
                  ],
                ),
        ),
        DashSection(
          title: loc.dashTodayShifts,
          actionLabel: loc.dashViewAll,
          onAction: () => onNavigate('schedule'),
          child: todays.isEmpty
              ? DashEmptyCard(
                  icon: Icons.event_outlined,
                  message: loc.dashNoShiftsToday,
                  actionLabel: loc.createJob,
                  onAction: () => onNavigate('jobs'),
                )
              : Column(
                  children: [
                    for (final (job, slot) in todays)
                      DashListTile(
                        icon: Icons.schedule_outlined,
                        title: job.name,
                        subtitle:
                            '${hhmm(slot.startMin)} – ${hhmm(slot.endMin)} · ${job.locationName}',
                        trailing: VpBadge(
                          label: job.filled
                              ? loc.fullyStaffed
                              : loc.understaffed,
                          tone: job.filled
                              ? VpBadgeTone.success
                              : VpBadgeTone.alert,
                        ),
                        onTap: () => onNavigate('schedule'),
                      ),
                  ],
                ),
        ),
        DashSection(
          title: loc.dashHiringModes,
          child: DashStatGrid(
            items: [
              DashStat(
                icon: Icons.auto_mode_outlined,
                value: '$autoCount',
                label: loc.dashModeAuto,
                tone: S.accent,
                onTap: () => onNavigate('jobs'),
              ),
              DashStat(
                icon: Icons.pan_tool_alt_outlined,
                value: '$manualCount',
                label: loc.dashModeManual,
                tone: S.sky,
                onTap: () => onNavigate('jobs'),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        DashActionGrid(
          items: [
            DashAction(
              icon: Icons.add_circle_outline,
              label: loc.createJob,
              onTap: () => onNavigate('jobs'),
            ),
            DashAction(
              icon: Icons.checklist_outlined,
              label: loc.tasks,
              onTap: () => onNavigate('tasks'),
            ),
          ],
        ),
      ],
    );
  }
}
