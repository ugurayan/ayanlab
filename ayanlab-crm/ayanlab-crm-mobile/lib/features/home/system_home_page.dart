import 'package:flutter/material.dart';

import '../../app/nav/app_drawer.dart';
import '../../app/nav/modules.dart';
import '../../app/session/session.dart';
import '../../app/theme/app_theme.dart';
import '../../app/widgets/kit.dart';
import '../../core/i18n/l10n_context.dart';
import '../inbox/inbox_widgets.dart';
import 'dashboard_cards.dart';
import 'home_page.dart';

/// Home for system administrators: platform-wide team and access figures, the feed, and every module.
class SystemHomePage extends StatelessWidget {
  const SystemHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final session = AppSession.instance;
    final fullName = session.displayName ?? session.email ?? '';
    final firstName = fullName.split(' ').first;
    final modules = appModules
        .where((m) => m.key != 'dashboard' && m.key != 'settings' && session.canOpen(m.key))
        .toList();
    return Scaffold(
      drawer: const AppDrawer(currentKey: 'dashboard'),
      appBar: AppBar(
        title: Text(l.navHome),
        actions: const [InboxActions()],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
        children: [
          Text(l.homeHello(firstName), style: const TextStyle(fontSize: 24, fontWeight: FontWeight.w800)),
          const SizedBox(height: 4),
          Text(l.dashSystemHint, style: TextStyle(color: AppColors.muted)),
          const SizedBox(height: 18),
          const TeamOverviewCard(),
          const SizedBox(height: 12),
          const FeedPreviewCard(),
          const SizedBox(height: 12),
          SectionLabel(l.dashSystem),
          ModuleGroups(modules: modules),
        ],
      ),
    );
  }
}
