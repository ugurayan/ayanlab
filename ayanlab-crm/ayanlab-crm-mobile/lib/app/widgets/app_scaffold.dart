import 'package:flutter/material.dart';

import '../../features/inbox/inbox_widgets.dart';
import '../nav/app_drawer.dart';

/// Page frame shared by all module screens: drawer, title, optional add action.
class ModuleScaffold extends StatelessWidget {
  final String moduleKey;
  final String title;
  final Color accent;
  final Widget body;
  final List<Widget>? actions;
  final Widget? floatingAction;
  const ModuleScaffold({
    super.key,
    required this.moduleKey,
    required this.title,
    required this.accent,
    required this.body,
    this.actions,
    this.floatingAction,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: AppDrawer(currentKey: moduleKey),
      appBar: AppBar(
        iconTheme: IconThemeData(color: accent),
        actionsIconTheme: IconThemeData(color: accent),
        title: Text(title),
        actions: [...?actions, const InboxActions()],
      ),
      body: body,
      floatingActionButton: floatingAction,
    );
  }
}
