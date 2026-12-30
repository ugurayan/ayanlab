import 'package:flutter/material.dart';

import '../api/accounting_api.dart';
import '../core/i18n/l10n_context.dart';
import '../core/i18n/locale_notifier.dart';
import '../core/widgets/language_sheet.dart';
import 'cash_screen.dart';
import 'customers_screen.dart';
import 'dashboard_screen.dart';
import 'finance_sections.dart';
import 'invoices_screen.dart';
import 'notifications_button.dart';
import 'products_screen.dart';
import 'reports_hub_screen.dart';
import 'quotes_screen.dart';
import 'reports_screen.dart';
import 'settings_screen.dart';
import 'templates_screen.dart';

/// Ana kabuk: üstte başlık + dil, solda drawer (tüm bölümler), altta sekme çubuğu (ana 5 bölüm).
class HomeShell extends StatefulWidget {
  const HomeShell({super.key, required this.api, required this.locale, required this.can, required this.onSignOut});

  final AccountingApi api;
  final LocaleNotifier locale;
  /// Platform izin kontrolü: `accounting:<kaynak>:<işlem>`.
  final bool Function(String permission) can;
  final VoidCallback onSignOut;

  @override
  State<HomeShell> createState() => _HomeShellState();
}

enum _Section {
  dashboard, invoices, quotes, customers, products, cash, templates, reportsHub, reports, settings,
  suppliers, employees, expenses, checks, cashBankReport, cashFlow, stockCount,
}

class _HomeShellState extends State<HomeShell> {
  _Section _section = _Section.dashboard;

  /// Her artışta aktif bölüm "yeni ekle" akışını açar (FAB'den tetiklenir).
  final ValueNotifier<int> _addSignal = ValueNotifier<int>(0);

  static const _bottomSections = [
    _Section.dashboard,
    _Section.invoices,
    _Section.customers,
    _Section.products,
    _Section.reports,
  ];

  @override
  void dispose() {
    _addSignal.dispose();
    super.dispose();
  }

  /// Sekmenin gerektirdiği izin (authz/accounting.json ile aynı).
  static String _permissionFor(_Section s) => switch (s) {
        _Section.dashboard => 'accounting:dashboard:read',
        _Section.invoices => 'accounting:invoices:read',
        _Section.quotes => 'accounting:quotes:read',
        _Section.customers => 'accounting:customers:read',
        _Section.products => 'accounting:products:read',
        _Section.cash => 'accounting:cash_accounts:read',
        _Section.templates => 'accounting:document_templates:read',
        _Section.reportsHub || _Section.reports => 'accounting:reports:read',
        _Section.settings => 'accounting:business:read',
        _Section.suppliers => 'accounting:suppliers:read',
        _Section.employees => 'accounting:employees:read',
        _Section.expenses => 'accounting:expenses:read',
        _Section.checks => 'accounting:checks:read',
        _Section.cashBankReport || _Section.cashFlow => 'accounting:reports:read',
        _Section.stockCount => 'accounting:stock_counts:read',
      };

  bool _allowed(_Section s) => widget.can(_permissionFor(s));

  /// Seçili bölüm izinli değilse ilk izinli bölüm gösterilir.
  _Section get _effective =>
      _allowed(_section) ? _section : _Section.values.firstWhere(_allowed, orElse: () => _Section.dashboard);

  void _go(_Section s) {
    setState(() => _section = s);
    Navigator.of(context).maybePop(); // drawer açıksa kapat
  }

  String _title(BuildContext context, _Section s) {
    final l = context.l10n;
    return switch (s) {
      _Section.dashboard => l.navDashboard,
      _Section.invoices => l.navInvoices,
      _Section.quotes => l.navQuotes,
      _Section.customers => l.navCustomers,
      _Section.products => l.navProducts,
      _Section.cash => l.navCash,
      _Section.templates => l.navTemplates,
      _Section.reportsHub => l.navReportsHub,
      _Section.reports => l.navReports,
      _Section.settings => l.navSettings,
      _Section.suppliers => l.navSuppliers,
      _Section.employees => l.navEmployees,
      _Section.expenses => l.navExpenses,
      _Section.checks => l.navChecks,
      _Section.cashBankReport => l.navCashBankReport,
      _Section.cashFlow => l.navCashFlow,
      _Section.stockCount => l.navStockCount,
    };
  }

