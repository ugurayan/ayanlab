import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../staffing/staffing_theme.dart';
import 'worker_models.dart';
import 'worker_store.dart';
import 'package:ayanlab_hrm_mobile/core/l10n/app_localizations.dart';

/// Skills catalog + phone/video assessment (M3-13).
class SkillsPage extends StatelessWidget {
  const SkillsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;
    final store = context.watch<WorkerStore>();
    return Scaffold(
      backgroundColor: S.bg(context),
      appBar: AppBar(
        title: Text(loc.skills, style: S.title(context)),
        backgroundColor: S.bg(context),
        foregroundColor: S.ink(context),
        elevation: 0,
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
        children: [
          Text(
            loc.uiShowcaseYourSkillsToConnect,
            style: S.caption(context),
          ),
          const SizedBox(height: 12),
          for (final c in store.skillCategories)
            ListTile(
              enabled: !c.locked,
              title: Text(
                c.name,
                style: S.body(context).copyWith(
                  color: c.locked ? S.muted(context) : null,
                ),
              ),
              subtitle: Text(loc.skillsCount(c.skillCount)),
              trailing: c.locked
                  ? Icon(Icons.lock_outline, color: S.muted(context))
                  : const Icon(Icons.chevron_right),
              onTap: c.locked
                  ? null
                  : () => Navigator.of(context).push(
                        MaterialPageRoute<void>(
                          builder: (_) => _SkillListPage(category: c),
                        ),
                      ),
            ),
        ],
      ),
    );
  }
}

class _SkillListPage extends StatelessWidget {
  const _SkillListPage({required this.category});

  final SkillCategory category;

  @override
  Widget build(BuildContext context) {
    final store = context.watch<WorkerStore>();
    final items = [
      for (final s in store.skills)
        if (s.categoryId == category.id) s,
    ];
    return Scaffold(
      backgroundColor: S.bg(context),
      appBar: AppBar(
        title: Text(category.name, style: S.title(context)),
        backgroundColor: S.bg(context),
        foregroundColor: S.ink(context),
        elevation: 0,
      ),
      body: ListView.separated(
        itemCount: items.length,
        separatorBuilder: (_, __) => const Divider(height: 1),
        itemBuilder: (context, i) {
          final s = items[i];
          return ListTile(
            title: Text(s.name),
            subtitle: Text(AppLocalizations.of(context)!.tasksCount(s.tasksCount)),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => Navigator.of(context).push(
              MaterialPageRoute<void>(
                builder: (_) => _SkillDetailPage(skill: s),
              ),
            ),
          );
        },
      ),
    );
  }
}

class _SkillDetailPage extends StatelessWidget {
  const _SkillDetailPage({required this.skill});

  final SkillItem skill;

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;
    return Scaffold(
      backgroundColor: S.bg(context),
      appBar: AppBar(
        title: Text(skill.name, style: S.title(context)),
        backgroundColor: S.bg(context),
        foregroundColor: S.ink(context),
        elevation: 0,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(skill.description, style: S.body(context)),
          const SizedBox(height: 20),
          Text(loc.uiDemonstrateYourSkills, style: S.section(context)),
          const SizedBox(height: 8),
          ListTile(
            title: Text(loc.uiCompleteAPhoneAssessment),
            trailing: const Icon(Icons.chevron_right),
            shape: RoundedRectangleBorder(
              side: BorderSide(color: S.line(context)),
              borderRadius: BorderRadius.circular(12),
            ),
            onTap: () => ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(loc.uiPhoneAssessmentQueuedMock)),
            ),
          ),
          const SizedBox(height: 10),
          ListTile(
            title: Text(loc.uiUploadAVideo),
            trailing: const Icon(Icons.chevron_right),
            shape: RoundedRectangleBorder(
              side: BorderSide(color: S.line(context)),
              borderRadius: BorderRadius.circular(12),
            ),
            onTap: () => ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(loc.uiVideoUploadStubMock)),
            ),
          ),
        ],
      ),
    );
  }
}
