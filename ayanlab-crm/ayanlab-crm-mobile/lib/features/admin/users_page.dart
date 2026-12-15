import 'package:flutter/material.dart';

import '../../app/api/api_client.dart';
import '../../app/data/crm_repo.dart';
import '../../app/models/models.dart';
import '../../app/session/session.dart';
import '../../app/theme/app_theme.dart';
import '../../app/widgets/app_scaffold.dart';
import '../../app/widgets/kit.dart';
import '../../core/i18n/l10n_context.dart';

/// People in the company and the access profile each one works under.
class UsersPage extends StatefulWidget {
  const UsersPage({super.key});

  @override
  State<UsersPage> createState() => _UsersPageState();
}

class _UsersPageState extends State<UsersPage> {
  List<Member> _members = [];
  Map<String, AccessProfile> _profiles = {};
  Map<String, String> _departments = {};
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
      final results = await Future.wait([CrmRepo.members(), CrmRepo.accessProfiles(), CrmRepo.departments()]);
      if (!mounted) return;
      setState(() {
        _members = results[0] as List<Member>;
        _profiles = {for (final p in results[1] as List<AccessProfile>) p.id: p};
        _departments = {for (final d in results[2] as List<Department>) d.id: d.name};
      });
    } on ApiException catch (e) {
      if (mounted) setState(() => _error = e.message);
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  Future<void> _assign(Member m) async {
    final profiles = _profiles.values.toList();
    final result = await showModalBottomSheet<_Choice>(
      context: context,
      showDragHandle: true,
      isScrollControlled: true,
      builder: (ctx) => SafeArea(
        child: ListView(
          shrinkWrap: true,
          padding: const EdgeInsets.only(bottom: 16),
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 4, 16, 8),
              child: Text(context.l10n.accessProfileFor(m.displayName),
                  style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w700)),
            ),
            ListTile(
              leading: const Icon(Icons.all_inclusive, color: AppColors.success),
              title: Text(context.l10n.fullAccess),
              subtitle: Text(context.l10n.fullAccessHint),
              trailing: m.accessProfileId == null ? const Icon(Icons.check, color: AppColors.success) : null,
              onTap: () => Navigator.pop(ctx, const _Choice(null)),
            ),
            for (final p in profiles)
              ListTile(
                leading: const Icon(Icons.badge_outlined),
                title: Text(p.name),
                subtitle: Text(context.l10n.profileSummary('${p.modules.length}', '${p.memberCount}')),
                trailing: m.accessProfileId == p.id ? const Icon(Icons.check, color: AppColors.success) : null,
                onTap: () => Navigator.pop(ctx, _Choice(p.id)),
              ),
          ],
        ),
      ),
    );
    if (result == null) return;
    try {
      await CrmRepo.assignAccessProfile(m.id, result.profileId);
      await _load();
      if (m.profileId == AppSession.instance.profileId) await AppSession.instance.refreshContext();
    } on ApiException catch (e) {
      if (mounted) ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(e.message)));
    }
  }

  @override
  Widget build(BuildContext context) {
    final canAssign = AppSession.instance.can('crm:access:manage');
    return ModuleScaffold(
      moduleKey: 'members',
      title: context.l10n.navUsers,
      accent: AppColors.admin,
      body: _loading && _members.isEmpty
          ? const Center(child: CircularProgressIndicator())
          : _error != null
              ? ErrorState(message: _error!, onRetry: _load)
              : RefreshIndicator(
                  onRefresh: _load,
                  child: ListView(
                    children: [
                      SectionLabel(context.l10n.sectionPeople),
                      if (_members.isEmpty)
                        EmptyState(icon: Icons.group_outlined, title: context.l10n.noUsers,
                            message: context.l10n.usersEmptyHint),
                      for (var i = 0; i < _members.length; i++)
                        StaggeredFadeIn(
                          index: i,
                          child: RecordTile(
                            leading: Avatar(text: Avatar.initialsOf(_members[i].displayName), color: AppColors.admin),
                            title: _members[i].displayName,
                            subtitle: [
                              _members[i].jobTitle,
                              _departments[_members[i].departmentId],
                              _members[i].active ? null : context.l10n.inactive,
                            ].where((s) => s != null && s.isNotEmpty).join(' · '),
                            trailing: _ProfileChip(
                              label: _members[i].accessProfileId == null
                                  ? context.l10n.fullAccess
                                  : (_profiles[_members[i].accessProfileId]?.name ?? context.l10n.profileFallback),
                              restricted: _members[i].accessProfileId != null,
                            ),
                            onTap: canAssign ? () => _assign(_members[i]) : null,
                          ),
                        ),
                      if (canAssign)
                        Padding(
                          padding: const EdgeInsets.all(16),
                          child: Text(context.l10n.usersTapHint,
                              style: TextStyle(color: AppColors.muted)),
                        ),
                    ],
                  ),
                ),
    );
  }
}

class _Choice {
  final String? profileId;
  const _Choice(this.profileId);
}

class _ProfileChip extends StatelessWidget {
  final String label;
  final bool restricted;
  const _ProfileChip({required this.label, required this.restricted});

  @override
  Widget build(BuildContext context) {
    final color = restricted ? AppColors.access : AppColors.success;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(color: color.withValues(alpha: 0.12), borderRadius: BorderRadius.circular(20)),
      child: Text(label, style: TextStyle(color: color, fontSize: 12, fontWeight: FontWeight.w600)),
    );
  }
}
