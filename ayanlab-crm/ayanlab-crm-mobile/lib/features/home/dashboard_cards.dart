import 'package:flutter/material.dart';

import '../../app/api/api_client.dart';
import '../../app/data/crm_repo.dart';
import '../../app/models/models.dart';
import '../../app/nav/transitions.dart';
import '../../app/theme/app_theme.dart';
import '../../core/i18n/l10n_context.dart';
import '../feed/feed_page.dart';

/// Shared surface for dashboard widgets. Each profile kind composes its home from these.
class DashboardCard extends StatelessWidget {
  final String title;
  final IconData icon;
  final Widget child;
  final VoidCallback? onTap;
  const DashboardCard({super.key, required this.title, required this.icon, required this.child, this.onTap});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.card,
      borderRadius: BorderRadius.circular(16),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Icon(icon, size: 18, color: AppColors.brand),
                  const SizedBox(width: 8),
                  Expanded(child: Text(title, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w700))),
                  if (onTap != null) Icon(Icons.chevron_right, color: AppColors.muted),
                ],
              ),
              const SizedBox(height: 12),
              child,
            ],
          ),
        ),
      ),
    );
  }
}

class _Stat extends StatelessWidget {
  final String label;
  final String value;
  const _Stat({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(color: AppColors.surface, borderRadius: BorderRadius.circular(12)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            FittedBox(
              fit: BoxFit.scaleDown,
              alignment: Alignment.centerLeft,
              child: Text(value, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w800)),
            ),
            const SizedBox(height: 2),
            Text(label, style: TextStyle(color: AppColors.muted, fontSize: 12)),
          ],
        ),
      ),
    );
  }
}

/// Organization administrators and system administrators: who is on the team and how access is set up.
class TeamOverviewCard extends StatelessWidget {
  const TeamOverviewCard({super.key});

  Future<List<int>> _counts() async {
    final members = await CrmRepo.members();
    final departments = await CrmRepo.departments();
    final profiles = await CrmRepo.accessProfiles();
    return [members.length, departments.length, profiles.length];
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    return DashboardCard(
      title: l.dashTeam,
      icon: Icons.groups_2_outlined,
      child: FutureBuilder<List<int>>(
        future: _counts(),
        builder: (context, snap) {
          if (snap.connectionState != ConnectionState.done) {
            return const Padding(padding: EdgeInsets.all(8), child: LinearProgressIndicator());
          }
          if (snap.hasError || !snap.hasData) {
            return Text(l.dashTeamHint, style: TextStyle(color: AppColors.muted));
          }
          final c = snap.data!;
          return Row(
            children: [
              _Stat(label: l.dashMembers, value: '${c[0]}'),
              const SizedBox(width: 8),
              _Stat(label: l.dashDepartments, value: '${c[1]}'),
              const SizedBox(width: 8),
              _Stat(label: l.dashAccessProfiles, value: '${c[2]}'),
            ],
          );
        },
      ),
    );
  }
}

/// Sales members: open tasks and the next reminders, so the day starts from their own work.
class MyWorkCard extends StatelessWidget {
  const MyWorkCard({super.key});

  Future<({int openTasks, List<Json> reminders})> _load() async {
    final tasks = await CrmRepo.list('/crm/api/activities');
    final reminders = await CrmRepo.list('/crm/api/reminders');
    final open = reminders.where((r) => r['done'] != true).toList()
      ..sort((a, b) => '${a['dueAt'] ?? ''}'.compareTo('${b['dueAt'] ?? ''}'));
    final openTasks = tasks.where((t) => t['done'] != true && t['completed'] != true).length;
    return (openTasks: openTasks, reminders: open.take(3).toList());
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    return DashboardCard(
      title: l.dashMyWork,
      icon: Icons.task_alt_outlined,
      child: FutureBuilder<({int openTasks, List<Json> reminders})>(
        future: _load(),
        builder: (context, snap) {
          if (snap.connectionState != ConnectionState.done) {
            return const Padding(padding: EdgeInsets.all(8), child: LinearProgressIndicator());
          }
          if (snap.hasError || !snap.hasData) {
            return Text(l.homeNoModules, style: TextStyle(color: AppColors.muted));
          }
          final data = snap.data!;
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(children: [
                _Stat(label: l.dashOpenTasks, value: '${data.openTasks}'),
              ]),
              const SizedBox(height: 12),
              Text(l.dashNextReminders, style: TextStyle(color: AppColors.muted, fontSize: 12, fontWeight: FontWeight.w600)),
              const SizedBox(height: 6),
              if (data.reminders.isEmpty)
                Text(l.dashNoReminders, style: TextStyle(color: AppColors.muted))
              else
                for (final r in data.reminders)
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 4),
                    child: Row(
                      children: [
                        Expanded(child: Text('${r['title'] ?? ''}', maxLines: 1, overflow: TextOverflow.ellipsis)),
                        const SizedBox(width: 8),
                        Text(_shortDate(context, r['dueAt']), style: TextStyle(color: AppColors.muted, fontSize: 12)),
                      ],
                    ),
                  ),
            ],
          );
        },
      ),
    );
  }

  static String _shortDate(BuildContext context, Object? iso) {
    final d = DateTime.tryParse('$iso');
    if (d == null) return '';
    return MaterialLocalizations.of(context).formatShortDate(d.toLocal());
  }
}

/// Latest three posts from the feed. Everyone sees it; the attachments shown are only the ones the viewer may read.
class FeedPreviewCard extends StatelessWidget {
  const FeedPreviewCard({super.key});

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    return DashboardCard(
      title: l.dashFeedLatest,
      icon: Icons.forum_outlined,
      onTap: () => Navigator.of(context).push(slideRoute(const FeedPage())),
      child: FutureBuilder<List<Json>>(
        future: CrmRepo.list('/crm/api/feed'),
        builder: (context, snap) {
          if (snap.connectionState != ConnectionState.done) {
            return const Padding(padding: EdgeInsets.all(8), child: LinearProgressIndicator());
          }
          if (snap.hasError || !snap.hasData) {
            final msg = snap.error is ApiException ? (snap.error as ApiException).message : l.dashNoPosts;
            return Text(msg, style: TextStyle(color: AppColors.muted));
          }
          final posts = snap.data!.take(3).toList();
          if (posts.isEmpty) {
            return Text(l.dashNoPosts, style: TextStyle(color: AppColors.muted));
          }
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              for (final p in posts)
                Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: Text('${p['body'] ?? ''}', maxLines: 2, overflow: TextOverflow.ellipsis),
                ),
              Text(l.dashViewFeed, style: TextStyle(color: AppColors.brand, fontWeight: FontWeight.w600)),
            ],
          );
        },
      ),
    );
  }
}
