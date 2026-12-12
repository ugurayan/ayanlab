import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'staffing_chrome.dart';
import 'staffing_store.dart';
import 'staffing_theme.dart';
import 'package:ayanlab_hrm_mobile/core/l10n/app_localizations.dart';

class HoursPage extends StatelessWidget {
  const HoursPage({super.key, this.embedded = false});

  /// When true (bottom tab), omit the back-leading AppBar chrome.
  final bool embedded;

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;
    final store = context.watch<StaffingStore>();
    final pending = store.hours.where((entry) => !entry.approved).toList();
    final approved = store.hours.where((entry) => entry.approved).toList();
    final pendingHours =
        pending.fold<double>(0, (sum, entry) => sum + entry.hours);
    final approvedHours =
        approved.fold<double>(0, (sum, entry) => sum + entry.hours);

    final body = _HoursBody(
      pending: pending,
      approved: approved,
      pendingHours: pendingHours,
      approvedHours: approvedHours,
    );

    if (embedded) {
      return Column(
        children: [
          if (pending.isNotEmpty)
            Align(
              alignment: Alignment.centerRight,
              child: TextButton(
                onPressed: store.approvePending,
                child: Text(loc.uiApproveAll),
              ),
            ),
          Expanded(child: body),
        ],
      );
    }

    return Scaffold(
      backgroundColor: S.bg(context),
      appBar: AppBar(
        backgroundColor: S.bg(context),
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        scrolledUnderElevation: 0,
        leading: IconButton(
          onPressed: () => Navigator.of(context).maybePop(),
          icon: const Icon(Icons.arrow_back),
          color: S.ink(context),
          tooltip: loc.uiBack,
        ),
        title: Text(loc.uiHoursApproval, style: S.title(context)),
        actions: [
          if (pending.isNotEmpty)
            TextButton(
              onPressed: store.approvePending,
              child: Text(loc.uiApproveAll),
            ),
        ],
      ),
      body: body,
    );
  }
}

class _HoursBody extends StatelessWidget {
  const _HoursBody({
    required this.pending,
    required this.approved,
    required this.pendingHours,
    required this.approvedHours,
  });

  final List<HourEntry> pending;
  final List<HourEntry> approved;
  final double pendingHours;
  final double approvedHours;

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
      children: [
        Row(
          children: [
            _Stat(
              label: loc.photoStatusApproved,
              value: AppLocalizations.of(context)!.hoursValue(approvedHours.toStringAsFixed(1)),
            ),
            const SizedBox(width: 8),
            _Stat(
              label: loc.statusPending,
              value: AppLocalizations.of(context)!.hoursValue(pendingHours.toStringAsFixed(1)),
            ),
          ],
        ),
        const SizedBox(height: 20),
        Text(loc.uiNeedsApproval, style: S.section(context)),
        const SizedBox(height: 4),
        const Hairline(),
        if (pending.isEmpty)
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 16),
            child: Text(loc.uiNothingWaiting, style: S.caption(context)),
          )
        else
          for (final entry in pending) _HourRow(entry: entry),
        const SizedBox(height: 20),
        Text(loc.photoStatusApproved, style: S.section(context)),
        const SizedBox(height: 4),
        const Hairline(),
        if (approved.isEmpty)
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 16),
            child: Text(loc.uiNoApprovedHoursYet, style: S.caption(context)),
          )
        else
          for (final entry in approved) _HourRow(entry: entry),
      ],
    );
  }
}

class _Stat extends StatelessWidget {
  const _Stat({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          color: S.bg(context),
          border: Border.all(color: S.line(context)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(value, style: S.section(context).copyWith(fontSize: 20)),
            const SizedBox(height: 2),
            Text(label, style: S.caption(context)),
          ],
        ),
      ),
    );
  }
}

class _HourRow extends StatelessWidget {
  const _HourRow({required this.entry});

  final HourEntry entry;

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 12),
          child: Row(
            children: [
              Initials(name: entry.worker, radius: 20),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      entry.worker,
                      style: S.body(context).copyWith(fontWeight: FontWeight.w600),
                    ),
                    Text(
                      '${weekdayShort(entry.date)} ${entry.date.day} ${monthShort(entry.date)} · ${entry.role}',
                      style: S.caption(context),
                    ),
                    Text(
                      '${entry.time} · ${AppLocalizations.of(context)!.hoursValue(entry.hours.toStringAsFixed(1))}',
                      style: S.caption(context),
                    ),
                  ],
                ),
              ),
              if (!entry.approved)
                TextButton(
                  onPressed: () =>
                      context.read<StaffingStore>().approveHour(entry.id),
                  child: Text(loc.uiApprove),
                )
              else
                Icon(Icons.check_circle, color: S.green, size: 20),
            ],
          ),
        ),
        const Hairline(),
      ],
    );
  }
}
