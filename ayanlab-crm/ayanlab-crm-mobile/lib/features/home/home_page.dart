import 'package:flutter/material.dart';

import '../inbox/inbox_widgets.dart';
import '../../app/api/api_client.dart';
import '../../app/data/crm_repo.dart';
import '../../app/models/models.dart';
import '../../app/nav/app_drawer.dart';
import '../../app/nav/modules.dart';
import '../../app/nav/transitions.dart';
import '../../app/session/session.dart';
import '../../app/theme/app_theme.dart';
import '../../app/widgets/kit.dart';
import '../../core/i18n/l10n_context.dart';
import 'dashboard_cards.dart';
import 'system_home_page.dart';

/// Landing page after sign-in: headline figures the profile may see, and launcher tiles for its modules.
class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  Json? _dashboard;
  String? _error;
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final session = AppSession.instance;
    if (!session.can('crm:dashboard:read')) {
      setState(() => _loading = false);
      return;
    }
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      final data = await CrmRepo.dashboard();
      if (mounted) setState(() => _dashboard = data);
    } on ApiException catch (e) {
      if (mounted) setState(() => _error = e.message);
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final session = AppSession.instance;
    if (session.isSystemAdmin) return const SystemHomePage();
    final tiles = appModules.where((m) => m.key != 'dashboard' && session.canOpen(m.key)).toList();
    final fullName = session.displayName ?? session.email ?? '';
    final firstName = fullName.split(' ').first;
    return Scaffold(
      drawer: const AppDrawer(currentKey: 'dashboard'),
      appBar: AppBar(
        title: Text(l.navHome),
        actions: [
          const InboxActions(),
          IconButton(tooltip: l.refresh, onPressed: _load, icon: const Icon(Icons.refresh)),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: _load,
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
          children: [
            Text(l.homeHello(firstName),
                style: const TextStyle(fontSize: 24, fontWeight: FontWeight.w800)),
            const SizedBox(height: 4),
            Text(_profileSummary(context, session), style: TextStyle(color: AppColors.muted)),
            const SizedBox(height: 18),
            // Widgets follow the profile: administrators see the team, members see their own work.
            if (session.isOrgAdmin) const TeamOverviewCard() else const MyWorkCard(),
            const SizedBox(height: 12),
            const FeedPreviewCard(),
            const SizedBox(height: 12),
            if (_loading) const Center(child: Padding(padding: EdgeInsets.all(24), child: CircularProgressIndicator())),
            if (_error != null) Text(_error!, style: TextStyle(color: AppColors.danger)),
            if (_dashboard != null) _Kpis(data: _dashboard!),
            const SizedBox(height: 22),
            Text(l.homeYourModules, style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w700)),
            const SizedBox(height: 4),
            ModuleGroups(modules: tiles),
            if (tiles.isEmpty)
              Padding(
                padding: const EdgeInsets.only(top: 24),
                child: Text(l.homeNoModules, style: TextStyle(color: AppColors.muted)),
              ),
          ],
        ),
      ),
    );
  }

  String _profileSummary(BuildContext context, AppSession session) {
    final l = context.l10n;
    final role = session.roles.isEmpty
        ? l.roleMember
        : session.roles.first.toLowerCase().replaceAll('_', ' ');
    if (!session.restricted) return l.homeFullAccess(role);
    return l.homeRestricted(session.modules.length);
  }
}

class _Kpis extends StatelessWidget {
  final Json data;
  const _Kpis({required this.data});

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final session = AppSession.instance;
    final all = <(String, String, Color, String)>[
      (l.kpiOpenPipeline, money(_n(data['openPipelineValue'])), AppColors.opportunities, 'opportunities'),
      (l.kpiWeighted, money(_n(data['weightedPipelineValue'])), AppColors.brand, 'opportunities'),
      (l.kpiWon, money(_n(data['wonValue'])), AppColors.success, 'opportunities'),
      (l.kpiOpenQuotes, '${_n(data['openQuotes']).toInt()}', AppColors.quotes, 'quotes'),
      (l.kpiOrdersMonth, '${_n(data['ordersThisMonth']).toInt()}', AppColors.orders, 'orders'),
      (l.kpiContacts, '${_n(data['contacts']).toInt()}', AppColors.contacts, 'contacts'),
    ];
    final items = all.where((k) => session.canOpen(k.$4)).toList();
    if (items.isEmpty) return const SizedBox.shrink();
    return GridView.count(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisCount: 2,
      mainAxisSpacing: 10,
      crossAxisSpacing: 10,
      childAspectRatio: 1.7,
      children: [
        for (var i = 0; i < items.length; i++)
          StaggeredFadeIn(
            index: i,
            child: Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: AppColors.card,
                borderRadius: BorderRadius.circular(16),
                border: Border(left: BorderSide(color: items[i].$3, width: 4)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(items[i].$1, style: TextStyle(color: AppColors.muted, fontSize: 13)),
                  const SizedBox(height: 6),
                  FittedBox(
                    fit: BoxFit.scaleDown,
                    alignment: Alignment.centerLeft,
                    child: Text(items[i].$2, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w800)),
                  ),
                ],
              ),
            ),
          ),
      ],
    );
  }

  static num _n(Object? v) => v is num ? v : num.tryParse('$v') ?? 0;
}

class _Tile extends StatelessWidget {
  final AppModule module;
  const _Tile({required this.module});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(16),
      onTap: () => Navigator.of(context).push(slideRoute(module.page())),
      child: Container(
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(color: AppColors.card, borderRadius: BorderRadius.circular(16)),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(module.icon, color: AppColors.brand, size: 30),
            const SizedBox(height: 10),
            Text(module.label(context.l10n), textAlign: TextAlign.center, maxLines: 2, overflow: TextOverflow.ellipsis,
                style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 13)),
          ],
        ),
      ),
    );
  }
}

/// Module launcher grouped by area (Sales, Database, Workspace, Service, General). Only areas the profile reaches are shown.
class ModuleGroups extends StatelessWidget {
  final List<AppModule> modules;
  const ModuleGroups({super.key, required this.modules});

  static Map<ModuleGroup, List<AppModule>> groupedTiles(List<AppModule> tiles) {
    final out = <ModuleGroup, List<AppModule>>{};
    for (final g in ModuleGroup.values) {
      final items = tiles.where((m) => m.group == g).toList();
      if (items.isNotEmpty) out[g] = items;
    }
    return out;
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (final entry in groupedTiles(modules).entries) ...[
          const SizedBox(height: 14),
          Text(groupLabel(l, entry.key), style: TextStyle(color: AppColors.muted, fontSize: 13, fontWeight: FontWeight.w600)),
          const SizedBox(height: 10),
          GridView.count(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            crossAxisCount: 3,
            mainAxisSpacing: 12,
            crossAxisSpacing: 12,
            childAspectRatio: 0.95,
            children: [
              for (var i = 0; i < entry.value.length; i++)
                StaggeredFadeIn(index: i, child: _Tile(module: entry.value[i])),
            ],
          ),
        ],
      ],
    );
  }
}
