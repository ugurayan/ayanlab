import 'package:flutter/material.dart';

import '../../app/session/session.dart';
import '../../app/theme/app_theme.dart';
import '../../core/i18n/l10n_context.dart';
import '../admin/access_profiles_page.dart';
import '../admin/users_page.dart';
import '../contacts/contacts_page.dart';
import '../feed/feed_page.dart';
import '../generic/module_list_page.dart';
import '../home/home_page.dart';
import '../opportunities/opportunities_page.dart';
import '../profile/my_profile_tab.dart';
import '../quotes/quotes_page.dart';
import '../settings/settings_page.dart';

/// Tab identities. Each one maps to one screen and one permission (or none, for home and profile).
enum TabId { home, feed, contacts, sales, team, activities, access, quotes, tickets, settings, profile }

/// Tab sets per profile kind. Every set has five tabs; when the access profile does not open one
/// of them, the next tab in [_fallbacks] takes its place, so the bar never falls below five.
const _tabsFor = <String, List<TabId>>{
  'SYSTEM_ADMIN': [TabId.home, TabId.feed, TabId.team, TabId.access, TabId.profile],
  'ORG_ADMIN': [TabId.home, TabId.feed, TabId.sales, TabId.team, TabId.profile],
  'ORG_MEMBER': [TabId.home, TabId.feed, TabId.contacts, TabId.activities, TabId.profile],
};

const _fallbacks = <TabId>[TabId.contacts, TabId.sales, TabId.activities, TabId.quotes, TabId.tickets, TabId.feed, TabId.settings];

/// Module each tab needs. Home and profile need none.
const _requires = <TabId, String?>{
  TabId.home: null,
  TabId.profile: null,
  TabId.settings: null,
  TabId.feed: 'feed',
  TabId.contacts: 'contacts',
  TabId.sales: 'opportunities',
  TabId.team: 'members',
  TabId.activities: 'activities',
  TabId.access: 'access',
  TabId.quotes: 'quotes',
  TabId.tickets: 'tickets',
};

/// Signed-in shell: a bottom tab bar whose tabs depend on the profile kind (system admin, organization
/// administrator, organization member). Each tab keeps its own navigator, so a drill-down stays inside
/// its tab with the bar visible, and switching tabs keeps your place.
class AppTabs extends StatefulWidget {
  const AppTabs({super.key});

  @override
  State<AppTabs> createState() => _AppTabsState();
}

class _AppTabsState extends State<AppTabs> {
  int _index = 0;
  final Map<TabId, GlobalKey<NavigatorState>> _keys = {};

  GlobalKey<NavigatorState> _keyFor(TabId id) => _keys.putIfAbsent(id, () => GlobalKey<NavigatorState>());

  /// The tabs this person sees, in bar order. Always five unless the server grants almost nothing.
  static List<TabId> planFor(AppSession s) {
    bool open(TabId t) {
      final req = _requires[t];
      return req == null || s.canOpen(req);
    }

    final base = _tabsFor[s.profileKind] ?? _tabsFor['ORG_MEMBER']!;
    final plan = <TabId>[for (final t in base) if (open(t)) t];
    for (final t in _fallbacks) {
      if (plan.length >= 5) break;
      if (!plan.contains(t) && open(t)) plan.add(t);
    }
    // Profile always closes the bar, so it stays last.
    plan.remove(TabId.profile);
    plan.add(TabId.profile);
    return plan.take(5).toList();
  }

  Widget _screen(TabId id, AppSession s) {
    switch (id) {
      case TabId.home:
        return const HomePage();
      case TabId.feed:
        return const FeedPage();
      case TabId.contacts:
        return const ContactsPage();
      case TabId.sales:
        return const OpportunitiesPage();
      case TabId.team:
        return const UsersPage();
      case TabId.activities:
        return ModuleListPage.activities();
      case TabId.access:
        return const AccessProfilesPage();
      case TabId.quotes:
        return const QuotesPage();
      case TabId.tickets:
        return ModuleListPage.tickets();
      case TabId.settings:
        return const SettingsPage();
      case TabId.profile:
        return const MyProfileTab();
    }
  }

  (String, IconData, IconData) _chrome(BuildContext context, TabId id) {
    final l = context.l10n;
    switch (id) {
      case TabId.home:
        return (l.navHome, Icons.space_dashboard_outlined, Icons.space_dashboard_rounded);
      case TabId.feed:
        return (l.navFeed, Icons.forum_outlined, Icons.forum_rounded);
      case TabId.contacts:
        return (l.navContacts, Icons.person_outline_rounded, Icons.person_rounded);
      case TabId.sales:
        return (l.navOpportunities, Icons.trending_up_outlined, Icons.trending_up_rounded);
      case TabId.team:
        return (l.navUsers, Icons.groups_2_outlined, Icons.groups_2_rounded);
      case TabId.activities:
        return (l.navActivities, Icons.event_available_outlined, Icons.event_available_rounded);
      case TabId.access:
        return (l.navAccessProfiles, Icons.admin_panel_settings_outlined, Icons.admin_panel_settings_rounded);
      case TabId.quotes:
        return (l.navQuotes, Icons.verified_outlined, Icons.verified_rounded);
      case TabId.tickets:
        return (l.navTickets, Icons.support_agent_outlined, Icons.support_agent_rounded);
      case TabId.settings:
        return (l.settingsTitle, Icons.settings_outlined, Icons.settings_rounded);
      case TabId.profile:
        return (l.tabProfile, Icons.account_circle_outlined, Icons.account_circle_rounded);
    }
  }

  @override
  Widget build(BuildContext context) {
    final session = AppSession.instance;
    final plan = planFor(session);
    final index = _index.clamp(0, plan.length - 1);

    return PopScope(
      // Android back: close the current tab's drill-down first, then return to the first tab.
      canPop: false,
      onPopInvokedWithResult: (didPop, _) {
        if (didPop) return;
        final nav = _keyFor(plan[index]).currentState;
        if (nav != null && nav.canPop()) {
          nav.pop();
        } else if (index != 0) {
          setState(() => _index = 0);
        }
      },
      child: Scaffold(
        body: IndexedStack(
          index: index,
          children: [
            for (final id in plan)
              Navigator(
                key: _keyFor(id),
                onGenerateRoute: (_) => MaterialPageRoute<void>(builder: (_) => _screen(id, session)),
              ),
          ],
        ),
        bottomNavigationBar: NavigationBar(
          selectedIndex: index,
          onDestinationSelected: (i) {
            if (i == index) {
              // Tapping the active tab returns it to its first screen.
              _keyFor(plan[i]).currentState?.popUntil((r) => r.isFirst);
            }
            setState(() => _index = i);
          },
          backgroundColor: AppColors.card,
          indicatorColor: AppColors.brandSoft,
          destinations: [
            for (final id in plan)
              () {
                final c = _chrome(context, id);
                return NavigationDestination(
                  icon: Icon(c.$2),
                  selectedIcon: Icon(c.$3, color: AppColors.brand),
                  label: c.$1,
                );
              }(),
          ],
        ),
      ),
    );
  }
}
