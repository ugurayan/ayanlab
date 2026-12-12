import 'package:flutter/material.dart';

import '../../core/l10n/app_localizations.dart';
import '../../core/widgets/design_system.dart';
import '../staffing/staffing_chrome.dart';
import '../staffing/staffing_theme.dart';

/// Already-localized content for [AdminListPage]. Built by `admin_screen_specs.dart`.
class AdminListSpec {
  const AdminListSpec({
    required this.description,
    required this.stats,
    required this.rows,
    this.exportLabel,
  });

  final String description;
  final List<(String label, String value)> stats;
  final List<AdminRowView> rows;

  /// When set, a "export" button is shown above the list.
  final String? exportLabel;
}

class AdminRowView {
  const AdminRowView({
    required this.title,
    required this.subtitle,
    this.badge,
    this.tone = VpBadgeTone.neutral,
    this.details = const [],
  });

  final String title;
  final String subtitle;
  final String? badge;
  final VpBadgeTone tone;

  /// Label / value pairs shown in the detail sheet.
  final List<(String label, String value)> details;
}

/// Shared list template for the back-office screens (workers, documents,
/// finance, catalogs, audits …). Search, summary tiles and a detail sheet.
class AdminListPage extends StatefulWidget {
  const AdminListPage({super.key, required this.spec});

  final AdminListSpec spec;

  @override
  State<AdminListPage> createState() => _AdminListPageState();
}

class _AdminListPageState extends State<AdminListPage> {
  String _query = '';

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;
    final spec = widget.spec;
    final q = _query.trim().toLowerCase();
    final rows = q.isEmpty
        ? spec.rows
        : spec.rows
            .where((r) =>
                r.title.toLowerCase().contains(q) ||
                r.subtitle.toLowerCase().contains(q))
            .toList();

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Text(spec.description, style: S.caption(context)),
        if (spec.stats.isNotEmpty) ...[
          const SizedBox(height: 12),
          Row(
            children: [
              for (var i = 0; i < spec.stats.length; i++) ...[
                if (i > 0) const SizedBox(width: 8),
                Expanded(
                  child: VpCard(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 10,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          spec.stats[i].$2,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            color: S.ink(context),
                            fontSize: 18,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        Text(
                          spec.stats[i].$1,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: S.caption(context).copyWith(fontSize: 12),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ],
          ),
        ],
        const SizedBox(height: 12),
        TextField(
          onChanged: (v) => setState(() => _query = v),
          decoration: staffField(
            context,
            hint: loc.admSearchHint,
            filled: true,
          ).copyWith(
            prefixIcon: Icon(Icons.search_rounded, color: S.muted(context)),
          ),
        ),
        if (spec.exportLabel != null) ...[
          const SizedBox(height: 10),
          Align(
            alignment: AlignmentDirectional.centerEnd,
            child: OutlinedButton.icon(
              onPressed: () => ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text(loc.admExportQueued)),
              ),
              icon: const Icon(Icons.file_download_outlined, size: 18),
              label: Text(spec.exportLabel!),
            ),
          ),
        ],
        const SizedBox(height: 12),
        if (spec.rows.isEmpty)
          _EmptyNote(text: loc.admNoItems)
        else if (rows.isEmpty)
          _EmptyNote(text: loc.searchEmpty)
        else
          for (final row in rows) _RowCard(row: row),
      ],
    );
  }
}

class _RowCard extends StatelessWidget {
  const _RowCard({required this.row});

  final AdminRowView row;

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: VpCard(
        onTap: () => showStaffSheet<void>(
          context,
          _DetailSheet(row: row, detailsLabel: loc.admDetails),
        ),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    row.title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      color: S.ink(context),
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    row.subtitle,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: S.caption(context),
                  ),
                ],
              ),
            ),
            if (row.badge != null) ...[
              const SizedBox(width: 8),
              VpBadge(label: row.badge!, tone: row.tone),
            ],
          ],
        ),
      ),
    );
  }
}

class _DetailSheet extends StatelessWidget {
  const _DetailSheet({required this.row, required this.detailsLabel});

  final AdminRowView row;
  final String detailsLabel;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(20, 4, 20, 20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(detailsLabel, style: S.caption(context)),
            const SizedBox(height: 4),
            Row(
              children: [
                Expanded(child: Text(row.title, style: S.section(context))),
                if (row.badge != null)
                  VpBadge(label: row.badge!, tone: row.tone),
              ],
            ),
            const SizedBox(height: 2),
            Text(row.subtitle, style: S.caption(context)),
            const SizedBox(height: 14),
            for (final (label, value) in row.details)
              Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(
                      width: 140,
                      child: Text(label, style: S.caption(context)),
                    ),
                    Expanded(
                      child: Text(
                        value,
                        style: S.body(context).copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _EmptyNote extends StatelessWidget {
  const _EmptyNote({required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 32),
      child: Center(
        child: Text(text, style: S.caption(context), textAlign: TextAlign.center),
      ),
    );
  }
}
