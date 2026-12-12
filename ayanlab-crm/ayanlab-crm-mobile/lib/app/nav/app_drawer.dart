import 'package:flutter/material.dart';

import '../session/session.dart';
import '../theme/app_theme.dart';
import '../widgets/kit.dart';
import 'modules.dart';
import 'transitions.dart';

/// Dark navigation drawer. Only modules the signed-in profile may open are listed.
class AppDrawer extends StatefulWidget {
  final String? currentKey;
  const AppDrawer({super.key, this.currentKey});

  @override
  State<AppDrawer> createState() => _AppDrawerState();
}

class _AppDrawerState extends State<AppDrawer> {
  String _query = '';

  @override
  Widget build(BuildContext context) {
    final session = AppSession.instance;
    final visible = appModules.where((m) => session.canOpen(m.key)).where(
          (m) => _query.isEmpty || m.label.toLowerCase().contains(_query.toLowerCase()),
        );
    final groups = <String, List<AppModule>>{};
    for (final m in visible) {
      groups.putIfAbsent(m.group, () => []).add(m);
    }
    return Drawer(
      backgroundColor: const Color(0xFF262A31),
      child: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(12, 12, 12, 8),
              child: TextField(
                onChanged: (v) => setState(() => _query = v),
                style: const TextStyle(color: Colors.white),
                decoration: InputDecoration(
                  isDense: true,
                  hintText: 'Search',
                  hintStyle: const TextStyle(color: Colors.white54),
                  prefixIcon: const Icon(Icons.search, color: Colors.white54),
                  filled: true,
                  fillColor: Colors.white10,
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
                  contentPadding: const EdgeInsets.symmetric(vertical: 10),
                ),
              ),
            ),
            Expanded(
              child: ListView(
                padding: EdgeInsets.zero,
                children: [
                  for (final entry in groups.entries) ...[
                    if (entry.key != 'Overview' && entry.key != 'Sales') _GroupLabel(entry.key),
                    for (final m in entry.value) _DrawerItem(module: m, selected: m.key == widget.currentKey),
                  ],
                ],
              ),
            ),
            const Divider(color: Colors.white12, height: 1),
            ListTile(
              leading: CircleAvatar(
                backgroundColor: AppColors.brand,
                child: Text(session.initials, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w700)),
              ),
              title: Text(session.displayName ?? session.email ?? '',
                  style: const TextStyle(color: Colors.white), overflow: TextOverflow.ellipsis),
              subtitle: Text(session.roles.isEmpty ? 'Member' : session.roles.first.replaceAll('_', ' ').toLowerCase(),
                  style: const TextStyle(color: Colors.white60)),
            ),
          ],
        ),
      ),
    );
  }
}

class _GroupLabel extends StatelessWidget {
  final String text;
  const _GroupLabel(this.text);

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white10,
      padding: const EdgeInsets.fromLTRB(16, 14, 16, 6),
      child: Text(text.toUpperCase(),
          style: const TextStyle(color: Colors.white60, fontSize: 12, letterSpacing: 0.5)),
    );
  }
}

class _DrawerItem extends StatelessWidget {
  final AppModule module;
  final bool selected;
  const _DrawerItem({required this.module, required this.selected});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: selected ? Colors.white12 : Colors.transparent,
      child: InkWell(
        onTap: () {
          Navigator.of(context).pop();
          if (selected) return;
          Navigator.of(context).pushReplacement(slideRoute(module.page()));
        },
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 9),
          child: Row(
            children: [
              IconBubble(icon: module.icon, color: module.color, size: 34),
              const SizedBox(width: 14),
              Expanded(
                child: Text(module.label,
                    style: const TextStyle(color: Colors.white, fontSize: 15, fontWeight: FontWeight.w500)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
