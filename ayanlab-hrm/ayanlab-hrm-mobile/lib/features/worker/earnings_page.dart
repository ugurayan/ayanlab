import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../staffing/staffing_theme.dart';
import 'contribute_page.dart';
import 'onboarding_checklist_page.dart';
import 'worker_models.dart';
import 'worker_store.dart';
import 'package:ayanlab_hrm_mobile/core/l10n/app_localizations.dart';

/// Earnings summary cards (M3-16).
class EarningsPage extends StatelessWidget {
  const EarningsPage({super.key, this.embedded = false});

  final bool embedded;

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;
    final store = context.watch<WorkerStore>();
    final e = store.earnings;
    final body = ListView(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
      children: [
        Text(e?.monthLabel ?? loc.thisMonth, style: S.section(context)),
        const SizedBox(height: 8),
        Text(
          formatMoney(e?.earnedCents ?? 0),
          style: S.section(context).copyWith(fontSize: 28),
        ),
        Text(
          loc.pendingAmount(formatMoney(e?.pendingCents ?? 0)),
          style: S.caption(context),
        ),
        const SizedBox(height: 16),
        for (final card in e?.incentiveCards ?? const <IncentiveCard>[]) ...[
          Container(
            width: double.infinity,
            margin: const EdgeInsets.only(bottom: 12),
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              border: Border.all(color: S.line(context)),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(card.title, style: S.body(context).copyWith(fontWeight: FontWeight.w700)),
                const SizedBox(height: 4),
                Text(card.subtitle, style: S.caption(context)),
                const SizedBox(height: 10),
                FilledButton(
                  onPressed: () {
                    final cta = card.cta.toLowerCase();
                    if (cta.contains('refer')) {
                      Navigator.of(context).pushNamed('/referrals');
                    } else if (cta.contains('onboarding')) {
                      Navigator.of(context).push(
                        MaterialPageRoute<void>(
                          builder: (_) => const OnboardingChecklistPage(),
                        ),
                      );
                    } else if (cta.contains('contribute')) {
                      Navigator.of(context).push(
                        MaterialPageRoute<void>(
                          builder: (_) => const ContributePage(),
                        ),
                      );
                    } else {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text(loc.mockTagged(card.cta))),
                      );
                    }
                  },
                  style: FilledButton.styleFrom(
                    backgroundColor: const Color(0xFF0037B0),
                  ),
                  child: Text(card.cta),
                ),
              ],
            ),
          ),
        ],
      ],
    );

    if (embedded) return body;
    return Scaffold(
      backgroundColor: S.bg(context),
      appBar: AppBar(
        title: Text(loc.uiEarnings, style: S.title(context)),
        backgroundColor: S.bg(context),
        foregroundColor: S.ink(context),
        elevation: 0,
      ),
      body: body,
    );
  }
}
