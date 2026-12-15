import 'package:flutter/material.dart';

import '../../app/api/api_client.dart';
import '../../app/data/crm_repo.dart';
import '../../app/models/models.dart';
import '../../app/session/session.dart';
import '../../app/theme/app_theme.dart';
import '../../app/widgets/app_scaffold.dart';
import '../../app/widgets/kit.dart';
import '../../core/i18n/l10n_context.dart';

class DepartmentsPage extends StatefulWidget {
  const DepartmentsPage({super.key});

  @override
  State<DepartmentsPage> createState() => _DepartmentsPageState();
}

class _DepartmentsPageState extends State<DepartmentsPage> {
  List<Department> _items = [];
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
      final list = await CrmRepo.departments();
      if (mounted) setState(() => _items = list);
    } on ApiException catch (e) {
      if (mounted) setState(() => _error = e.message);
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  Future<void> _edit({Department? existing}) async {
    final name = TextEditingController(text: existing?.name);
    final code = TextEditingController(text: existing?.code);
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(existing == null ? context.l10n.newDepartment : context.l10n.editDepartment),
        content: Column(mainAxisSize: MainAxisSize.min, children: [
          TextField(controller: name, autofocus: true, decoration: InputDecoration(labelText: context.l10n.fieldName)),
          TextField(controller: code, decoration: InputDecoration(labelText: context.l10n.fieldCodeOptional)),
        ]),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx, false), child: Text(context.l10n.cancel)),
          FilledButton(onPressed: () => Navigator.pop(ctx, true), child: Text(context.l10n.save)),
        ],
      ),
    );
    final n = name.text.trim();
    final c = code.text.trim();
    name.dispose();
    code.dispose();
    if (ok != true || n.isEmpty) return;
    try {
      await CrmRepo.saveDepartment(existing?.id, n, c.isEmpty ? null : c);
      await _load();
    } on ApiException catch (e) {
      if (mounted) ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(e.message)));
    }
  }

  Future<void> _remove(Department d) async {
    try {
      await CrmRepo.deleteDepartment(d.id);
      await _load();
    } on ApiException catch (e) {
      if (mounted) ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(e.message)));
    }
  }

  @override
  Widget build(BuildContext context) {
    final canManage = AppSession.instance.can('crm:departments:create');
    return ModuleScaffold(
      moduleKey: 'departments',
      title: context.l10n.navDepartments,
      accent: AppColors.admin,
      actions: [
        if (canManage) IconButton(icon: const Icon(Icons.add), tooltip: context.l10n.newDepartment, onPressed: () => _edit()),
      ],
      body: _loading && _items.isEmpty
          ? const Center(child: CircularProgressIndicator())
          : _error != null
              ? ErrorState(message: _error!, onRetry: _load)
              : _items.isEmpty
                  ? EmptyState(
                      icon: Icons.account_tree_outlined,
                      title: context.l10n.noDepartments,
                      actionLabel: canManage ? context.l10n.newDepartment : null,
                      onAction: () => _edit(),
                    )
                  : RefreshIndicator(
                      onRefresh: _load,
                      child: ListView.builder(
                        itemCount: _items.length,
                        itemBuilder: (_, i) {
                          final d = _items[i];
                          return StaggeredFadeIn(
                            index: i,
                            child: RecordTile(
                              leading: IconBubble(icon: Icons.account_tree_outlined, color: AppColors.admin),
                              title: d.name,
                              subtitle: d.code,
                              onTap: canManage ? () => _edit(existing: d) : null,
                              trailing: canManage
                                  ? IconButton(icon: const Icon(Icons.delete_outline, color: AppColors.muted),
                                      onPressed: () => _remove(d))
                                  : null,
                            ),
                          );
                        },
                      ),
                    ),
    );
  }
}
