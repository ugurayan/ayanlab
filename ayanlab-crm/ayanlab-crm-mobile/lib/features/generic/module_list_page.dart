import 'package:flutter/material.dart';

import '../../app/api/api_client.dart';
import '../../app/data/crm_repo.dart';
import '../../app/models/models.dart';
import '../../app/theme/app_theme.dart';
import '../../app/widgets/app_scaffold.dart';
import '../../app/widgets/kit.dart';
import '../../core/i18n/l10n_context.dart';
import '../../core/l10n/app_localizations.dart';
import '../activities/activity_form_page.dart';

typedef L10nText = String Function(AppLocalizations l);

/// Read-only list for modules that share one layout: a title, a subtitle, and a detail sheet of fields.
class ModuleListPage extends StatefulWidget {
  final String moduleKey;
  final L10nText title;
  final String path;
  final Color color;
  final IconData icon;
  final String Function(Json) titleOf;
  final String? Function(Json, AppLocalizations) subtitleOf;
  final List<(L10nText, String Function(Json))> details;
  /// When set, the list shows an add button that opens this page and reloads on success.
  final Widget Function()? newPage;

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
    this.newPage,
  });

  static String _s(Object? v) => v?.toString() ?? '';
  static String _when(Object? v) =>
      v == null ? '' : (DateTime.tryParse(v.toString()) == null ? v.toString() : shortDate(v.toString()));
  static String _join(Iterable<String> parts) => parts.where((x) => x.isNotEmpty).join(' · ');

  factory ModuleListPage.leads() => ModuleListPage(
        moduleKey: 'leads', title: (l) => l.navLeads, path: '/crm/api/leads', color: AppColors.leads,
        icon: Icons.person_search_outlined,
        titleOf: (j) => _s(j['name']),
        subtitleOf: (j, l) => _join([_s(j['companyName']), _s(j['status'])]),
        details: [
          ((l) => l.detailContact, (j) => _s(j['contactName'])),
          ((l) => l.detailEmail, (j) => _s(j['email'])),
          ((l) => l.detailPhone, (j) => _s(j['phone'])),
          ((l) => l.detailSource, (j) => _s(j['source'])),
          ((l) => l.detailRating, (j) => _s(j['rating'])),
          ((l) => l.detailEstimatedValue,
              (j) => j['estimatedValue'] == null ? '' : money(double.tryParse('${j['estimatedValue']}') ?? 0, _s(j['currency']))),
          ((l) => l.detailStatus, (j) => _s(j['status'])),
        ],
      );

  factory ModuleListPage.activities() => ModuleListPage(
        moduleKey: 'activities', title: (l) => l.navActivities, path: '/crm/api/activities',
        color: AppColors.activities, icon: Icons.event_available_outlined,
        newPage: () => const ActivityFormPage(),
        titleOf: (j) => _s(j['subject']),
        subtitleOf: (j, l) => _join([activityKindLabel(l, _s(j['kind'])), _s(j['status']), _when(j['dueAt'])]),
        details: [
          ((l) => l.detailType, (j) => _s(j['kind'])),
          ((l) => l.detailStatus, (j) => _s(j['status'])),
          ((l) => l.detailDue, (j) => _when(j['dueAt'])),
          ((l) => l.detailDurationMinutes, (j) => _s(j['durationMinutes'])),
          ((l) => l.detailNotes, (j) => _s(j['notes'])),
        ],
      );

  factory ModuleListPage.tickets() => ModuleListPage(
        moduleKey: 'tickets', title: (l) => l.navTickets, path: '/crm/api/tickets', color: AppColors.tickets,
        icon: Icons.support_agent_outlined,
        titleOf: (j) => _s(j['subject']),
        subtitleOf: (j, l) => _join([_s(j['status']), _s(j['priority'])]),
        details: [
          ((l) => l.detailStatus, (j) => _s(j['status'])),
          ((l) => l.detailPriority, (j) => _s(j['priority'])),
          ((l) => l.detailSource, (j) => _s(j['source'])),
          ((l) => l.detailCategory, (j) => _s(j['category'])),
          ((l) => l.detailDescription, (j) => _s(j['description'])),
        ],
      );

  factory ModuleListPage.contracts() => ModuleListPage(
        moduleKey: 'contracts', title: (l) => l.navContracts, path: '/crm/api/contracts', color: AppColors.contracts,
        icon: Icons.description_outlined,
        titleOf: (j) => _s(j['title']),
        subtitleOf: (j, l) => _join([_s(j['status']), _when(j['endDate'])]),
        details: [
          ((l) => l.detailStatus, (j) => _s(j['status'])),
          ((l) => l.detailStart, (j) => _when(j['startDate'])),
          ((l) => l.detailEnd, (j) => _when(j['endDate'])),
          ((l) => l.detailValue,
              (j) => j['value'] == null ? '' : money(double.tryParse('${j['value']}') ?? 0, _s(j['currency']))),
          ((l) => l.detailNotes, (j) => _s(j['notes'])),
        ],
      );

  factory ModuleListPage.goals() => ModuleListPage(
        moduleKey: 'goals', title: (l) => l.navGoals, path: '/crm/api/goals', color: AppColors.goals,
        icon: Icons.flag_outlined,
        titleOf: (j) => _s(j['name']),
        subtitleOf: (j, l) => _join([_s(j['metric']), _s(j['period'])]),
        details: [
          ((l) => l.detailMetric, (j) => _s(j['metric'])),
          ((l) => l.detailPeriod, (j) => _s(j['period'])),
          ((l) => l.detailTarget, (j) => _s(j['target'])),
          ((l) => l.detailActive, (j) => j['active'] == true ? 'yes' : 'no'),
        ],
      );

  factory ModuleListPage.forms() => ModuleListPage(
        moduleKey: 'forms', title: (l) => l.navForms, path: '/crm/api/forms', color: AppColors.forms,
        icon: Icons.dynamic_form_outlined,
        titleOf: (j) => _s(j['name']),
        subtitleOf: (j, l) => _join([_s(j['category']), j['published'] == true ? l.published : l.draft]),
        details: [
          ((l) => l.detailCategory, (j) => _s(j['category'])),
          ((l) => l.detailPublished, (j) => j['published'] == true ? 'yes' : 'no'),
          ((l) => l.detailDescription, (j) => _s(j['description'])),
        ],
      );

  factory ModuleListPage.feed() => ModuleListPage(
        moduleKey: 'feed', title: (l) => l.navFeed, path: '/crm/api/feed', color: AppColors.feed,
        icon: Icons.forum_outlined,
        titleOf: (j) => _s(j['body']).split('\n').first,
        subtitleOf: (j, l) => _join([
          _when(j['createdAt']),
          l.likesCount(_s(j['likeCount'])),
          l.commentsCount(_s(j['commentCount'])),
        ]),
        details: [
          ((l) => l.detailPosted, (j) => _when(j['createdAt'])),
          ((l) => l.detailMessage, (j) => _s(j['body'])),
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

  String _yesNo(AppLocalizations l, String v) => v == 'yes' ? l.yes : (v == 'no' ? l.no : v);

  void _show(Json item) {
    final l = context.l10n;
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
                ListTile(title: Text(_yesNo(l, fn(item))), subtitle: Text(label(l))),
          ],
        ),
      ),
    );
  }

  Future<void> _create() async {
    final created = await Navigator.of(context).push<bool>(
      MaterialPageRoute(builder: (_) => widget.newPage!()),
    );
    if (created == true) _load();
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    return ModuleScaffold(
      moduleKey: widget.moduleKey,
      title: widget.title(l),
      accent: widget.color,
      floatingAction: widget.newPage == null
          ? null
          : FloatingActionButton(
              backgroundColor: widget.color,
              onPressed: _create,
              child: const Icon(Icons.add, color: Colors.white),
            ),
      body: _loading && _items.isEmpty
          ? const Center(child: CircularProgressIndicator())
          : _error != null
              ? ErrorState(message: _error!, onRetry: _load)
              : _items.isEmpty
                  ? EmptyState(icon: widget.icon, title: l.nothingHere)
                  : RefreshIndicator(
                      onRefresh: _load,
                      child: ListView.builder(
                        itemCount: _items.length,
                        itemBuilder: (_, i) {
                          final item = _items[i];
                          final name = widget.titleOf(item);
                          return StaggeredFadeIn(
                            index: i,
                            child: RecordTile(
                              leading: IconBubble(icon: widget.icon, color: widget.color),
                              title: name.isEmpty ? l.untitled : name,
                              subtitle: widget.subtitleOf(item, l),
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
