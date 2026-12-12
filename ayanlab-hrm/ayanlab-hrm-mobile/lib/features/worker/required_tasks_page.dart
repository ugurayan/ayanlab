import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../staffing/staffing_theme.dart';
import 'worker_store.dart';
import 'package:ayanlab_hrm_mobile/core/l10n/app_localizations.dart';

/// Position required tasks (FR-ACC-004) — mock.
class RequiredTasksPage extends StatelessWidget {
  const RequiredTasksPage({super.key, this.positionName});

  final String? positionName;

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;
    final store = context.watch<WorkerStore>();
    final tasks = store.requiredTasks;

    return Scaffold(
      backgroundColor: S.bg(context),
      appBar: AppBar(
        backgroundColor: S.bg(context),
        foregroundColor: S.ink(context),
        elevation: 0,
        title: Text(loc.uiRequiredTasks, style: S.title(context)),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
        children: [
          Text(
            positionName == null
                ? loc.requiredTasksIntro
                : loc.tasksFor(positionName!),
            style: S.caption(context),
          ),
          const SizedBox(height: 12),
          for (final task in tasks) ...[
            ListTile(
              contentPadding: EdgeInsets.zero,
              leading: Icon(
                task.done ? Icons.check_circle : Icons.radio_button_unchecked,
                color: task.done ? S.green : S.muted(context),
              ),
              title: Text(
                task.title,
                style: S.body(context).copyWith(fontWeight: FontWeight.w600),
              ),
              subtitle: Text(task.kind, style: S.caption(context)),
              trailing: task.done
                  ? null
                  : TextButton(
                      onPressed: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(loc.mockTagged(loc.openFlow(task.kind))),
                          ),
                        );
                      },
                      child: Text(loc.uiStart),
                    ),
            ),
            Divider(color: S.line(context)),
          ],
        ],
      ),
    );
  }
}
