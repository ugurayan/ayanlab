import 'package:flutter/material.dart';

import '../../app/api/api_client.dart';
import '../../app/data/crm_repo.dart';
import '../../app/models/models.dart';
import '../../app/nav/modules.dart';
import '../../app/nav/transitions.dart';
import '../../app/session/session.dart';
import '../../app/theme/app_theme.dart';
import '../../app/widgets/app_scaffold.dart';
import '../../app/widgets/kit.dart';

/// Access profiles: each one is a set of modules. Assign them to users on the Users screen.
class AccessProfilesPage extends StatefulWidget {
  const AccessProfilesPage({super.key});

  @override
  State<AccessProfilesPage> createState() => _AccessProfilesPageState();
}

class _AccessProfilesPageState extends State<AccessProfilesPage> {
  List<AccessProfile> _items = [];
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
      final list = await CrmRepo.accessProfiles();
      if (mounted) setState(() => _items = list);
    } on ApiException catch (e) {
      if (mounted) setState(() => _error = e.message);
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  Future<void> _open(AccessProfile? p) async {
    final saved = await Navigator.of(context).push<bool>(formRoute(AccessProfileFormPage(existing: p)));
    if (saved == true) _load();
  }

  @override
  Widget build(BuildContext context) {
    final canManage = AppSession.instance.can('crm:access:manage');
    return ModuleScaffold(
      moduleKey: 'access',
      title: 'Access profiles',
      accent: AppColors.access,
      actions: [
        if (canManage) IconButton(icon: const Icon(Icons.add), tooltip: 'New profile', onPressed: () => _open(null)),
      ],
      body: _loading && _items.isEmpty
          ? const Center(child: CircularProgressIndicator())
          : _error != null
              ? ErrorState(message: _error!, onRetry: _load)
              : _items.isEmpty
                  ? EmptyState(
                      icon: Icons.admin_panel_settings_outlined,
                      title: 'No access profiles',
                      message: 'Without a profile a user sees every module their role allows.',
                      actionLabel: canManage ? 'New profile' : null,
                      onAction: () => _open(null),
                    )
                  : RefreshIndicator(
                      onRefresh: _load,
                      child: ListView.builder(
                        itemCount: _items.length,
                        itemBuilder: (_, i) {
                          final p = _items[i];
                          return StaggeredFadeIn(
                            index: i,
                            child: RecordTile(
                              leading: IconBubble(icon: Icons.badge_outlined, color: AppColors.access),
                              title: p.name,
                              subtitle: '${p.modules.length} modules · ${p.memberCount} members',
                              trailing: const Icon(Icons.chevron_right, color: AppColors.muted),
                              onTap: canManage ? () => _open(p) : null,
                            ),
                          );
                        },
                      ),
                    ),
    );
  }
}

/// Name, description and a switch per module. Switching a module off hides it for everyone on this profile.
class AccessProfileFormPage extends StatefulWidget {
  final AccessProfile? existing;
  const AccessProfileFormPage({super.key, this.existing});

  @override
  State<AccessProfileFormPage> createState() => _AccessProfileFormPageState();
}

class _AccessProfileFormPageState extends State<AccessProfileFormPage> {
  final _form = GlobalKey<FormState>();
  late final _name = TextEditingController(text: widget.existing?.name);
  late final _description = TextEditingController(text: widget.existing?.description);
  late final Set<String> _selected = {...?widget.existing?.modules};
  bool _saving = false;

  List<ModuleInfo> get _catalog {
    final server = AppSession.instance.catalog;
    if (server.isNotEmpty) return server;
    return [for (final m in appModules) ModuleInfo(m.key, m.label, m.group)];
  }

  @override
  void dispose() {
    _name.dispose();
    _description.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    if (!_form.currentState!.validate()) return;
    if (_selected.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Choose at least one module')));
      return;
    }
    setState(() => _saving = true);
    try {
      await CrmRepo.saveAccessProfile(
        widget.existing?.id,
        _name.text.trim(),
        _description.text.trim().isEmpty ? null : _description.text.trim(),
        _selected.toList(),
      );
      if (mounted) Navigator.pop(context, true);
    } on ApiException catch (e) {
      if (mounted) ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(e.message)));
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  Future<void> _delete() async {
    try {
      await CrmRepo.deleteAccessProfile(widget.existing!.id);
      if (mounted) Navigator.pop(context, true);
    } on ApiException catch (e) {
      if (mounted) ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(e.message)));
    }
  }

  @override
  Widget build(BuildContext context) {
    final editing = widget.existing != null;
    final groups = <String, List<ModuleInfo>>{};
    for (final m in _catalog) {
      groups.putIfAbsent(m.group.isEmpty ? 'Other' : m.group, () => []).add(m);
    }
    return Scaffold(
      appBar: AppBar(
        leading: TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Cancel', style: TextStyle(color: AppColors.access)),
        ),
        leadingWidth: 96,
        title: Text(editing ? 'Edit profile' : 'New profile'),
        actions: [
          if (editing) IconButton(icon: const Icon(Icons.delete_outline), onPressed: _delete),
          TextButton(
            onPressed: _saving ? null : _save,
            child: const Text('Save', style: TextStyle(color: AppColors.access, fontWeight: FontWeight.w700)),
          ),
        ],
      ),
      body: Form(
        key: _form,
        child: ListView(
          padding: const EdgeInsets.only(bottom: 40),
          children: [
            const SectionLabel('Profile'),
            FieldRow(controller: _name, label: 'Name', required: true),
            FieldRow(controller: _description, label: 'Description', maxLines: 2),
            for (final entry in groups.entries) ...[
              SectionLabel(entry.key),
              for (final m in entry.value)
                SwitchListTile(
                  title: Text(m.label),
                  secondary: Icon(moduleByKey(m.key)?.icon ?? Icons.apps_outlined,
                      color: moduleByKey(m.key)?.color ?? AppColors.muted),
                  value: _selected.contains(m.key),
                  onChanged: (v) => setState(() => v ? _selected.add(m.key) : _selected.remove(m.key)),
                ),
            ],
          ],
        ),
      ),
    );
  }
}
