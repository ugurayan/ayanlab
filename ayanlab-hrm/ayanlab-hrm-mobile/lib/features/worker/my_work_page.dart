import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

import '../../core/widgets/design_system.dart';
import '../../core/widgets/skeleton.dart';
import '../staffing/staffing_theme.dart';
import 'contribute_page.dart';
import 'position_access_page.dart';
import 'onboarding_checklist_page.dart';
import 'required_tasks_page.dart';
import 'shift_detail_page.dart';
import 'worker_models.dart';
import 'worker_store.dart';
import 'package:ayanlab_hrm_mobile/core/l10n/app_localizations.dart';

void _openIncentiveCta(BuildContext context, String cta) {
  final lower = cta.toLowerCase();
  if (lower.contains('refer')) {
    Navigator.of(context).pushNamed('/referrals');
  } else if (lower.contains('onboarding')) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(builder: (_) => const OnboardingChecklistPage()),
    );
  } else if (lower.contains('contribute')) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(builder: (_) => const ContributePage()),
    );
  } else {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('$cta (mock)')),
    );
  }
}

/// Worker "My work" hub — Stitch tabbed layout (access / earnings / shifts).
class MyWorkPage extends StatelessWidget {
  const MyWorkPage({super.key});

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;
    final store = context.watch<WorkerStore>();
    if (store.loading) return const SkeletonList(itemCount: 4);

    return ColoredBox(
      color: S.surface(context),
      child: DefaultTabController(
        length: 3,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
              child: Text(
                loc.myWork,
                style: S.section(context).copyWith(fontSize: 22),
              ),
            ),
            TabBar(
              tabs: [
                Tab(text: AppLocalizations.of(context)!.uiShiftAccess),
                Tab(text: AppLocalizations.of(context)!.uiEarnings),
                Tab(text: AppLocalizations.of(context)!.uiMyShifts),
              ],
            ),
            Expanded(
              child: TabBarView(
                children: [
                  _ShiftAccessTab(store: store),
                  _EarningsTab(store: store),
                  _MyShiftsTab(store: store),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ShiftAccessTab extends StatelessWidget {
  const _ShiftAccessTab({required this.store});

  final WorkerStore store;

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;
    final counts = store.accessCounts;
    final openTasks = store.requiredTasks.where((t) => !t.done).length;
    final eligible = store.access
        .where((a) => a.state == AccessState.eligible)
        .toList();

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
      children: [
        VpCard(
          child: Column(
            children: [
              _AccessRow(
                label: loc.uiAvailable,
                value: counts[AccessState.available] ?? 0,
                tone: VpBadgeTone.neutral,
              ),
              Divider(height: 20, color: S.line(context)),
              _AccessRow(
                label: loc.uiEligible,
                value: counts[AccessState.eligible] ?? 0,
                tone: VpBadgeTone.success,
              ),
              Divider(height: 20, color: S.line(context)),
              _AccessRow(
                label: loc.uiNeedFurtherReview,
                value: (counts[AccessState.inReview] ?? 0) +
                    (counts[AccessState.needsMoreInfo] ?? 0),
                tone: VpBadgeTone.pending,
              ),
              Divider(height: 20, color: S.line(context)),
              _AccessRow(
                label: loc.uiNotEligible,
                value: counts[AccessState.notEligible] ?? 0,
                tone: VpBadgeTone.alert,
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        Material(
          color: Colors.transparent,
          child: InkWell(
            borderRadius: BorderRadius.circular(14),
            onTap: () => Navigator.of(context).push(
              MaterialPageRoute<void>(
                builder: (_) => const RequiredTasksPage(),
              ),
            ),
            child: Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: S.accent,
                borderRadius: BorderRadius.circular(14),
              ),
              child: Row(
                children: [
                  const Icon(Icons.checklist_rtl, color: Colors.white),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      openTasks == 0
                          ? AppLocalizations.of(context)!.uiRequiredTasksYouReAll
                          : loc.requiredTasksStepsLeft(openTasks),
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w600,
                        height: 1.3,
                      ),
                    ),
                  ),
                  const Icon(Icons.chevron_right, color: Colors.white),
                ],
              ),
            ),
          ),
        ),
        const SizedBox(height: 18),
        Text(loc.uiEligiblePositions, style: S.section(context)),
        const SizedBox(height: 8),
        if (eligible.isEmpty)
          Text(loc.uiNoEligiblePositionsYet, style: S.caption(context))
        else
          for (final item in eligible) ...[
            VpCard(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          item.name,
                          style: S.body(context)
                              .copyWith(fontWeight: FontWeight.w700),
                        ),
                        Text(
                          loc.avgHourly(formatHourly(item.avgHourlyCents)),
                          style: S.caption(context),
                        ),
                      ],
                    ),
                  ),
                  VpBadge(
                    label: loc.statusOpen,
                    tone: VpBadgeTone.success,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 8),
          ],
        const SizedBox(height: 8),
        TextButton(
          onPressed: () => Navigator.of(context).push(
            MaterialPageRoute<void>(builder: (_) => const _AccessPage()),
          ),
          child: Text(loc.uiSeeAllPositionAccess),
        ),
      ],
    );
  }
}

