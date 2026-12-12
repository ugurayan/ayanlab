import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

import '../../core/widgets/design_system.dart';
import '../../core/widgets/skeleton.dart';
import '../staffing/staffing_theme.dart';
import 'required_tasks_page.dart';
import 'shift_detail_page.dart';
import 'shift_filters_sheet.dart';
import 'worker_models.dart';
import 'worker_store.dart';
import 'package:ayanlab_hrm_mobile/core/l10n/app_localizations.dart';

/// Find shifts list — Stitch Cobalt Crisp layout.
class FindShiftsPage extends StatelessWidget {
  const FindShiftsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;
    final store = context.watch<WorkerStore>();
    if (store.loading) {
      return const SkeletonList();
    }

    final shifts = store.filteredShifts;
    final grouped = <String, List<WorkerShift>>{};
    final fmt = DateFormat('EEEE, MMM d');
    for (final s in shifts) {
      final key = fmt.format(s.startsAt);
      grouped.putIfAbsent(key, () => []).add(s);
    }

    final openTasks =
        store.requiredTasks.where((t) => !t.done).length;

    return ColoredBox(
      color: S.surface(context),
      child: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
        children: [
          Text(
            loc.dashQuickFindShifts,
            style: S.section(context).copyWith(fontSize: 22),
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              _FilterChip(
                label: store.selectedShiftTypes.isEmpty
                    ? loc.uiAllShiftTypes
                    : loc.countTypes(store.selectedShiftTypes.length),
                onTap: () => showShiftTypeFilter(context),
              ),
              _FilterChip(
                label: store.selectedPositionIds.isEmpty
                    ? loc.uiAllPositions
                    : loc.countPositions(store.selectedPositionIds.length),
                onTap: () => showPositionFilter(context),
              ),
              _FilterChip(
                label: loc.uiFilter,
                icon: Icons.tune,
                badgeCount: _activeFilterCount(store),
                onTap: () => showAdvancedFilters(context),
              ),
              if (_activeFilterCount(store) > 0)
                TextButton(
                  onPressed: store.clearShiftFilters,
                  child: Text(loc.uiClear),
                ),
            ],
          ),
          const SizedBox(height: 14),
          VpPromoBanner(
            title: loc.uiSetYourselfUpForSuccess,
            subtitle: openTasks > 0
                ? loc.requiredTasksUnlock(openTasks)
                : loc.uiAccessHigherPayingShiftsBy,
            cta: loc.uiStart,
            onPressed: () => Navigator.of(context).push(
              MaterialPageRoute<void>(
                builder: (_) => const RequiredTasksPage(),
              ),
            ),
          ),
          const SizedBox(height: 18),
          if (shifts.isEmpty)
            Padding(
              padding: const EdgeInsets.only(top: 48),
              child: Column(
                children: [
                  Icon(Icons.search_off, size: 48, color: S.muted(context)),
                  const SizedBox(height: 12),
                  Text(loc.uiNoShiftsMatchYourFilters, style: S.body(context)),
                ],
              ),
            )
          else
            for (final entry in grouped.entries) ...[
              Text(
                entry.key,
                style: S.body(context).copyWith(fontWeight: FontWeight.w700),
              ),
              const SizedBox(height: 8),
              for (final shift in entry.value) ...[
                _ShiftTile(
                  shift: shift,
                  onTap: () => Navigator.of(context).push(
                    MaterialPageRoute<void>(
                      builder: (_) => ShiftDetailPage(shiftId: shift.id),
                    ),
                  ),
                ),
                const SizedBox(height: 10),
              ],
              const SizedBox(height: 8),
            ],
        ],
      ),
    );
  }

  int _activeFilterCount(WorkerStore store) {
    var n = 0;
    if (store.selectedPositionIds.isNotEmpty) n++;
    if (store.selectedShiftTypes.isNotEmpty) n++;
    if (store.selectedTimeBlocks.isNotEmpty) n++;
    if (store.maxMiles != 50) n++;
    return n;
  }
}

class _FilterChip extends StatelessWidget {
  const _FilterChip({
    required this.label,
    this.icon,
    this.badgeCount = 0,
    required this.onTap,
  });

  final String label;
  final IconData? icon;
  final int badgeCount;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(999),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(
          color: S.bg(context),
          border: Border.all(color: S.line(context)),
          borderRadius: BorderRadius.circular(999),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (icon != null) ...[
              Icon(icon, size: 16, color: S.ink(context)),
              const SizedBox(width: 6),
            ],
            Text(
              label,
              style: S.caption(context).copyWith(color: S.ink(context)),
            ),
            if (badgeCount > 0) ...[
              const SizedBox(width: 6),
              Container(
                width: 18,
                height: 18,
                alignment: Alignment.center,
                decoration: const BoxDecoration(
                  color: S.accent,
                  shape: BoxShape.circle,
                ),
                child: Text(
                  '$badgeCount',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 10,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _ShiftTile extends StatelessWidget {
  const _ShiftTile({required this.shift, required this.onTap});

  final WorkerShift shift;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;
    final durationHrs =
        shift.endsAt.difference(shift.startsAt).inMinutes / 60.0;
    final time =
        '${DateFormat('hh:mm a').format(shift.startsAt)} - ${DateFormat('hh:mm a').format(shift.endsAt)} (${durationHrs.toStringAsFixed(durationHrs.truncateToDouble() == durationHrs ? 0 : 1)}hr)';

    return VpCard(
      onTap: onTap,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Text(
                  shift.position,
                  style: S.body(context).copyWith(fontWeight: FontWeight.w700),
                ),
              ),
              Text(
                formatMoney(shift.totalCents),
                style: S.mono(context).copyWith(fontWeight: FontWeight.w700),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Text(time, style: S.caption(context)),
          Text(
            '${shift.employer} · ${shift.location}',
            style: S.caption(context),
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              if (shift.requiresApproval)
                VpBadge(
                  label: loc.uiNeedsApproval2,
                  tone: VpBadgeTone.info,
                  icon: Icons.lock_outline,
                )
              else
                VpBadge(
                  label: loc.uiEligibleReadyToBook,
                  tone: VpBadgeTone.success,
                  icon: Icons.check_circle_outline,
                ),
              const Spacer(),
              Text(
                formatHourly(shift.hourlyCents),
                style: S.caption(context).copyWith(fontWeight: FontWeight.w600),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
