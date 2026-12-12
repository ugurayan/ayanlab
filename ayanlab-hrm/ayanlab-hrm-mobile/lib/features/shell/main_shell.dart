import 'dart:async';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/events/app_event_bus.dart';
import '../../core/l10n/app_localizations.dart';
import '../../core/nav/menu_catalog.dart';
import '../../core/security/hrm_profile.dart';
import '../../core/security/profile_store.dart';
import '../staffing/staffing_theme.dart';
import 'app_drawer.dart';
import 'info_drawer.dart';
import 'menu_placeholder_page.dart';
import 'screen_registry.dart';

/// Profile-aware shell: permanent left drawer + permission-gated bottom tabs.
class MainShell extends StatefulWidget {
  const MainShell({super.key});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  final _scaffoldKey = GlobalKey<ScaffoldState>();
  String? _selectedId;
  String? _boundProfileId;
  InfoDrawer? _info;
  StreamSubscription<AppEvent>? _events;

  @override
  void initState() {
    super.initState();
    _events = AppEventBus.instance.stream.listen(_onAppEvent);
  }

  @override
  void dispose() {
    _events?.cancel();
    super.dispose();
  }

  void _onAppEvent(AppEvent event) {
    if (!mounted) return;
    final loc = AppLocalizations.of(context)!;
    final messenger = ScaffoldMessenger.of(context);
    switch (event) {
      case HireEvent(:final applicantName):
        messenger.showSnackBar(
          SnackBar(content: Text(loc.eventWorkerHired(applicantName))),
        );
      case StopHiringEvent(:final jobName, :final reason):
        messenger.showSnackBar(
          SnackBar(
            content: Text(
              reason.isEmpty
                  ? loc.eventStopHiring(jobName)
                  : loc.eventStopHiringReason(jobName, reason),
            ),
          ),
        );
      case PhotoApprovalEvent(:final status):
        messenger.showSnackBar(
          SnackBar(content: Text(loc.eventPhotoStatus(status))),
        );
    }
  }

  void _ensureSelection(WorkProfile profile) {
    if (_boundProfileId != profile.id || _selectedId == null) {
      _selectedId = _defaultDestination(profile);
      _boundProfileId = profile.id;
      return;
    }
    final visible = MenuCatalog.visibleFor(profile);
    if (!visible.any((m) => m.id == _selectedId)) {
      _selectedId = _defaultDestination(profile);
    }
  }

  /// First bottom tab (the role's home), else the first visible item.
  String _defaultDestination(WorkProfile profile) {
    final bottom = MenuCatalog.bottomNavFor(profile);
    if (bottom.isNotEmpty) return bottom.first.id;
    final visible = MenuCatalog.visibleFor(profile);
    return visible.isNotEmpty ? visible.first.id : 'profile';
  }

