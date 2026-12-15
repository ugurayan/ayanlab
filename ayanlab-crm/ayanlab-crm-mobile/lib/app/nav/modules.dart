import 'package:flutter/material.dart';

import '../../core/l10n/app_localizations.dart';
import '../../features/access/access_rights_page.dart';
import '../../features/admin/access_profiles_page.dart';
import '../../features/admin/departments_page.dart';
import '../../features/admin/users_page.dart';
import '../../features/companies/companies_page.dart';
import '../../features/contacts/contacts_page.dart';
import '../../features/generic/module_list_page.dart';
import '../../features/home/home_page.dart';
import '../../features/opportunities/opportunities_page.dart';
import '../../features/orders/orders_page.dart';
import '../../features/products/products_page.dart';
import '../../features/quotes/quotes_page.dart';
import '../../features/settings/settings_page.dart';
import '../../features/tags/tags_page.dart';
import '../theme/app_theme.dart';

/// Navigation groups, in drawer order.
enum ModuleGroup { overview, sales, database, workspace, service, general }

String groupLabel(AppLocalizations l, ModuleGroup g) => switch (g) {
      ModuleGroup.overview => l.groupOverview,
      ModuleGroup.sales => l.groupSales,
      ModuleGroup.database => l.groupDatabase,
      ModuleGroup.workspace => l.groupWorkspace,
      ModuleGroup.service => l.groupService,
      ModuleGroup.general => l.groupGeneral,
    };

/// One navigable CRM module. [key] matches the server-side module key, so a profile that does not
/// include the key never shows the entry or opens the page.
class AppModule {
  final String key;
  final String Function(AppLocalizations l) label;
  final ModuleGroup group;
  final IconData icon;
  final Color color;
  final Widget Function() page;
  const AppModule({
    required this.key,
    required this.label,
    required this.group,
    required this.icon,
    required this.color,
    required this.page,
  });
}

/// Drawer order mirrors the reference app: sales and records first, then general administration.
final List<AppModule> appModules = [
  AppModule(key: 'dashboard', label: (l) => l.navHome, group: ModuleGroup.overview,
      icon: Icons.space_dashboard_outlined, color: AppColors.dashboard, page: () => const HomePage()),
  AppModule(key: 'quotes', label: (l) => l.navQuotes, group: ModuleGroup.sales,
      icon: Icons.verified_outlined, color: AppColors.quotes, page: () => const QuotesPage()),
  AppModule(key: 'orders', label: (l) => l.navOrders, group: ModuleGroup.sales,
      icon: Icons.receipt_long_outlined, color: AppColors.orders, page: () => const OrdersPage()),
  AppModule(key: 'opportunities', label: (l) => l.navOpportunities, group: ModuleGroup.sales,
      icon: Icons.trending_up, color: AppColors.opportunities, page: () => const OpportunitiesPage()),
  AppModule(key: 'leads', label: (l) => l.navLeads, group: ModuleGroup.sales,
      icon: Icons.person_search_outlined, color: AppColors.leads, page: () => ModuleListPage.leads()),
  AppModule(key: 'contracts', label: (l) => l.navContracts, group: ModuleGroup.sales,
      icon: Icons.description_outlined, color: AppColors.contracts, page: () => ModuleListPage.contracts()),
  AppModule(key: 'contacts', label: (l) => l.navContacts, group: ModuleGroup.database,
      icon: Icons.person_outline, color: AppColors.contacts, page: () => const ContactsPage()),
  AppModule(key: 'companies', label: (l) => l.navCompanies, group: ModuleGroup.database,
      icon: Icons.apartment_outlined, color: AppColors.companies, page: () => const CompaniesPage()),
  AppModule(key: 'products', label: (l) => l.navProducts, group: ModuleGroup.database,
      icon: Icons.inventory_2_outlined, color: AppColors.products, page: () => const ProductsPage()),
  AppModule(key: 'tags', label: (l) => l.navTags, group: ModuleGroup.database,
      icon: Icons.sell_outlined, color: AppColors.tags, page: () => const TagsPage()),
  AppModule(key: 'activities', label: (l) => l.navActivities, group: ModuleGroup.workspace,
      icon: Icons.event_available_outlined, color: AppColors.activities, page: () => ModuleListPage.activities()),
  AppModule(key: 'feed', label: (l) => l.navFeed, group: ModuleGroup.workspace,
      icon: Icons.forum_outlined, color: AppColors.feed, page: () => ModuleListPage.feed()),
  AppModule(key: 'goals', label: (l) => l.navGoals, group: ModuleGroup.workspace,
      icon: Icons.flag_outlined, color: AppColors.goals, page: () => ModuleListPage.goals()),
  AppModule(key: 'tickets', label: (l) => l.navTickets, group: ModuleGroup.service,
      icon: Icons.support_agent_outlined, color: AppColors.tickets, page: () => ModuleListPage.tickets()),
  AppModule(key: 'forms', label: (l) => l.navForms, group: ModuleGroup.service,
      icon: Icons.dynamic_form_outlined, color: AppColors.forms, page: () => ModuleListPage.forms()),
  AppModule(key: 'members', label: (l) => l.navUsers, group: ModuleGroup.general,
      icon: Icons.group_outlined, color: AppColors.admin, page: () => const UsersPage()),
  AppModule(key: 'departments', label: (l) => l.navDepartments, group: ModuleGroup.general,
      icon: Icons.account_tree_outlined, color: AppColors.admin, page: () => const DepartmentsPage()),
  AppModule(key: 'access', label: (l) => l.navAccessProfiles, group: ModuleGroup.general,
      icon: Icons.admin_panel_settings_outlined, color: AppColors.access, page: () => const AccessProfilesPage()),
  AppModule(key: 'settings', label: (l) => l.navSettings, group: ModuleGroup.general,
      icon: Icons.settings_outlined, color: AppColors.admin, page: () => const SettingsPage()),
];

AppModule? moduleByKey(String key) {
  for (final m in appModules) {
    if (m.key == key) return m;
  }
  return null;
}

/// Opens a record access page (owner, editors and readers) for any record type.
Widget accessRightsFor({required String recordType, required String recordId, required String title}) =>
    AccessRightsPage(recordType: recordType, recordId: recordId, title: title);
