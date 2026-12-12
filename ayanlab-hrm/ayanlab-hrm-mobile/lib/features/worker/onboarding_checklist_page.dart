import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../staffing/staffing_theme.dart';
import 'worker_models.dart';
import 'worker_store.dart';
import 'package:ayanlab_hrm_mobile/core/l10n/app_localizations.dart';

/// Worker onboarding document checklist (M3-29 · AKIŞ-20).
class OnboardingChecklistPage extends StatelessWidget {
  const OnboardingChecklistPage({super.key});

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;
    final store = context.watch<WorkerStore>();
    final steps = store.onboardingSteps;
    final done = steps.where((s) => s.status == OnboardingStepStatus.approved).length;
    final pct = steps.isEmpty ? 0 : ((done / steps.length) * 100).round();

    return Scaffold(
      backgroundColor: S.bg(context),
      appBar: AppBar(
        title: Text(loc.uiOnboarding, style: S.title(context)),
        backgroundColor: S.bg(context),
        foregroundColor: S.ink(context),
        elevation: 0,
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
        children: [
          Text(loc.percentComplete(pct), style: S.section(context)),
          const SizedBox(height: 4),
          Text(
            loc.uiUploadRequiredPaperworkReviewsUsually,
            style: S.caption(context),
          ),
          const SizedBox(height: 8),
          LinearProgressIndicator(
            value: pct / 100,
            backgroundColor: S.line(context),
            color: const Color(0xFF0037B0),
          ),
          const SizedBox(height: 20),
          for (final step in steps) ...[
            _StepTile(step: step),
            const SizedBox(height: 10),
          ],
        ],
      ),
    );
  }
}

class _StepTile extends StatelessWidget {
  const _StepTile({required this.step});

  final OnboardingStep step;

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;
    final store = context.read<WorkerStore>();
    final label = switch (step.status) {
      OnboardingStepStatus.pending => loc.uiNotStarted,
      OnboardingStepStatus.submitted => loc.uiWaitingForReview,
      OnboardingStepStatus.approved => loc.photoStatusApproved,
      OnboardingStepStatus.rejected => loc.uiNeedsResubmit,
    };
    final color = switch (step.status) {
      OnboardingStepStatus.approved => Colors.green.shade700,
      OnboardingStepStatus.rejected => Colors.red.shade700,
      OnboardingStepStatus.submitted => Colors.orange.shade800,
      OnboardingStepStatus.pending => S.muted(context),
    };

    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        border: Border.all(color: S.line(context)),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  step.title,
                  style: S.body(context).copyWith(fontWeight: FontWeight.w700),
                ),
              ),
              Text(label, style: S.caption(context).copyWith(color: color)),
            ],
          ),
          const SizedBox(height: 6),
          Text(step.description, style: S.caption(context)),
          if (step.status == OnboardingStepStatus.pending ||
              step.status == OnboardingStepStatus.rejected) ...[
            const SizedBox(height: 10),
            FilledButton(
              onPressed: () {
                store.submitOnboardingStep(step.id);
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text(loc.mockTagged(loc.stepSubmitted(step.title)))),
                );
              },
              style: FilledButton.styleFrom(backgroundColor: const Color(0xFF0037B0)),
              child: Text(loc.uiUploadSubmit),
            ),
          ],
        ],
      ),
    );
  }
}
