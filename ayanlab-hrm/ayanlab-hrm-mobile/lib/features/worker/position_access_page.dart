import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../staffing/staffing_theme.dart';
import 'required_tasks_page.dart';
import 'worker_models.dart';
import 'worker_store.dart';
import 'package:ayanlab_hrm_mobile/core/l10n/app_localizations.dart';

/// Position access counters + lists (M3-11).
class PositionAccessPage extends StatelessWidget {
  const PositionAccessPage({super.key, this.embedded = false});

  final bool embedded;

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;
    final store = context.watch<WorkerStore>();
    final counts = store.accessCounts;

    final body = ListView(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
      children: [
        _CountRow(
          label: loc.uiAvailable,
          count: counts[AccessState.available] ?? 0,
          onTap: () => _openList(context, AccessState.available),
        ),
        _CountRow(
          label: loc.uiEligible,
          count: counts[AccessState.eligible] ?? 0,
          onTap: () => _openList(context, AccessState.eligible),
        ),
        _CountRow(
          label: loc.uiNeedFurtherReview,
          count: (counts[AccessState.inReview] ?? 0) +
              (counts[AccessState.needsMoreInfo] ?? 0),
          onTap: () => _openList(context, AccessState.inReview),
        ),
        _CountRow(
          label: loc.uiNotEligible,
          count: counts[AccessState.notEligible] ?? 0,
          onTap: () => _openList(context, AccessState.notEligible),
        ),
        const SizedBox(height: 16),
        FilledButton(
          onPressed: () => Navigator.of(context).push(
            MaterialPageRoute<void>(
              builder: (_) => const RequiredTasksPage(),
            ),
          ),
          style: FilledButton.styleFrom(
            backgroundColor: const Color(0xFF0037B0),
            minimumSize: const Size.fromHeight(48),
          ),
          child: Text(loc.uiRequiredTasks),
        ),
        const SizedBox(height: 16),
        Text(loc.uiMyPositions, style: S.section(context)),
        const SizedBox(height: 8),
        Text(
          loc.uiExploreManageAndGetApproved,
          style: S.caption(context),
        ),
      ],
    );

    if (embedded) return body;
    return Scaffold(
      backgroundColor: S.bg(context),
      appBar: AppBar(
        title: Text(loc.uiShiftAccess, style: S.title(context)),
        backgroundColor: S.bg(context),
        foregroundColor: S.ink(context),
        elevation: 0,
      ),
      body: body,
    );
  }

  void _openList(BuildContext context, AccessState state) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => _AccessListPage(state: state),
      ),
    );
  }
}

class _CountRow extends StatelessWidget {
  const _CountRow({
    required this.label,
    required this.count,
    required this.onTap,
  });

  final String label;
  final int count;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      title: Text(label, style: S.body(context)),
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            '$count',
            style: S.body(context).copyWith(fontWeight: FontWeight.w700),
          ),
          const Icon(Icons.chevron_right),
        ],
      ),
      onTap: onTap,
    );
  }
}

class _AccessListPage extends StatelessWidget {
  const _AccessListPage({required this.state});

  final AccessState state;

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;
    final store = context.watch<WorkerStore>();
    final items = [
      for (final a in store.access)
        if (a.state == state ||
            (state == AccessState.inReview &&
                a.state == AccessState.needsMoreInfo))
          a,
    ];

    return Scaffold(
      backgroundColor: S.bg(context),
      appBar: AppBar(
        title: Text(accessStateLabel(loc, state), style: S.title(context)),
        backgroundColor: S.bg(context),
        foregroundColor: S.ink(context),
        elevation: 0,
      ),
      body: items.isEmpty
          ? Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Text(
                  loc.uiNoApplicationsNeedActionRight,
                  textAlign: TextAlign.center,
                  style: S.caption(context),
                ),
              ),
            )
          : ListView.separated(
              padding: const EdgeInsets.all(16),
              itemCount: items.length,
              separatorBuilder: (_, __) => const Divider(height: 1),
              itemBuilder: (context, i) {
                final a = items[i];
                return ListTile(
                  title: Text(a.name),
                  subtitle: Text(loc.avgHourly(formatHourly(a.avgHourlyCents))),
                  trailing: a.reasonCode == null
                      ? null
                      : Text(a.reasonCode!, style: S.caption(context)),
                );
              },
            ),
    );
  }

}

/// Localized label for an access state (shown on position rows and lists).
String accessStateLabel(AppLocalizations loc, AccessState s) {
  switch (s) {
    case AccessState.available:
      return loc.uiAvailable;
    case AccessState.eligible:
      return loc.uiEligible;
    case AccessState.inReview:
    case AccessState.needsMoreInfo:
    case AccessState.applied:
      return loc.uiNeedFurtherReview;
    case AccessState.notEligible:
      return loc.uiNotEligible;
  }
}
