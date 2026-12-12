import 'package:flutter/material.dart';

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

/// One navigable CRM module. [key] matches the server-side module key, so a profile that does not
/// include the key never shows the entry or opens the page.
class AppModule {
  final String key;
  final String label;
  final String group;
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
  AppModule(key: 'dashboard', label: 'Home', group: 'Overview', icon: Icons.space_dashboard_outlined,
      color: AppColors.dashboard, page: () => const HomePage()),
  AppModule(key: 'quotes', label: 'Quotes', group: 'Sales', icon: Icons.verified_outlined,
      color: AppColors.quotes, page: () => const QuotesPage()),
  AppModule(key: 'orders', label: 'Customer Orders', group: 'Sales', icon: Icons.receipt_long_outlined,
      color: AppColors.orders, page: () => const OrdersPage()),
  AppModule(key: 'opportunities', label: 'Opportunities', group: 'Sales', icon: Icons.trending_up,
      color: AppColors.opportunities, page: () => const OpportunitiesPage()),
  AppModule(key: 'leads', label: 'Leads', group: 'Sales', icon: Icons.person_search_outlined,
      color: AppColors.leads, page: () => ModuleListPage.leads()),
  AppModule(key: 'contracts', label: 'Contracts', group: 'Sales', icon: Icons.description_outlined,
      color: AppColors.contracts, page: () => ModuleListPage.contracts()),
  AppModule(key: 'contacts', label: 'Contacts', group: 'Database', icon: Icons.person_outline,
      color: AppColors.contacts, page: () => const ContactsPage()),
  AppModule(key: 'companies', label: 'Companies', group: 'Database', icon: Icons.apartment_outlined,
      color: AppColors.companies, page: () => const CompaniesPage()),
  AppModule(key: 'products', label: 'Products', group: 'Database', icon: Icons.inventory_2_outlined,
      color: AppColors.products, page: () => const ProductsPage()),
  AppModule(key: 'tags', label: 'Tags', group: 'Database', icon: Icons.sell_outlined,
      color: AppColors.tags, page: () => const TagsPage()),
  AppModule(key: 'activities', label: 'Activities', group: 'Workspace', icon: Icons.event_available_outlined,
      color: AppColors.activities, page: () => ModuleListPage.activities()),
  AppModule(key: 'feed', label: 'News feed', group: 'Workspace', icon: Icons.forum_outlined,
      color: AppColors.feed, page: () => ModuleListPage.feed()),
  AppModule(key: 'goals', label: 'Goals', group: 'Workspace', icon: Icons.flag_outlined,
      color: AppColors.goals, page: () => ModuleListPage.goals()),
  AppModule(key: 'tickets', label: 'Help desk', group: 'Service', icon: Icons.support_agent_outlined,
      color: AppColors.tickets, page: () => ModuleListPage.tickets()),
  AppModule(key: 'forms', label: 'Forms', group: 'Service', icon: Icons.dynamic_form_outlined,
      color: AppColors.forms, page: () => ModuleListPage.forms()),
  AppModule(key: 'members', label: 'Users', group: 'General', icon: Icons.group_outlined,
      color: AppColors.admin, page: () => const UsersPage()),
  AppModule(key: 'departments', label: 'Departments', group: 'General', icon: Icons.account_tree_outlined,
      color: AppColors.admin, page: () => const DepartmentsPage()),
  AppModule(key: 'access', label: 'Access profiles', group: 'General', icon: Icons.admin_panel_settings_outlined,
      color: AppColors.access, page: () => const AccessProfilesPage()),
  AppModule(key: 'settings', label: 'Settings', group: 'General', icon: Icons.settings_outlined,
      color: AppColors.admin, page: () => const SettingsPage()),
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