  IconData _icon(_Section s) => switch (s) {
        _Section.dashboard => Icons.space_dashboard_outlined,
        _Section.invoices => Icons.receipt_long_outlined,
        _Section.quotes => Icons.request_quote_outlined,
        _Section.customers => Icons.people_outline,
        _Section.products => Icons.inventory_2_outlined,
        _Section.cash => Icons.account_balance_wallet_outlined,
        _Section.templates => Icons.description_outlined,
        _Section.reportsHub => Icons.insights_outlined,
        _Section.reports => Icons.request_quote_outlined,
        _Section.settings => Icons.settings_outlined,
        _Section.suppliers => Icons.local_shipping_outlined,
        _Section.employees => Icons.badge_outlined,
        _Section.expenses => Icons.payments_outlined,
        _Section.checks => Icons.fact_check_outlined,
        _Section.cashBankReport => Icons.account_balance_outlined,
        _Section.cashFlow => Icons.stacked_line_chart,
        _Section.stockCount => Icons.inventory_outlined,
      };

  IconData _iconSelected(_Section s) => switch (s) {
        _Section.dashboard => Icons.space_dashboard,
        _Section.invoices => Icons.receipt_long,
        _Section.quotes => Icons.request_quote,
        _Section.customers => Icons.people,
        _Section.products => Icons.inventory_2,
        _Section.cash => Icons.account_balance_wallet,
        _Section.templates => Icons.description,
        _Section.reportsHub => Icons.insights,
        _Section.reports => Icons.request_quote,
        _Section.settings => Icons.settings,
        _Section.suppliers => Icons.local_shipping,
        _Section.employees => Icons.badge,
        _Section.expenses => Icons.payments,
        _Section.checks => Icons.fact_check,
        _Section.cashBankReport => Icons.account_balance,
        _Section.cashFlow => Icons.stacked_line_chart,
        _Section.stockCount => Icons.inventory,
      };

  /// Açılır-kapanır menü grubu; aktif bölüm bu grupta ise grup açık başlar.
  Widget _drawerGroup(BuildContext context, String title, List<_Section> items) {
    final visible = items.where(_allowed).toList();
    if (visible.isEmpty) return const SizedBox.shrink();
    return ExpansionTile(
      title: Text(title),
      initiallyExpanded: visible.contains(_effective),
      children: [for (final s in visible) _drawerItem(context, s)],
    );
  }

  Widget _drawerItem(BuildContext context, _Section s) {
    if (!_allowed(s)) return const SizedBox.shrink();
    return ListTile(
      contentPadding: const EdgeInsets.only(left: 24, right: 16),
      leading: Icon(_effective == s ? _iconSelected(s) : _icon(s)),
      title: Text(_title(context, s)),
      selected: _effective == s,
      onTap: () => _go(s),
    );
  }

  Widget _body() {
    final api = widget.api;
    final locale = widget.locale;
    return switch (_effective) {
      _Section.dashboard => DashboardSection(api: api),
      _Section.invoices => InvoicesSection(api: api, locale: locale, addSignal: _addSignal),
      _Section.quotes => QuotesSection(api: api, addSignal: _addSignal),
      _Section.customers => CustomersSection(api: api, addSignal: _addSignal),
      _Section.products => ProductsSection(api: api, addSignal: _addSignal),
      _Section.cash => CashSection(api: api, addSignal: _addSignal),
      _Section.templates => TemplatesSection(api: api, addSignal: _addSignal),
      _Section.reportsHub => ReportsHubSection(api: api),
      _Section.reports => ReportsSection(api: api),
      _Section.settings => SettingsSection(api: api),
      _Section.suppliers => SuppliersSection(api: api, addSignal: _addSignal),
      _Section.employees => EmployeesSection(api: api, addSignal: _addSignal),
      _Section.expenses => ExpensesSection(api: api, addSignal: _addSignal),
      _Section.checks => ChecksSection(api: api, addSignal: _addSignal),
      _Section.cashBankReport => CashBankReportSection(api: api),
      _Section.cashFlow => CashFlowSection(api: api),
      _Section.stockCount => StockCountSection(api: api),
    };
  }

