import 'package:flutter/material.dart';

import '../../app/api/api_client.dart';
import '../../app/data/crm_repo.dart';
import '../../app/models/models.dart';
import '../../app/session/session.dart';
import '../../app/theme/app_theme.dart';
import '../../app/widgets/app_scaffold.dart';
import '../../app/widgets/kit.dart';

/// Read-only list for modules that share one layout: a title, a subtitle, and a detail sheet of fields.
class ModuleListPage extends StatefulWidget {
  final String moduleKey;
  final String title;
  final String path;
  final Color color;
  final IconData icon;
  final String Function(Json) titleOf;
  final String? Function(Json) subtitleOf;
  final List<(String, String Function(Json))> details;

  const ModuleListPage({
    super.key,
    required this.moduleKey,
    required this.title,
    required this.path,
    required this.color,
    required this.icon,
    required this.titleOf,
    required this.subtitleOf,
    required this.details,
  });

  static String _s(Object? v) => v?.toString() ?? '';
  static String _when(Object? v) => v == null ? '' : (DateTime.tryParse(v.toString()) == null ? v.toString() : shortDate(v.toString()));

  factory ModuleListPage.leads() => ModuleListPage(
        moduleKey: 'leads', title: 'Leads', path: '/crm/api/leads', color: AppColors.leads, icon: Icons.person_search_outlined,
        titleOf: (j) => _s(j['name']),
        subtitleOf: (j) => [_s(j['companyName']), _s(j['status'])].where((x) => x.isNotEmpty).join(' · '),
        details: [
          ('Contact', (j) => _s(j['contactName'])),
          ('Email', (j) => _s(j['email'])),
          ('Phone', (j) => _s(j['phone'])),
          ('Source', (j) => _s(j['source'])),
          ('Rating', (j) => _s(j['rating'])),
          ('Estimated value', (j) => j['estimatedValue'] == null ? '' : money(double.tryParse('${j['estimatedValue']}') ?? 0, _s(j['currency']))),
          ('Status', (j) => _s(j['status'])),
        ],
      );

  factory ModuleListPage.activities() => ModuleListPage(
        moduleKey: 'activities', title: 'Activities', path: '/crm/api/activities', color: AppColors.activities,
        icon: Icons.event_available_outlined,
        titleOf: (j) => _s(j['subject']),
        subtitleOf: (j) => [_s(j['kind']), _s(j['status']), _when(j['dueAt'])].where((x) => x.isNotEmpty).join(' · '),
        details: [
          ('Type', (j) => _s(j['kind'])),
          ('Status', (j) => _s(j['status'])),
          ('Due', (j) => _when(j['dueAt'])),
          ('Duration (min)', (j) => _s(j['durationMinutes'])),
          ('Notes', (j) => _s(j['notes'])),
        ],
      );

  factory ModuleListPage.tickets() => ModuleListPage(
        moduleKey: 'tickets', title: 'Help desk', path: '/crm/api/tickets', color: AppColors.tickets,
        icon: Icons.support_agent_outlined,
        titleOf: (j) => _s(j['subject']),
        subtitleOf: (j) => [_s(j['status']), _s(j['priority'])].where((x) => x.isNotEmpty).join(' · '),
        details: [
          ('Status', (j) => _s(j['status'])),
          ('Priority', (j) => _s(j['priority'])),
          ('Source', (j) => _s(j['source'])),
          ('Category', (j) => _s(j['category'])),
          ('Description', (j) => _s(j['description'])),
        ],
      );

  factory ModuleListPage.contracts() => ModuleListPage(
        moduleKey: 'contracts', title: 'Contracts', path: '/crm/api/contracts', color: AppColors.contracts,
        icon: Icons.description_outlined,
        titleOf: (j) => _s(j['title']),
        subtitleOf: (j) => [_s(j['status']), _when(j['endDate'])].where((x) => x.isNotEmpty).join(' · '),
        details: [
          ('Status', (j) => _s(j['status'])),
          ('Start', (j) => _when(j['startDate'])),
          ('End', (j) => _when(j['endDate'])),
          ('Value', (j) => j['value'] == null ? '' : money(double.tryParse('${j['value']}') ?? 0, _s(j['currency']))),
          ('Notes', (j) => _s(j['notes'])),
        ],
      );

