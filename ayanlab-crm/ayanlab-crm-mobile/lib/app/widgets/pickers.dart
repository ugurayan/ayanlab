import 'package:flutter/material.dart';

import '../../core/i18n/l10n_context.dart';
import '../theme/app_theme.dart';

/// Bottom sheet with a search field that returns the chosen item, or null when dismissed.
/// Passing [allowClear] adds a row that returns the sentinel [clearChoice].
const clearChoice = '__clear__';

Future<T?> pickFromList<T>(
  BuildContext context, {
  required String title,
  required List<T> items,
  required String Function(T) labelOf,
  required String Function(T) idOf,
  String? selectedId,
  String? Function(T)? subtitleOf,
  bool allowClear = false,
}) {
  return showModalBottomSheet<T>(
    context: context,
    isScrollControlled: true,
    showDragHandle: true,
    builder: (sheetContext) {
      var query = '';
      return StatefulBuilder(builder: (ctx, setState) {
        final shown = items.where((i) => query.isEmpty || labelOf(i).toLowerCase().contains(query.toLowerCase())).toList();
        return SafeArea(
          child: SizedBox(
            height: MediaQuery.sizeOf(ctx).height * 0.7,
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 4, 16, 8),
                  child: Text(title, style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w700)),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: TextField(
                    onChanged: (v) => setState(() => query = v),
                    decoration: InputDecoration(
                      hintText: ctx.l10n.search,
                      prefixIcon: const Icon(Icons.search),
                      filled: true,
                      fillColor: AppColors.surface,
                      border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
                    ),
                  ),
                ),
                const SizedBox(height: 8),
                Expanded(
                  child: ListView(
                    children: [
                      if (allowClear)
                        ListTile(
                          leading: const Icon(Icons.clear, color: AppColors.muted),
                          title: Text(ctx.l10n.none, style: const TextStyle(color: AppColors.muted)),
                          onTap: () => Navigator.pop(ctx, null),
                        ),
                      for (final item in shown)
                        ListTile(
                          title: Text(labelOf(item)),
                          subtitle: subtitleOf == null ? null : Text(subtitleOf(item) ?? ''),
                          trailing: idOf(item) == selectedId
                              ? const Icon(Icons.check, color: AppColors.success)
                              : null,
                          onTap: () => Navigator.pop(ctx, item),
                        ),
                      if (shown.isEmpty)
                        Padding(
                          padding: const EdgeInsets.all(24),
                          child: Center(child: Text(ctx.l10n.nothingFound, style: const TextStyle(color: AppColors.muted))),
                        ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      });
    },
  );
}

/// Choice among fixed options (statuses, currencies, stages). Returns the chosen value.
Future<String?> pickOption(
  BuildContext context, {
  required String title,
  required Map<String, String> options,
  String? selected,
}) {
  return showModalBottomSheet<String>(
    context: context,
    showDragHandle: true,
    builder: (ctx) => SafeArea(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 4, 16, 8),
            child: Text(title, style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w700)),
          ),
          for (final e in options.entries)
            ListTile(
              title: Text(e.value),
              trailing: e.key == selected ? const Icon(Icons.check, color: AppColors.success) : null,
              onTap: () => Navigator.pop(ctx, e.key),
            ),
          const SizedBox(height: 8),
        ],
      ),
    ),
  );
}