  Widget? _fab(BuildContext context) {
    final l = context.l10n;
    return switch (_effective) {
      _Section.invoices => FloatingActionButton.extended(
          onPressed: () => _addSignal.value++,
          icon: const Icon(Icons.add),
          label: Text(l.invoicesNew),
        ),
      _Section.quotes => FloatingActionButton.extended(
          onPressed: () => _addSignal.value++,
          icon: const Icon(Icons.add),
          label: Text(l.quotesNew),
        ),
      _Section.customers => FloatingActionButton.extended(
          onPressed: () => _addSignal.value++,
          icon: const Icon(Icons.person_add_alt),
          label: Text(l.customersAdd),
        ),
      _Section.products => FloatingActionButton.extended(
          onPressed: () => _addSignal.value++,
          icon: const Icon(Icons.add),
          label: Text(l.productsAdd),
        ),
      _Section.cash => FloatingActionButton.extended(
          onPressed: () => _addSignal.value++,
          icon: const Icon(Icons.add),
          label: Text(l.cashAdd),
        ),
      _Section.templates => FloatingActionButton.extended(
          onPressed: () => _addSignal.value++,
          icon: const Icon(Icons.add),
          label: Text(l.templatesAdd),
        ),
      _Section.expenses => FloatingActionButton.extended(
          onPressed: () => _addSignal.value++,
          icon: const Icon(Icons.add),
          label: Text(l.expNew),
        ),
      _Section.suppliers => FloatingActionButton.extended(
          onPressed: () => _addSignal.value++,
          icon: const Icon(Icons.add),
          label: Text(l.supNew),
        ),
      _Section.employees => FloatingActionButton.extended(
          onPressed: () => _addSignal.value++,
          icon: const Icon(Icons.add),
          label: Text(l.empNew),
        ),
      _Section.checks => FloatingActionButton.extended(
          onPressed: () => _addSignal.value++,
          icon: const Icon(Icons.add),
          label: Text(l.chkAdd),
        ),
      _ => null,
    };
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final bottom = _bottomSections.where(_allowed).toList();
    final bottomIndex = bottom.indexOf(_effective);
    return Scaffold(
      appBar: AppBar(
        title: Text(_title(context, _effective)),
        actions: [
          OverdueNotifications(api: widget.api),
          IconButton(
            tooltip: l.navLogout,
            icon: const Icon(Icons.logout),
            onPressed: widget.onSignOut,
          ),
          IconButton(
            tooltip: l.commonLanguage,
            icon: const Icon(Icons.language),
            onPressed: () => showLanguageSheet(context, widget.locale),
          ),
        ],
      ),
      drawer: Drawer(
        child: SafeArea(
          child: ListView(
            children: [
              DrawerHeader(
                margin: EdgeInsets.zero,
                decoration: BoxDecoration(color: Theme.of(context).colorScheme.primaryContainer),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Text(l.appName, style: Theme.of(context).textTheme.titleLarge),
                    Text(l.appTagline, style: Theme.of(context).textTheme.bodySmall),
                  ],
                ),
              ),
              _drawerItem(context, _Section.dashboard),
              _drawerGroup(context, l.navGroupSales,
                  [_Section.invoices, _Section.quotes, _Section.customers, _Section.templates]),
              _drawerGroup(context, l.navGroupExpenses,
                  [_Section.expenses, _Section.suppliers, _Section.employees, _Section.reportsHub, _Section.reports]),
              _drawerGroup(context, l.navGroupCash,
                  [_Section.cash, _Section.checks, _Section.cashBankReport, _Section.cashFlow]),
              _drawerGroup(context, l.navStockGroup, [_Section.products, _Section.stockCount]),
              _drawerItem(context, _Section.settings),
              const Divider(),
              ListTile(
                leading: const Icon(Icons.language),
                title: Text(l.commonLanguage),
                onTap: () {
                  Navigator.of(context).maybePop();
                  showLanguageSheet(context, widget.locale);
                },
              ),
            ],
          ),
        ),
      ),
      body: KeyedSubtree(key: ValueKey(_effective), child: _body()),
      bottomNavigationBar: bottom.length < 2 ? null : NavigationBar(
        // Ayarlar alt çubukta yok; drawer'dan açılır, bu durumda çubuk son seçimi gösterir.
        selectedIndex: bottomIndex < 0 ? 0 : bottomIndex,
        onDestinationSelected: (i) => setState(() => _section = bottom[i]),
        destinations: [
          for (final s in bottom)
            NavigationDestination(
              icon: Icon(_icon(s)),
              selectedIcon: Icon(_iconSelected(s)),
              label: _title(context, s),
            ),
        ],
      ),
      floatingActionButton: _fab(context),
    );
  }
}
