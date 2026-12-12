import 'package:flutter/material.dart';

import '../staffing/staffing_theme.dart';
import 'package:ayanlab_hrm_mobile/core/l10n/app_localizations.dart';

/// System admin review queue + decisions (mock · aligns with UI U2-03/04).
class ReviewsPage extends StatefulWidget {
  const ReviewsPage({super.key});

  @override
  State<ReviewsPage> createState() => _ReviewsPageState();
}

class _ReviewsPageState extends State<ReviewsPage> {
  final _items = <_Review>[
    _Review('Attire photo', 'queued', 'Worker · Barista'),
    _Review('Skill video', 'in_review', 'Worker · Bartender'),
    _Review('Certificate', 'needs_info', 'Worker · Chef'),
    _Review('Employer shift', 'queued', 'Org · Ayan Kitchen'),
    _Review('Position application', 'queued', 'Worker · Prep Cook'),
  ];

  final _audit = <String>[];

  Future<void> _decide(_Review item) async {
    final reason = await showModalBottomSheet<String>(
      context: context,
      builder: (ctx) {
        const codes = [
          'approve',
          'reject',
          'request_info',
        ];
        return SafeArea(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(title: Text(AppLocalizations.of(ctx)!.decideItem(_typeLabel(AppLocalizations.of(ctx)!, item.type)), style: S.section(ctx))),
              for (final c in codes)
                ListTile(
                  title: Text(_reasonLabel(AppLocalizations.of(ctx)!, c)),
                  onTap: () => Navigator.pop(ctx, c),
                ),
            ],
          ),
        );
      },
    );
    if (reason == null) return;
    setState(() {
      item.status = switch (reason) {
        'approve' => 'approved',
        'reject' => 'rejected',
        _ => 'needs_info',
      };
      _audit.insert(0, '${_typeLabel(AppLocalizations.of(context)!, item.type)}: ${_reasonLabel(AppLocalizations.of(context)!, reason)}');
    });
  }

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
      children: [
        Text(loc.reviews, style: S.section(context).copyWith(fontSize: 22)),
        const SizedBox(height: 4),
        Text(
          loc.uiMockApprovalQueueDecideWith,
          style: S.caption(context),
        ),
        const SizedBox(height: 12),
        for (final item in _items) ...[
          Container(
            margin: const EdgeInsets.only(bottom: 10),
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              border: Border.all(color: S.line(context)),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        _typeLabel(loc, item.type),
                        style: S.body(context).copyWith(fontWeight: FontWeight.w700),
                      ),
                      Text(item.subject, style: S.caption(context)),
                      Text(item.status, style: S.caption(context).copyWith(color: S.accent)),
                    ],
                  ),
                ),
                TextButton(
                  onPressed: () => _decide(item),
                  child: Text(loc.uiDecide),
                ),
              ],
            ),
          ),
        ],
        if (_audit.isNotEmpty) ...[
          const SizedBox(height: 8),
          Text(loc.uiAudit, style: S.section(context)),
          for (final line in _audit)
            Padding(
              padding: const EdgeInsets.only(top: 6),
              child: Text(line, style: S.caption(context)),
            ),
        ],
      ],
    );
  }
}

String _typeLabel(AppLocalizations loc, String type) => switch (type) {
      'Attire photo' => loc.taskKindAttire,
      'Skill video' => loc.reviewSkillVideo,
      'Certificate' => loc.taskKindCertificate,
      'Employer shift' => loc.reviewEmployerShift,
      'Position application' => loc.reviewPositionApplication,
      _ => type,
    };

String _reasonLabel(AppLocalizations loc, String code) => switch (code) {
      'approve' => loc.uiApprove,
      'reject' => loc.reviewActionReject,
      'request_info' => loc.reviewActionRequestInfo,
      _ => code,
    };

class _Review {
  _Review(this.type, this.status, this.subject);

  final String type;
  String status;
  final String subject;
}