class _AccessRow extends StatelessWidget {
  const _AccessRow({
    required this.label,
    required this.value,
    required this.tone,
  });

  final String label;
  final int value;
  final VpBadgeTone tone;

  @override
  Widget build(BuildContext context) {
    final color = switch (tone) {
      VpBadgeTone.success => S.green,
      VpBadgeTone.pending => S.warning,
      VpBadgeTone.alert => S.danger,
      VpBadgeTone.info => S.accent,
      VpBadgeTone.neutral => S.ink(context),
    };
    return Row(
      children: [
        Expanded(
          child: Text(
            label,
            style: S.body(context).copyWith(color: color, fontWeight: FontWeight.w600),
          ),
        ),
        Text(
          '($value)',
          style: S.mono(context).copyWith(color: color, fontWeight: FontWeight.w700),
        ),
      ],
    );
  }
}

class _EarningsTab extends StatelessWidget {
  const _EarningsTab({required this.store});

  final WorkerStore store;

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;
    final earnings = store.earnings;
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
      children: [
        VpCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                earnings?.monthLabel ?? loc.thisMonth,
                style: S.caption(context),
              ),
              const SizedBox(height: 4),
              Text(
                formatMoney(earnings?.earnedCents ?? 0),
                style: S.section(context).copyWith(fontSize: 28),
              ),
              const SizedBox(height: 4),
              Text(
                loc.pendingAmount(formatMoney(earnings?.pendingCents ?? 0)),
                style: S.caption(context),
              ),
            ],
          ),
        ),
        if (earnings != null) ...[
          const SizedBox(height: 12),
          for (final card in earnings.incentiveCards) ...[
            VpCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    card.title,
                    style: S.body(context).copyWith(fontWeight: FontWeight.w700),
                  ),
                  Text(card.subtitle, style: S.caption(context)),
                  Align(
                    alignment: Alignment.centerLeft,
                    child: TextButton(
                      onPressed: () => _openIncentiveCta(context, card.cta),
                      child: Text(card.cta),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 8),
          ],
        ],
      ],
    );
  }
}

class _MyShiftsTab extends StatelessWidget {
  const _MyShiftsTab({required this.store});

  final WorkerStore store;

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;
    final upcoming = store.upcomingBookings;
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
      children: [
        if (upcoming.isEmpty)
          Text(loc.uiNoUpcomingShiftsYet, style: S.caption(context))
        else
          for (final booking in upcoming) ...[
            _BookingRow(booking: booking),
            const SizedBox(height: 8),
          ],
        const SizedBox(height: 12),
        Text(loc.uiSkillsQuizzes, style: S.section(context)),
        const SizedBox(height: 8),
        VpCard(
          onTap: () => Navigator.of(context).push(
            MaterialPageRoute<void>(builder: (_) => const _SkillsQuizzesPage()),
          ),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  loc.categoriesQuizzes(store.skillCategories.length, store.quizzes.length),
                  style: S.body(context),
                ),
              ),
              Icon(Icons.chevron_right, color: S.muted(context)),
            ],
          ),
        ),
      ],
    );
  }
}

class _BookingRow extends StatelessWidget {
  const _BookingRow({required this.booking});

  final WorkerBooking booking;