  factory ModuleListPage.goals() => ModuleListPage(
        moduleKey: 'goals', title: 'Goals', path: '/crm/api/goals', color: AppColors.goals, icon: Icons.flag_outlined,
        titleOf: (j) => _s(j['name']),
        subtitleOf: (j) => [_s(j['metric']), _s(j['period'])].where((x) => x.isNotEmpty).join(' · '),
        details: [
          ('Metric', (j) => _s(j['metric'])),
          ('Period', (j) => _s(j['period'])),
          ('Target', (j) => _s(j['target'])),
          ('Active', (j) => j['active'] == true ? 'Yes' : 'No'),
        ],
      );

  factory ModuleListPage.forms() => ModuleListPage(
        moduleKey: 'forms', title: 'Forms', path: '/crm/api/forms', color: AppColors.forms, icon: Icons.dynamic_form_outlined,
        titleOf: (j) => _s(j['name']),
        subtitleOf: (j) => [_s(j['category']), j['published'] == true ? 'Published' : 'Draft'].where((x) => x.isNotEmpty).join(' · '),
        details: [
          ('Category', (j) => _s(j['category'])),
          ('Published', (j) => j['published'] == true ? 'Yes' : 'No'),
          ('Description', (j) => _s(j['description'])),
        ],
      );

  factory ModuleListPage.feed() => ModuleListPage(
        moduleKey: 'feed', title: 'News feed', path: '/crm/api/feed', color: AppColors.feed, icon: Icons.forum_outlined,
        titleOf: (j) => _s(j['body']).split('\n').first,
        subtitleOf: (j) => '${_when(j['createdAt'])} · ${_s(j['likeCount'])} likes · ${_s(j['commentCount'])} comments',
        details: [
          ('Posted', (j) => _when(j['createdAt'])),
          ('Message', (j) => _s(j['body'])),
        ],
      );

  @override
  State<ModuleListPage> createState() => _ModuleListPageState();
}

class _ModuleListPageState extends State<ModuleListPage> {
  List<Json> _items = [];
  bool _loading = true;
  String? _error;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      final list = await CrmRepo.list(widget.path);
      if (mounted) setState(() => _items = list);
    } on ApiException catch (e) {
      if (mounted) setState(() => _error = e.message);
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  void _show(Json item) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (ctx) => SafeArea(
        child: ListView(
          shrinkWrap: true,
          padding: const EdgeInsets.only(bottom: 20),
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 4, 16, 12),
              child: Text(widget.titleOf(item), style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w800)),
            ),
            for (final (label, fn) in widget.details)
              if (fn(item).isNotEmpty)
                ListTile(title: Text(fn(item)), subtitle: Text(label)),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ModuleScaffold(
      moduleKey: widget.moduleKey,
      title: widget.title,
      accent: widget.color,
      body: _loading && _items.isEmpty
          ? const Center(child: CircularProgressIndicator())
          : _error != null
              ? ErrorState(message: _error!, onRetry: _load)
              : _items.isEmpty
                  ? EmptyState(icon: widget.icon, title: 'Nothing here yet')
                  : RefreshIndicator(
                      onRefresh: _load,
                      child: ListView.builder(
                        itemCount: _items.length,
                        itemBuilder: (_, i) {
                          final item = _items[i];
                          return StaggeredFadeIn(
                            index: i,
                            child: RecordTile(
                              leading: IconBubble(icon: widget.icon, color: widget.color),
                              title: widget.titleOf(item).isEmpty ? '(untitled)' : widget.titleOf(item),
                              subtitle: widget.subtitleOf(item),
                              trailing: const Icon(Icons.chevron_right, color: AppColors.muted),
                              onTap: () => _show(item),
                            ),
                          );
                        },
                      ),
                    ),
    );
  }
}

/// Keeps the session import used by feature pages that only need the signed-in profile.
String signedInName() => AppSession.instance.displayName ?? AppSession.instance.email ?? '';
