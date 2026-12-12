import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/l10n/app_localizations.dart';
import '../../core/state/app_state.dart';
import '../../core/widgets/design_system.dart';
import '../staffing/staffing_theme.dart';
import '../worker/required_tasks_page.dart';
import '../worker/worker_models.dart';
import '../worker/worker_store.dart';
import 'dashboard_widgets.dart';

/// Worker / staff dashboard: next shift, to-dos, earnings and quick actions.
class WorkerDashboardPage extends StatelessWidget {
  const WorkerDashboardPage({super.key, required this.onNavigate});

  /// Switches the shell to another menu destination by id.
  final ValueChanged<String> onNavigate;

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;
    final session = context.watch<SessionNotifier>();
    final store = context.watch<WorkerStore>();

    final now = DateTime.now();
    final weekEnd = now.add(const Duration(days: 7));
    final upcoming = [
      for (final b in store.upcomingBookings)
        if (store.shiftById(b.shiftId) != null) (b, store.shiftById(b.shiftId)!),
    ]..sort((a, b) => a.$2.startsAt.compareTo(b.$2.startsAt));
    final nextUp = upcoming.isEmpty ? null : upcoming.first;

    final weekHours = upcoming
        .where((e) => e.$2.startsAt.isBefore(weekEnd))
        .fold<double>(
          0,
          (sum, e) => sum + e.$2.endsAt.difference(e.$2.startsAt).inMinutes / 60,
        );

    final pendingTasks = store.requiredTasks.where((t) => !t.done).toList();
    final recent = [...store.notifications]
      ..sort((a, b) => b.createdAt.compareTo(a.createdAt));
    final percent = store.profileStrengthPercent;
    final pendingCents = store.earnings?.pendingCents ?? 0;

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        DashHero(
          title: loc.homeGreeting(session.name),
          subtitle: loc.dashWorkerSubtitle,
          footer: DashHeroProgress(
            label: loc.dashProfileStrength(percent),
            fraction: percent / 100,
          ),
        ),
        const SizedBox(height: 16),
        DashStatGrid(
          items: [
            DashStat(
              icon: Icons.event_available_outlined,
              value: '${upcoming.length}',
              label: loc.dashStatUpcoming,
              onTap: () => onNavigate('my-work'),
            ),
            DashStat(
              icon: Icons.schedule_outlined,
              value: '${weekHours.toStringAsFixed(1)} h',
              label: loc.dashStatHoursWeek,
              tone: S.sky,
              onTap: () => onNavigate('my-work'),
            ),
            DashStat(
              icon: Icons.payments_outlined,
              value: formatMoney(pendingCents),
              label: loc.dashStatPendingPay,
              tone: S.green,
              onTap: () => onNavigate('my-work'),
            ),
            DashStat(
              icon: Icons.work_outline,
              value: '${store.openJobs().length}',
              label: loc.dashStatOpenJobs,
              tone: S.tertiary,
              onTap: () => onNavigate('jobs'),
            ),
          ],
        ),
        DashSection(
          title: loc.dashNextShift,
          child: nextUp == null
              ? DashEmptyCard(
                  icon: Icons.event_busy_outlined,
                  message: loc.dashNoNextShift,
                  hint: loc.dashNoNextShiftHint,
                  actionLabel: loc.findShifts,
                  onAction: () => onNavigate('shifts'),
                )
              : _NextShiftCard(
                  loc: loc,
                  shift: nextUp.$2,
                  status: nextUp.$1.status,
                  onTap: () => onNavigate('my-work'),
                ),
        ),
        DashSection(
          title: loc.dashActionNeeded,
          child: pendingTasks.isEmpty
              ? DashEmptyCard(
                  icon: Icons.task_alt_outlined,
                  message: loc.dashActionNone,
                )
              : Column(
                  children: [
                    for (final task in pendingTasks.take(3))
                      DashListTile(
                        icon: _taskIcon(task.kind),
                        title: task.title,
                        subtitle: _taskKindLabel(loc, task.kind),
                        tone: S.warning,
                        onTap: () => Navigator.of(context).push(
                          MaterialPageRoute<void>(
                            builder: (_) => const RequiredTasksPage(),
                          ),
                        ),
                      ),
                  ],
                ),
        ),
        DashSection(
          title: loc.homeQuickActions,
          child: DashActionGrid(
            items: [
              DashAction(
                icon: Icons.search_rounded,
                label: loc.dashQuickFindShifts,
                onTap: () => onNavigate('shifts'),
              ),
              DashAction(
                icon: Icons.card_giftcard_outlined,
                label: loc.dashQuickRefer,
                onTap: () => Navigator.of(context).pushNamed('/referrals'),
              ),
              DashAction(
                icon: Icons.volunteer_activism_outlined,
                label: loc.dashQuickContribute,
                onTap: () => Navigator.of(context).pushNamed('/contribute'),
              ),
              DashAction(
                icon: Icons.chat_bubble_outline,
                label: loc.messages,
                onTap: () => onNavigate('messages'),
              ),
            ],
          ),
        ),
        DashSection(
          title: loc.dashRecentActivity,
          actionLabel: loc.dashViewAll,
          onAction: () => onNavigate('notifications'),
          child: Column(
            children: [
              for (final n in recent.take(3))
                DashListTile(
                  icon: n.read
                      ? Icons.notifications_none_rounded
                      : Icons.notifications_active_outlined,
                  title: n.title,
                  subtitle: n.body,
                  tone: n.read ? S.muted(context) : S.accent,
                  onTap: () => onNavigate('notifications'),
                ),
            ],
          ),
        ),
      ],
    );
  }

  IconData _taskIcon(String kind) {
    switch (kind) {
      case 'quiz':
        return Icons.quiz_outlined;
      case 'skill':
        return Icons.psychology_outlined;
      case 'certificate':
        return Icons.workspace_premium_outlined;
      case 'attire':
        return Icons.checkroom_outlined;
      default:
        return Icons.assignment_outlined;
    }
  }

  String _taskKindLabel(AppLocalizations loc, String kind) {
    switch (kind) {
      case 'quiz':
        return loc.taskKindQuiz;
      case 'skill':
        return loc.taskKindSkill;
      case 'certificate':
        return loc.taskKindCertificate;
      case 'attire':
        return loc.taskKindAttire;
      default:
        return loc.taskKindOnboarding;
    }
  }
}

