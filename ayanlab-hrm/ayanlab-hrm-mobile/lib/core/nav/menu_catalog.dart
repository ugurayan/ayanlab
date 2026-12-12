import 'package:flutter/material.dart';

import '../l10n/app_localizations.dart';
import '../security/hrm_profile.dart';

/// Drawer / bottom-nav destination. Visibility is gated by [permission].
class MenuItemDef {
  const MenuItemDef({
    required this.id,
    required this.icon,
    required this.permission,
    this.section = MenuSection.main,
    this.showInBottomNav = false,
  });

  final String id;
  final IconData icon;
  final String permission;
  final MenuSection section;
  final bool showInBottomNav;
}

enum MenuSection { main, workspace, catalogs, account }

extension MenuSectionX on MenuSection {
  String localizedLabel(AppLocalizations loc) {
    switch (this) {
      case MenuSection.main:
        return loc.menuSectionMain;
      case MenuSection.workspace:
        return loc.menuSectionWorkspace;
      case MenuSection.catalogs:
        return loc.menuSectionCatalogs;
      case MenuSection.account:
        return loc.menuSectionAccount;
    }
  }
}

/// Resolves drawer/bottom-nav labels for the active profile shell.
String menuItemLabel(
  AppLocalizations loc,
  String id, {
  required HrmProfileKind kind,
}) {
  switch (id) {
    case 'dashboard':
      return loc.dashboard;
    case 'shifts':
      return loc.findShifts;
    case 'jobs':
      switch (kind) {
        case HrmProfileKind.worker:
          return loc.findJobs;
        case HrmProfileKind.organization:
          return loc.jobs;
        case HrmProfileKind.system:
          return loc.allJobs;
        case HrmProfileKind.user:
          return loc.jobs;
      }
    case 'my-work':
      return loc.myWork;
    case 'messages':
      return loc.messages;
    case 'applications':
      return kind == HrmProfileKind.worker
          ? loc.myApplications
          : loc.applications;
    case 'schedule':
      return kind == HrmProfileKind.worker ? loc.mySchedule : loc.schedule;
    case 'hours':
      return loc.hours;
    case 'reviews':
      return loc.reviews;
    case 'documents':
      return loc.documents;
    case 'inbox':
      return loc.inbox;
    case 'support':
      return loc.support;
    case 'settings':
      return loc.settingsTitle;
    case 'profile':
      return loc.tabProfile;
    case 'tasks':
      return loc.tasks;
    case 'workers':
      return loc.workers;
    case 'locations':
      return loc.locations;
    case 'organizations':
      return kind == HrmProfileKind.organization
          ? loc.organization
          : loc.organizations;
    case 'finance':
      return loc.finance;
    case 'catalog-roles':
      return loc.jobRoles;
    case 'catalog-skills':
      return loc.skills;
    case 'catalog-brands':
      return loc.brands;
    case 'audits':
      return loc.audits;
    case 'notifications':
      return loc.tabNotifications;
    default:
      return id;
  }
}

String profileKindLabel(AppLocalizations loc, HrmProfileKind kind) {
  switch (kind) {
    case HrmProfileKind.worker:
      return loc.profileWorker;
    case HrmProfileKind.organization:
      return loc.profileOrganization;
    case HrmProfileKind.system:
      return loc.profileSystem;
    case HrmProfileKind.user:
      return loc.profileUser;
  }
}

String profileKindSubtitle(AppLocalizations loc, HrmProfileKind kind) {
  switch (kind) {
    case HrmProfileKind.worker:
      return loc.profileWorkerSubtitle;
    case HrmProfileKind.organization:
      return loc.profileOrganizationSubtitle;
    case HrmProfileKind.system:
      return loc.profileSystemSubtitle;
    case HrmProfileKind.user:
      return loc.profileUserSubtitle;
  }
}

/// Navigation catalog per profile shell — bottom tabs differ by kind;
/// drawer items are further filtered by [WorkProfile.permissions].
class MenuCatalog {
  MenuCatalog._();

  static List<MenuItemDef> forKind(HrmProfileKind kind) {
    switch (kind) {
      case HrmProfileKind.worker:
        return _worker;
      case HrmProfileKind.organization:
        return _organization;
      case HrmProfileKind.system:
        return _system;
      case HrmProfileKind.user:
        return _user;
    }
  }

  static List<MenuItemDef> visibleFor(WorkProfile profile) {
    return forKind(profile.kind)
        .where((m) => profile.hasPermission(m.permission))
        .toList(growable: false);
  }