  void _openInfo({required String title, Widget? body}) {
    setState(() {
      _info = InfoDrawer(title: title, body: body);
    });
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _scaffoldKey.currentState?.openEndDrawer();
    });
  }

  void _select(String id) {
    setState(() => _selectedId = id);
  }

  @override
  Widget build(BuildContext context) {
    final profiles = context.watch<ProfileStore>();
    final active = profiles.activeProfile;

    if (active == null) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    _ensureSelection(active);
    final selectedId = _selectedId ?? 'profile';
    final loc = AppLocalizations.of(context)!;
    final bottomItems = MenuCatalog.bottomNavFor(active);
    final bottomIndex = bottomItems.indexWhere((m) => m.id == selectedId);
    final showBottom = bottomIndex >= 0 && bottomItems.isNotEmpty;

    return Scaffold(
      key: _scaffoldKey,
      backgroundColor: S.surface(context),
      drawer: AppDrawer(
        selectedId: selectedId,
        onSelect: _select,
      ),
      endDrawer: _info ?? const InfoDrawer(),
      onEndDrawerChanged: (open) {
        if (!open && _info != null) {
          setState(() => _info = null);
        }
      },
      body: Column(
        children: [
          SafeArea(
            bottom: false,
            child: ColoredBox(
              color: S.surface(context),
              child: SizedBox(
                height: 52,
                child: Row(
                  children: [
                    IconButton(
                      onPressed: () => _scaffoldKey.currentState?.openDrawer(),
                      icon: const Icon(Icons.menu),
                      color: S.ink(context),
                      tooltip: loc.menu,
                    ),
                    Expanded(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            menuItemLabel(loc, selectedId, kind: active.kind),
                            textAlign: TextAlign.center,
                            style: S.title(context),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                          Text(
                            profileKindLabel(loc, active.kind),
                            style: S.caption(context).copyWith(fontSize: 11),
                          ),
                        ],
                      ),
                    ),
                    ..._topActions(context, loc, active),
                  ],
                ),
              ),
            ),
          ),
          Divider(height: 1, color: S.line(context)),
          Expanded(child: _pageFor(context, selectedId, active)),
        ],
      ),
      bottomNavigationBar: showBottom
          ? DecoratedBox(
              decoration: BoxDecoration(
                color: S.bg(context),
                border: Border(top: BorderSide(color: S.line(context))),
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xFF0F172A).withValues(alpha: 0.04),
                    blurRadius: 8,
                    offset: const Offset(0, -2),
                  ),
                ],
              ),
              child: NavigationBar(
                selectedIndex: bottomIndex,
                labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
                destinations: [
                  for (final item in bottomItems)
                    NavigationDestination(
                      icon: Icon(item.icon),
                      selectedIcon: Icon(item.icon),
                      label: menuItemLabel(
                        loc,
                        item.id,
                        kind: active.kind,
                      ),
                    ),
                ],
                onDestinationSelected: (index) =>
                    _select(bottomItems[index].id),
              ),
            )
          : null,
    );
  }

  Widget _pageFor(BuildContext context, String id, WorkProfile profile) {
    final loc = AppLocalizations.of(context)!;
    return screenForMenuId(
          loc,
          id,
          kind: profile.kind,
          onNavigate: _select,
        ) ??
        MenuPlaceholderPage(
          title: menuItemLabel(loc, id, kind: profile.kind),
          menuId: id,
        );
  }

  /// Docs S-01: gift/refer · help · notifications · settings (permission-gated).
  List<Widget> _topActions(
    BuildContext context,
    AppLocalizations loc,
    WorkProfile profile,
  ) {
    final actions = <Widget>[];

    if (profile.hasPermission('hrm:referrals:read') ||
        profile.hasPermission('hrm:referrals:create')) {
      actions.add(
        IconButton(
          onPressed: () => Navigator.of(context).pushNamed('/referrals'),
          icon: const Icon(Icons.card_giftcard_outlined),
          color: S.ink(context),
          tooltip: loc.actionRefer,
        ),
      );
    }

    if (profile.hasPermission('hrm:support:read')) {
      actions.add(
        IconButton(
          onPressed: () => Navigator.of(context).pushNamed('/help'),
          icon: const Icon(Icons.help_outline),
          color: S.ink(context),
          tooltip: loc.helpTitle,
        ),
      );
    }

    if (profile.hasPermission('hrm:notifications:read')) {
      actions.add(
        IconButton(
          onPressed: () => Navigator.of(context).pushNamed('/notifications'),
          icon: const Icon(Icons.notifications_outlined),
          color: S.ink(context),
          tooltip: loc.tabNotifications,
        ),
      );
    }

    if (profile.hasPermission('hrm:settings:read')) {
      actions.add(
        IconButton(
          onPressed: () => Navigator.of(context).pushNamed('/settings'),
          icon: const Icon(Icons.settings_outlined),
          color: S.ink(context),
          tooltip: loc.settingsTitle,
        ),
      );
    }

    if (actions.isEmpty) {
      actions.add(
        IconButton(
          onPressed: () => _openInfo(
            title: loc.aboutThisScreen,
            body: Padding(
              padding: const EdgeInsets.all(16),
              child: Text(
                _infoBlurb(loc, _selectedId ?? 'profile', profile),
                style: S.body(context),
              ),
            ),
          ),
          icon: const Icon(Icons.info_outline),
          color: S.ink(context),
          tooltip: loc.information,
        ),
      );
    }

    return actions;
  }

  String _infoBlurb(AppLocalizations loc, String id, WorkProfile profile) {
    final tabs = MenuCatalog.bottomNavFor(profile)
        .map((m) => menuItemLabel(loc, m.id, kind: profile.kind))
        .join(', ');
    final perms = profile.permissions.take(8).join(', ');
    return '${profileKindLabel(loc, profile.kind)}\n'
        '${loc.rolesLabel(profile.roles.join(', '))}\n'
        '${loc.infoGroups(profile.policyGroups.join(', '))}\n'
        '${loc.infoBottomTabs(tabs)}\n'
        '${loc.infoSamplePermissions(perms)}\n\n'
        '${loc.infoScreen(id)}\n'
        '${loc.comingSoon}';
  }
}