class _NextShiftCard extends StatelessWidget {
  const _NextShiftCard({
    required this.loc,
    required this.shift,
    required this.status,
    required this.onTap,
  });

  final AppLocalizations loc;
  final WorkerShift shift;
  final BookingStatus status;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final start = shift.startsAt;
    final when =
        '${start.day.toString().padLeft(2, '0')}/${start.month.toString().padLeft(2, '0')} '
        '${start.hour.toString().padLeft(2, '0')}:${start.minute.toString().padLeft(2, '0')}';
    final checkInOpen = start.subtract(const Duration(minutes: 15));

    return VpCard(
      onTap: onTap,
      padding: const EdgeInsets.all(14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  shift.position,
                  style: S.section(context),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              VpBadge(
                label: bookingStatusLabel(loc, status),
                tone: status == BookingStatus.booked
                    ? VpBadgeTone.success
                    : VpBadgeTone.pending,
              ),
            ],
          ),
          const SizedBox(height: 6),
          Text(
            '${shift.employer} · ${shift.location}',
            style: S.caption(context),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              Icon(Icons.schedule_outlined, size: 16, color: S.muted(context)),
              const SizedBox(width: 6),
              Expanded(child: Text(when, style: S.mono(context))),
            ],
          ),
          const SizedBox(height: 4),
          Text(
            loc.dashCheckInAt(
              '${checkInOpen.hour.toString().padLeft(2, '0')}:${checkInOpen.minute.toString().padLeft(2, '0')}',
            ),
            style: S.caption(context),
          ),
        ],
      ),
    );
  }
}

String bookingStatusLabel(AppLocalizations loc, BookingStatus status) {
  switch (status) {
    case BookingStatus.booked:
      return loc.statusBooked;
    case BookingStatus.pendingEmployer:
      return loc.statusAwaitingApproval;
    case BookingStatus.checkedIn:
      return loc.statusCheckedIn;
    case BookingStatus.completed:
      return loc.statusCompleted;
    case BookingStatus.noShow:
      return loc.statusNoShow;
    case BookingStatus.cancelledByWorker:
    case BookingStatus.cancelledByEmployer:
      return loc.statusCancelled;
  }
}
