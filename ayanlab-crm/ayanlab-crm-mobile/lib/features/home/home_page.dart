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
            Text(_profileSummary(context, session), style: const TextStyle(color: AppColors.muted)),
            const SizedBox(height: 18),
            if (_loading) const Center(child: Padding(padding: EdgeInsets.all(24), child: CircularProgressIndicator())),
            if (_error != null) Text(_error!, style: const TextStyle(color: AppColors.danger)),
            if (_dashboard != null) _Kpis(data: _dashboard!),
            const SizedBox(height: 22),
            Text(l.homeYourModules, style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w700)),
            const SizedBox(height: 12),
            GridView.count(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisCount: 3,
              mainAxisSpacing: 12,
              crossAxisSpacing: 12,
              childAspectRatio: 0.95,
              children: [
                for (var i = 0; i < tiles.length; i++)
                  StaggeredFadeIn(
                    index: i,
                    child: _Tile(module: tiles[i]),
                  ),
              ],
            ),
            if (tiles.isEmpty)
              Padding(
                padding: const EdgeInsets.only(top: 24),
                child: Text(l.homeNoModules, style: const TextStyle(color: AppColors.muted)),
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
    final items = <(String, String, Color)>[
      (l.kpiOpenPipeline, money(_n(data['openPipelineValue'])), AppColors.opportunities),
      (l.kpiWeighted, money(_n(data['weightedPipelineValue'])), AppColors.brand),
      (l.kpiWon, money(_n(data['wonValue'])), AppColors.success),
      (l.kpiOpenQuotes, '${_n(data['openQuotes']).toInt()}', AppColors.quotes),
      (l.kpiOrdersMonth, '${_n(data['ordersThisMonth']).toInt()}', AppColors.orders),
      (l.kpiContacts, '${_n(data['contacts']).toInt()}', AppColors.contacts),
    ];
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
                color: AppColors.surface,
                borderRadius: BorderRadius.circular(16),
                border: Border(left: BorderSide(color: items[i].$3, width: 4)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(items[i].$1, style: const TextStyle(color: AppColors.muted, fontSize: 13)),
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
        decoration: BoxDecoration(color: AppColors.surface, borderRadius: BorderRadius.circular(16)),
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