  /// Bottom bar: only items marked [showInBottomNav] that the profile may see.
  /// Caps at 5 destinations (platform guideline).
  static List<MenuItemDef> bottomNavFor(WorkProfile profile) {
    return visibleFor(profile)
        .where((m) => m.showInBottomNav)
        .take(5)
        .toList(growable: false);
  }

  /// Worker: Shifts · Jobs · My work · Messages · Profile (video S-01).
  /// Dashboard is reachable from the drawer; Shifts stays the landing tab.
  static const _worker = <MenuItemDef>[
    MenuItemDef(
      id: 'dashboard',
      icon: Icons.dashboard_outlined,
      permission: 'hrm:dashboard:read',
    ),
    MenuItemDef(
      id: 'shifts',
      icon: Icons.schedule_outlined,
      permission: 'hrm:shifts:read',
      showInBottomNav: true,
    ),
    MenuItemDef(
      id: 'jobs',
      icon: Icons.work_outline,
      permission: 'hrm:jobs:read',
      showInBottomNav: true,
    ),
    MenuItemDef(
      id: 'my-work',
      icon: Icons.event_available_outlined,
      permission: 'hrm:my-work:read',
      showInBottomNav: true,
    ),
    MenuItemDef(
      id: 'messages',
      icon: Icons.chat_bubble_outline,
      permission: 'hrm:messages:read',
      showInBottomNav: true,
    ),
    MenuItemDef(
      id: 'profile',
      icon: Icons.person_outline,
      permission: 'hrm:profile:read',
      showInBottomNav: true,
    ),
    MenuItemDef(
      id: 'applications',
      icon: Icons.assignment_outlined,
      permission: 'hrm:applications:read',
      section: MenuSection.workspace,
    ),
    MenuItemDef(
      id: 'documents',
      icon: Icons.folder_outlined,
      permission: 'hrm:documents:read',
      section: MenuSection.workspace,
    ),
    MenuItemDef(
      id: 'notifications',
      icon: Icons.notifications_outlined,
      permission: 'hrm:notifications:read',
      section: MenuSection.workspace,
    ),
    MenuItemDef(
      id: 'support',
      icon: Icons.support_agent_outlined,
      permission: 'hrm:support:read',
      section: MenuSection.account,
    ),
    MenuItemDef(
      id: 'settings',
      icon: Icons.settings_outlined,
      permission: 'hrm:settings:read',
      section: MenuSection.account,
    ),
  ];

  /// Organization: Dashboard · Schedule · Jobs · Hours · Profile (+ drawer extras)
  static const _organization = <MenuItemDef>[
    MenuItemDef(
      id: 'dashboard',
      icon: Icons.dashboard_outlined,
      permission: 'hrm:dashboard:read',
      showInBottomNav: true,
    ),
    MenuItemDef(
      id: 'schedule',
      icon: Icons.calendar_month_outlined,
      permission: 'hrm:schedule:read',
      showInBottomNav: true,
    ),
    MenuItemDef(
      id: 'jobs',
      icon: Icons.work_outline,
      permission: 'hrm:jobs:read',
      showInBottomNav: true,
    ),
    MenuItemDef(
      id: 'hours',
      icon: Icons.access_time_outlined,
      permission: 'hrm:hours:read',
      showInBottomNav: true,
    ),
    MenuItemDef(
      id: 'profile',
      icon: Icons.person_outline,
      permission: 'hrm:profile:read',
      showInBottomNav: true,
    ),
    MenuItemDef(
      id: 'applications',
      icon: Icons.how_to_reg_outlined,
      permission: 'hrm:applications:read',
      section: MenuSection.workspace,
    ),
    MenuItemDef(
      id: 'tasks',
      icon: Icons.checklist_outlined,
      permission: 'hrm:tasks:read',
      section: MenuSection.workspace,
    ),
    MenuItemDef(
      id: 'workers',
      icon: Icons.groups_outlined,
      permission: 'hrm:workers:read',
      section: MenuSection.workspace,
    ),
    MenuItemDef(
      id: 'locations',
      icon: Icons.place_outlined,
      permission: 'hrm:locations:read',
      section: MenuSection.workspace,
    ),
    MenuItemDef(
      id: 'organizations',
      icon: Icons.business_outlined,
      permission: 'hrm:organizations:read',
      section: MenuSection.workspace,
    ),
    MenuItemDef(
      id: 'inbox',
      icon: Icons.inbox_outlined,
      permission: 'hrm:inbox:read',
      section: MenuSection.workspace,
    ),
    MenuItemDef(
      id: 'finance',
      icon: Icons.payments_outlined,
      permission: 'hrm:finance:read',
      section: MenuSection.workspace,
    ),
    MenuItemDef(
      id: 'documents',
      icon: Icons.folder_outlined,
      permission: 'hrm:documents:read',
      section: MenuSection.workspace,
    ),
    MenuItemDef(
      id: 'support',
      icon: Icons.support_agent_outlined,
      permission: 'hrm:support:read',
      section: MenuSection.account,
    ),
    MenuItemDef(
      id: 'settings',
      icon: Icons.settings_outlined,
      permission: 'hrm:settings:read',
      section: MenuSection.account,
    ),
  ];

