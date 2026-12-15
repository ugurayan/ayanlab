import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:intl/intl.dart';

import '../../app/api/api_client.dart';
import '../../app/data/crm_repo.dart';
import '../../app/models/models.dart';
import '../../app/theme/app_theme.dart';
import '../../app/widgets/kit.dart';
import '../../core/i18n/l10n_context.dart';
import 'chat_pages.dart';

const _notificationPoll = Duration(seconds: 60);
const _heartbeat = Duration(seconds: 30);

/// Top-right actions shared by every screen: notifications (bell) and chat, each with a count badge.
class InboxActions extends StatefulWidget {
  const InboxActions({super.key});

  @override
  State<InboxActions> createState() => _InboxActionsState();
}

class _InboxActionsState extends State<InboxActions> {
  int _notifications = 0;
  int _unread = 0;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _refresh();
    _timer = Timer.periodic(_notificationPoll, (_) => _refresh());
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  Future<void> _refresh() async {
    try {
      final results = await Future.wait([CrmRepo.notifications(), CrmRepo.unreadMessages()]);
      if (!mounted) return;
      setState(() {
        _notifications = (results[0] as List<AppNotification>).length;
        _unread = results[1] as int;
      });
    } on ApiException catch (_) {
      // Badges are best-effort; the next poll retries.
    }
  }

  Future<void> _openNotifications() async {
    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (_) => const NotificationsSheet(),
    );
    _refresh();
  }

  Future<void> _openChat() async {
    await Navigator.push(context, MaterialPageRoute(builder: (_) => const ChatPage()));
    _refresh();
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        _Badged(
          count: _notifications,
          child: IconButton(
            tooltip: l.inboxNotifications,
            icon: const Icon(Icons.notifications_none_outlined),
            onPressed: _openNotifications,
          ),
        ),
        _Badged(
          count: _unread,
          child: IconButton(
            tooltip: l.inboxChat,
            icon: const Icon(Icons.chat_bubble_outline),
            onPressed: _openChat,
          ),
        ),
      ],
    );
  }
}

class _Badged extends StatelessWidget {
  final int count;
  final Widget child;
  const _Badged({required this.count, required this.child});

  @override
  Widget build(BuildContext context) {
    if (count <= 0) return child;
    return Stack(
      alignment: Alignment.center,
      children: [
        child,
        Positioned(
          right: 4,
          top: 4,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 1),
            decoration: const BoxDecoration(color: AppColors.danger, borderRadius: BorderRadius.all(Radius.circular(10))),
            child: Text(count > 99 ? '99+' : '$count', style: const TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.w700)),
          ),
        ),
      ],
    );
  }
}

/// Unread notifications that have not expired. Marking one as read removes it from this list for good.
class NotificationsSheet extends StatefulWidget {
  const NotificationsSheet({super.key});

  @override
  State<NotificationsSheet> createState() => _NotificationsSheetState();
}

class _NotificationsSheetState extends State<NotificationsSheet> {
  List<AppNotification> _items = [];
  bool _loading = true;
  String? _error;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      final list = await CrmRepo.notifications();
      if (mounted) setState(() => _items = list);
    } on ApiException catch (e) {
      if (mounted) setState(() => _error = e.message);
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  Future<void> _markRead(AppNotification n) async {
    setState(() => _items = _items.where((x) => x.id != n.id).toList());
    try {
      await CrmRepo.markNotificationRead(n.id);
    } on ApiException catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(e.message)));
        _load();
      }
    }
  }

  Future<void> _markAll() async {
    setState(() => _items = []);
    try {
      await CrmRepo.markAllNotificationsRead();
    } on ApiException catch (_) {
      _load();
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final locale = Localizations.localeOf(context).toLanguageTag();
    final height = MediaQuery.sizeOf(context).height * 0.7;
    return SafeArea(
      child: SizedBox(
        height: height,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 0, 8, 8),
              child: Row(children: [
                Expanded(child: Text(l.inboxNotifications, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w800))),
                if (_items.isNotEmpty) TextButton(onPressed: _markAll, child: Text(l.inboxMarkAllRead)),
              ]),
            ),
            Expanded(
              child: _loading && _items.isEmpty
                  ? const Center(child: CircularProgressIndicator())
                  : _error != null
                      ? ErrorState(message: _error!, onRetry: _load)
                      : _items.isEmpty
                          ? EmptyState(icon: Icons.notifications_none_outlined, title: l.inboxNoNotifications)
                          : ListView.separated(
                              itemCount: _items.length,
                              separatorBuilder: (_, __) => const Divider(height: 1),
                              itemBuilder: (_, i) {
                                final n = _items[i];
                                return ListTile(
                                  title: Text(n.title, style: const TextStyle(fontWeight: FontWeight.w700)),
                                  subtitle: Text(
                                    [
                                      if (n.body != null && n.body!.isNotEmpty) n.body!,
                                      if (n.expiresAt != null)
                                        l.inboxExpiresOn(DateFormat.yMMMd(locale).format(n.expiresAt!.toLocal())),
                                    ].join('\n'),
                                  ),
                                  isThreeLine: n.body != null && n.body!.isNotEmpty,
                                  trailing: IconButton(
                                    tooltip: l.inboxMarkRead,
                                    icon: const Icon(Icons.check_circle_outline, color: AppColors.success),
                                    onPressed: () => _markRead(n),
                                  ),
                                );
                              },
                            ),
            ),
          ],
        ),
      ),
    );
  }
}

/// While signed in: sends the presence heartbeat, and plays a sound for new chat messages
/// only when the member's status is Available.
class PresenceHeartbeat extends StatefulWidget {
  final Widget child;
  const PresenceHeartbeat({super.key, required this.child});

  @override
  State<PresenceHeartbeat> createState() => _PresenceHeartbeatState();
}

class _PresenceHeartbeatState extends State<PresenceHeartbeat> {
  Timer? _timer;
  Timer? _alertTimer;
  int? _lastUnread;

  @override
  void initState() {
    super.initState();
    _beat();
    _timer = Timer.periodic(_heartbeat, (_) => _beat());
    _checkAlerts();
    _alertTimer = Timer.periodic(const Duration(seconds: 10), (_) => _checkAlerts());
  }

  @override
  void dispose() {
    _timer?.cancel();
    _alertTimer?.cancel();
    super.dispose();
  }

  Future<void> _checkAlerts() async {
    try {
      final unread = await CrmRepo.unreadMessages();
      final status = await CrmRepo.myPresenceStatus();
      final last = _lastUnread;
      _lastUnread = unread;
      if (last != null && unread > last && status == 'AVAILABLE') {
        SystemSound.play(SystemSoundType.alert);
      }
    } catch (_) {
      // Network hiccup: the next tick tries again.
    }
  }

  void _beat() {
    CrmRepo.heartbeat().catchError((_) {});
  }

  @override
  Widget build(BuildContext context) => widget.child;
}
