import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

import '../staffing/staffing_theme.dart';
import 'attire_page.dart';
import 'position_access_page.dart';
import 'worker_store.dart';
import 'package:ayanlab_hrm_mobile/core/l10n/app_localizations.dart';

/// Notifications list + deep links (M3-20).
class WorkerNotificationsPage extends StatelessWidget {
  const WorkerNotificationsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;
    final store = context.watch<WorkerStore>();
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  loc.tabNotifications,
                  style: S.section(context).copyWith(fontSize: 20),
                ),
              ),
              TextButton(
                onPressed: store.markAllNotificationsRead,
                child: Text(loc.uiMarkAllRead),
              ),
            ],
          ),
        ),
        Expanded(
          child: store.notifications.isEmpty
              ? Center(child: Text(loc.notificationsEmpty, style: S.caption(context)))
              : ListView.separated(
                  padding: const EdgeInsets.all(16),
                  itemCount: store.notifications.length,
                  separatorBuilder: (_, __) => const Divider(height: 1),
                  itemBuilder: (context, i) {
                    final n = store.notifications[i];
                    final ago = _ago(n.createdAt);
                    return ListTile(
                      contentPadding: EdgeInsets.zero,
                      leading: Icon(
                        n.read
                            ? Icons.notifications_none
                            : Icons.notifications_active,
                        color: n.read ? S.muted(context) : const Color(0xFF0037B0),
                      ),
                      title: Text(
                        n.title,
                        style: S.body(context).copyWith(
                          fontWeight:
                              n.read ? FontWeight.w500 : FontWeight.w700,
                        ),
                      ),
                      subtitle: Text('${n.body}\n$ago', style: S.caption(context)),
                      isThreeLine: true,
                      onTap: () {
                        store.markNotificationRead(n.id);
                        _openDeepLink(context, n.deepLink);
                      },
                    );
                  },
                ),
        ),
      ],
    );
  }

  String _ago(DateTime t) {
    final d = DateTime.now().difference(t);
    if (d.inMinutes < 60) return '${d.inMinutes}m';
    if (d.inHours < 24) return '${d.inHours}h';
    if (d.inDays < 7) return '${d.inDays}d';
    return DateFormat('MMM d').format(t);
  }

  void _openDeepLink(BuildContext context, String link) {
    switch (link) {
      case '/attire':
        Navigator.of(context).push(
          MaterialPageRoute<void>(builder: (_) => const AttirePage()),
        );
      case '/my-work/access':
        Navigator.of(context).push(
          MaterialPageRoute<void>(builder: (_) => const PositionAccessPage()),
        );
      default:
        break;
    }
  }
}