  /// System admin: Dashboard · Reviews · Orgs · Audits · Profile
  static const _system = <MenuItemDef>[
    MenuItemDef(
      id: 'dashboard',
      icon: Icons.dashboard_outlined,
      permission: 'hrm:dashboard:read',
      showInBottomNav: true,
    ),
    MenuItemDef(
      id: 'reviews',
      icon: Icons.fact_check_outlined,
      permission: 'hrm:audits:read',
      showInBottomNav: true,
    ),
    MenuItemDef(
      id: 'organizations',
      icon: Icons.apartment_outlined,
      permission: 'hrm:organizations:read',
      showInBottomNav: true,
    ),
    MenuItemDef(
      id: 'audits',
      icon: Icons.policy_outlined,
      permission: 'hrm:audits:read',
      showInBottomNav: true,
    ),
    MenuItemDef(
      id: 'profile',
      icon: Icons.person_outline,
      permission: 'hrm:profile:read',
      showInBottomNav: true,
    ),
    MenuItemDef(
      id: 'jobs',
      icon: Icons.work_outline,
      permission: 'hrm:jobs:read',
      section: MenuSection.workspace,
    ),
    MenuItemDef(
      id: 'applications',
      icon: Icons.assignment_outlined,
      permission: 'hrm:applications:read',
      section: MenuSection.workspace,
    ),
    MenuItemDef(
      id: 'workers',
      icon: Icons.groups_outlined,
      permission: 'hrm:workers:read',
      section: MenuSection.workspace,
    ),
    MenuItemDef(
      id: 'catalog-roles',
      icon: Icons.badge_outlined,
      permission: 'hrm:job-roles:read',
      section: MenuSection.catalogs,
    ),
    MenuItemDef(
      id: 'catalog-skills',
      icon: Icons.psychology_outlined,
      permission: 'hrm:skills:read',
      section: MenuSection.catalogs,
    ),
    MenuItemDef(
      id: 'catalog-brands',
      icon: Icons.storefront_outlined,
      permission: 'hrm:brands:read',
      section: MenuSection.catalogs,
    ),
    MenuItemDef(
      id: 'inbox',
      icon: Icons.inbox_outlined,
      permission: 'hrm:inbox:read',
      section: MenuSection.workspace,
    ),
    MenuItemDef(
      id: 'support',
      icon: Icons.support_agent_outlined,
      permission: 'hrm:support:read',
      section: MenuSection.account,
    ),
    MenuItemDef(
      id: 'settings',
      icon: Icons.settings_outlined,
      permission: 'hrm:settings:read',
      section: MenuSection.account,
    ),
  ];

  /// User: Dashboard · Notifications · Support · Profile (narrow access)
  static const _user = <MenuItemDef>[
    MenuItemDef(
      id: 'dashboard',
      icon: Icons.dashboard_outlined,
      permission: 'hrm:dashboard:read',
      showInBottomNav: true,
    ),
    MenuItemDef(
      id: 'notifications',
      icon: Icons.notifications_outlined,
      permission: 'hrm:notifications:read',
      showInBottomNav: true,
    ),
    MenuItemDef(
      id: 'support',
      icon: Icons.support_agent_outlined,
      permission: 'hrm:support:read',
      showInBottomNav: true,
    ),
    MenuItemDef(
      id: 'profile',
      icon: Icons.person_outline,
      permission: 'hrm:profile:read',
      showInBottomNav: true,
    ),
    MenuItemDef(
      id: 'settings',
      icon: Icons.settings_outlined,
      permission: 'hrm:settings:read',
      section: MenuSection.account,
    ),
  ];
}
