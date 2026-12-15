import 'package:flutter/material.dart';

import '../../app/api/api_client.dart';
import '../../app/data/crm_repo.dart';
import '../../app/models/models.dart';
import '../../app/theme/app_theme.dart';
import '../../app/widgets/kit.dart';
import '../../core/i18n/l10n_context.dart';

/// Who may access one record: owner, then editors and readers chosen from all users, departments and users.
class AccessRightsPage extends StatefulWidget {
  final String recordType; // company | contact | opportunity | quote | order | product
  final String recordId;
  final String title;
  const AccessRightsPage({super.key, required this.recordType, required this.recordId, required this.title});

  @override
  State<AccessRightsPage> createState() => _AccessRightsPageState();
}

class _Grant {
  final String type; // USER | DEPARTMENT | ALL
  final String? id;
  const _Grant(this.type, this.id);

  @override
  bool operator ==(Object other) => other is _Grant && other.type == type && other.id == id;

  @override
  int get hashCode => Object.hash(type, id);

  Map<String, dynamic> toJson() => {'type': type, 'id': id};
}

class _AccessRightsPageState extends State<AccessRightsPage> with SingleTickerProviderStateMixin {
  late final TabController _tabs = TabController(length: 2, vsync: this);
  final Set<_Grant> _editors = {};
  final Set<_Grant> _readers = {};
  List<Member> _members = [];
  List<Department> _departments = [];
  String _owner = '';
  String? _ownerProfileId;
  bool _loading = true;
  bool _saving = false;
  String? _error;

  @override
  void initState() {
    super.initState();
    _load();
  }

  @override
  void dispose() {
    _tabs.dispose();
    super.dispose();
  }

  Future<void> _load() async {
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      final results = await Future.wait([
        CrmRepo.access(widget.recordType, widget.recordId),
        CrmRepo.members(),
        CrmRepo.departments(),
      ]);
      final view = results[0] as Json;
      _owner = view['ownerName']?.toString() ?? '';
      _ownerProfileId = view['ownerProfileId']?.toString();
      _editors
        ..clear()
        ..addAll(_grants(view['editors']));
      _readers
        ..clear()
        ..addAll(_grants(view['readers']));
      _members = results[1] as List<Member>;
      _departments = results[2] as List<Department>;
    } on ApiException catch (e) {
      _error = e.message;
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  Iterable<_Grant> _grants(Object? raw) => (raw as List? ?? const []).whereType<Json>().map(
        (g) => _Grant(g['type']?.toString() ?? 'USER', g['granteeId']?.toString() ?? g['id']?.toString()),
      );

  Set<_Grant> get _active => _tabs.index == 0 ? _editors : _readers;

  void _toggle(_Grant g, bool on) {
    setState(() {
      if (on) {
        _active.add(g);
      } else {
        _active.remove(g);
      }
    });
  }

  Future<void> _save() async {
    setState(() => _saving = true);
    try {
      await CrmRepo.saveAccess(widget.recordType, widget.recordId, {
        'ownerProfileId': _ownerProfileId,
        'editors': [for (final g in _editors) g.toJson()],
        'readers': [for (final g in _readers) g.toJson()],
      });
      if (mounted) Navigator.pop(context, true);
    } on ApiException catch (e) {
      if (mounted) ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(e.message)));
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        iconTheme: const IconThemeData(color: AppColors.access),
        title: Text(context.l10n.accessRightsTitle),
        actions: [
          TextButton(
            onPressed: _loading || _saving ? null : _save,
            child: _saving
                ? const SizedBox(width: 18, height: 18, child: CircularProgressIndicator(strokeWidth: 2))
                : Text(context.l10n.save, style: const TextStyle(color: AppColors.access, fontWeight: FontWeight.w700)),
          ),
        ],
      ),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : _error != null
              ? ErrorState(message: _error!, onRetry: _load)
              : ListView(
                  children: [
                    ListTile(
                      title: Text(widget.title, style: const TextStyle(color: AppColors.muted)),
                      subtitle: Text(context.l10n.recordLabel),
                    ),
                    ListTile(
                      leading: const Icon(Icons.badge_outlined, color: AppColors.muted),
                      title: Text(context.l10n.ownerLabel),
                      trailing: Text(_owner, style: const TextStyle(color: AppColors.muted)),
                    ),
                    Container(height: 10, color: AppColors.surface),
                    TabBar(
                      controller: _tabs,
                      onTap: (_) => setState(() {}),
                      labelColor: AppColors.access,
                      unselectedLabelColor: AppColors.muted,
                      indicatorColor: AppColors.access,
                      tabs: [Tab(text: context.l10n.editors), Tab(text: context.l10n.readers)],
                    ),
                    _GrantRow(
                      label: context.l10n.allUsers,
                      checked: _active.contains(const _Grant('ALL', null)),
                      onChanged: (v) => _toggle(const _Grant('ALL', null), v),
                    ),
                    SectionLabel(context.l10n.navDepartments),
                    for (final d in _departments)
                      _GrantRow(
                        label: d.name,
                        checked: _active.contains(_Grant('DEPARTMENT', d.id)),
                        onChanged: (v) => _toggle(_Grant('DEPARTMENT', d.id), v),
                      ),
                    SectionLabel(context.l10n.navUsers),
                    for (final m in _members)
                      _GrantRow(
                        label: m.displayName,
                        checked: _active.contains(_Grant('USER', m.profileId)),
                        onChanged: (v) => _toggle(_Grant('USER', m.profileId), v),
                      ),
                    const SizedBox(height: 24),
                  ],
                ),
    );
  }
}

class _GrantRow extends StatelessWidget {
  final String label;
  final bool checked;
  final ValueChanged<bool> onChanged;
  const _GrantRow({required this.label, required this.checked, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return CheckboxListTile(
      value: checked,
      onChanged: (v) => onChanged(v ?? false),
      title: Text(label),
      controlAffinity: ListTileControlAffinity.trailing,
      activeColor: AppColors.access,
    );
  }
}
