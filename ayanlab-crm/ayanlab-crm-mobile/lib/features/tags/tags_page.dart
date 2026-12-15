import 'package:flutter/material.dart';

import '../../app/api/api_client.dart';
import '../../app/data/crm_repo.dart';
import '../../app/models/models.dart';
import '../../app/session/session.dart';
import '../../app/theme/app_theme.dart';
import '../../app/widgets/app_scaffold.dart';
import '../../app/widgets/kit.dart';
import '../../core/i18n/l10n_context.dart';

/// Manage the tag catalogue: type a tag and press return to add it.
class TagsPage extends StatefulWidget {
  const TagsPage({super.key});

  @override
  State<TagsPage> createState() => _TagsPageState();
}

class _TagsPageState extends State<TagsPage> {
  final _input = TextEditingController();
  List<TagItem> _tags = [];
  bool _loading = true;
  String? _error;

  static const _palette = ['#2E9C8A', '#E8A33D', '#5C6BC0', '#EF5350', '#8E3FB8', '#4CAF50', '#3FA0E8'];

  @override
  void initState() {
    super.initState();
    _load();
  }

  @override
  void dispose() {
    _input.dispose();
    super.dispose();
  }

  Future<void> _load() async {
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      final tags = await CrmRepo.tags();
      tags.sort((a, b) => a.name.toLowerCase().compareTo(b.name.toLowerCase()));
      if (mounted) setState(() => _tags = tags);
    } on ApiException catch (e) {
      if (mounted) setState(() => _error = e.message);
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  Future<void> _add(String raw) async {
    final name = raw.trim();
    if (name.isEmpty) return;
    final color = _palette[_tags.length % _palette.length];
    try {
      await CrmRepo.createTag(name, color);
      _input.clear();
      await _load();
    } on ApiException catch (e) {
      if (mounted) ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(e.message)));
    }
  }

  Future<void> _remove(TagItem t) async {
    try {
      await CrmRepo.deleteTag(t.id);
      await _load();
    } on ApiException catch (e) {
      if (mounted) ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(e.message)));
    }
  }

  @override
  Widget build(BuildContext context) {
    final canEdit = AppSession.instance.can('crm:tags:create');
    return ModuleScaffold(
      moduleKey: 'tags',
      title: context.l10n.manageTags,
      accent: AppColors.tags,
      body: Column(
        children: [
          Container(
            color: AppColors.surface,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
            child: TextField(
              controller: _input,
              enabled: canEdit,
              textInputAction: TextInputAction.done,
              decoration: InputDecoration(hintText: context.l10n.tagInputHint),
              onSubmitted: _add,
            ),
          ),
          Expanded(
            child: _loading && _tags.isEmpty
                ? const Center(child: CircularProgressIndicator())
                : _error != null
                    ? ErrorState(message: _error!, onRetry: _load)
                    : _tags.isEmpty
                        ? EmptyState(icon: Icons.sell_outlined, title: context.l10n.noTags,
                            message: context.l10n.tagsEmptyHint)
                        : RefreshIndicator(
                            onRefresh: _load,
                            child: ListView.builder(
                              itemCount: _tags.length,
                              itemBuilder: (_, i) {
                                final t = _tags[i];
                                return StaggeredFadeIn(
                                  index: i,
                                  child: ListTile(
                                    leading: CircleAvatar(
                                      radius: 9,
                                      backgroundColor: _parse(t.color),
                                    ),
                                    title: Text(t.name),
                                    trailing: canEdit
                                        ? IconButton(
                                            icon: const Icon(Icons.close, color: AppColors.muted),
                                            onPressed: () => _remove(t),
                                          )
                                        : null,
                                  ),
                                );
                              },
                            ),
                          ),
          ),
        ],
      ),
    );
  }

  static Color _parse(String hex) {
    final v = int.tryParse(hex.replaceFirst('#', ''), radix: 16) ?? 0x7C8B99;
    return Color(0xFF000000 | v);
  }
}
