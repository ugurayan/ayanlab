import 'package:flutter/material.dart';

import '../api/accounting_api.dart';
import '../core/i18n/format.dart';
import '../core/i18n/l10n_context.dart';
import '../models/models.dart';

/// Üst çubuk çanı: vadesi geçmiş açık faturaların sayısı; dokununca listeyi gösterir (web'deki Notifications).
class OverdueNotifications extends StatefulWidget {
  const OverdueNotifications({super.key, required this.api});
  final AccountingApi api;

  @override
  State<OverdueNotifications> createState() => _OverdueNotificationsState();
}

class _OverdueNotificationsState extends State<OverdueNotifications> {
  late Future<List<Invoice>> _future;

  @override
  void initState() {
    super.initState();
    _future = widget.api.invoices();
  }

  List<Invoice> _overdue(List<Invoice> all) {
    final now = DateTime.now();
    return all.where((i) => i.isPayable && i.isOverdue(now)).toList();
  }

  void _open(List<Invoice> overdue) {
    final l = context.l10n;
    showModalBottomSheet<void>(
      context: context,
      builder: (ctx) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.all(16),
              child: Text(l.notificationsTitle, style: Theme.of(ctx).textTheme.titleMedium),
            ),
            if (overdue.isEmpty)
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 0, 16, 24),
                child: Text(l.notificationsEmpty),
              )
            else
              for (final inv in overdue.take(6))
                ListTile(
                  leading: const Icon(Icons.warning_amber_outlined),
                  title: Text(l.notificationsOverdue(inv.number, money(ctx, inv.balanceDue))),
                ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    return FutureBuilder<List<Invoice>>(
      future: _future,
      builder: (context, snap) {
        final overdue = snap.hasData ? _overdue(snap.data!) : <Invoice>[];
        return IconButton(
          tooltip: l.notificationsOpen,
          onPressed: () => _open(overdue),
          icon: Badge(
            isLabelVisible: overdue.isNotEmpty,
            label: Text('${overdue.length}'),
            child: const Icon(Icons.notifications_outlined),
          ),
        );
      },
    );
  }
}