  @override
  Widget build(BuildContext context) {
    final store = context.read<WorkerStore>();
    final shift = store.shiftById(booking.shiftId);
    if (shift == null) return const SizedBox.shrink();
    final loc = AppLocalizations.of(context)!;
    final (badge, tone) = switch (booking.status) {
      BookingStatus.checkedIn => (loc.badgeCheckedIn, VpBadgeTone.success),
      BookingStatus.pendingEmployer => (loc.badgePendingHire, VpBadgeTone.pending),
      BookingStatus.booked => (
          _checkInWindowLabel(loc, shift.startsAt),
          VpBadgeTone.info,
        ),
      _ => ('', VpBadgeTone.neutral),
    };
    return VpCard(
      onTap: () => Navigator.of(context).push(
        MaterialPageRoute<void>(
          builder: (_) => ShiftDetailPage(shiftId: shift.id),
        ),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  shift.position,
                  style: S.body(context).copyWith(fontWeight: FontWeight.w700),
                ),
                Text(
                  '${DateFormat('EEE MMM d · HH:mm').format(shift.startsAt)} · ${shift.employer}',
                  style: S.caption(context),
                ),
                if (badge.isNotEmpty) ...[
                  const SizedBox(height: 8),
                  VpBadge(label: badge, tone: tone),
                ],
              ],
            ),
          ),
          Icon(Icons.chevron_right, color: S.muted(context)),
        ],
      ),
    );
  }

  String _checkInWindowLabel(AppLocalizations loc, DateTime startsAt) {
    final mins = startsAt.difference(DateTime.now()).inMinutes;
    if (mins <= 15 && mins >= -15) return loc.uiCheckInOpen;
    if (mins > 15 && mins <= 24 * 60) return loc.badgeUpcoming;
    return loc.badgeBooked;
  }
}

class _AccessPage extends StatelessWidget {
  const _AccessPage();

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;
    final store = context.watch<WorkerStore>();
    return Scaffold(
      backgroundColor: S.surface(context),
      appBar: AppBar(
        backgroundColor: S.surface(context),
        foregroundColor: S.ink(context),
        elevation: 0,
        title: Text(loc.uiPositionAccess, style: S.title(context)),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          for (final item in store.access) ...[
            VpCard(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              child: ListTile(
                contentPadding: EdgeInsets.zero,
                title: Text(
                  item.name,
                  style: S.body(context).copyWith(fontWeight: FontWeight.w700),
                ),
                subtitle: Text(
                  '${loc.avgHourly(formatHourly(item.avgHourlyCents))} · ${accessStateLabel(loc, item.state)}',
                  style: S.caption(context),
                ),
                trailing: item.state == AccessState.needsMoreInfo ||
                        item.state == AccessState.available
                    ? TextButton(
                        onPressed: () => Navigator.of(context).push(
                          MaterialPageRoute<void>(
                            builder: (_) =>
                                RequiredTasksPage(positionName: item.name),
                          ),
                        ),
                        child: Text(loc.tasks),
                      )
                    : null,
              ),
            ),
            const SizedBox(height: 8),
          ],
        ],
      ),
    );
  }
}

class _SkillsQuizzesPage extends StatelessWidget {
  const _SkillsQuizzesPage();

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;
    final store = context.watch<WorkerStore>();
    return Scaffold(
      backgroundColor: S.surface(context),
      appBar: AppBar(
        backgroundColor: S.surface(context),
        foregroundColor: S.ink(context),
        elevation: 0,
        title: Text(loc.uiSkillsQuizzes, style: S.title(context)),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(loc.uiSkillCategories, style: S.section(context)),
          for (final c in store.skillCategories)
            ListTile(
              contentPadding: EdgeInsets.zero,
              title: Text(c.name),
              subtitle: Text(
                '${loc.skillsCount(c.skillCount)}${c.locked ? ' · ${loc.statusLocked}' : ''}',
              ),
              trailing: c.locked ? const Icon(Icons.lock_outline) : null,
            ),
          const SizedBox(height: 16),
          Text(loc.uiQuizzes, style: S.section(context)),
          for (final q in store.quizzes)
            ListTile(
              contentPadding: EdgeInsets.zero,
              title: Text(q.name),
              subtitle: Text(
                q.passed == true
                    ? loc.passedScore(q.attemptScore ?? 0, q.passScore)
                    : loc.passScore(q.passScore),
              ),
              trailing: TextButton(
                onPressed: () {
                  store.attemptQuiz(q.id, q.passScore);
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text(loc.mockTagged(loc.quizMarkedPassed(q.name)))),
                  );
                },
                child: Text(loc.uiTake),
              ),
            ),
        ],
      ),
    );
  }
}
