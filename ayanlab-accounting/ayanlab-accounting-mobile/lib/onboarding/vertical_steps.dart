import 'package:flutter/material.dart';

import '../core/i18n/l10n_context.dart';
import '../core/theme/app_theme.dart';

/// One row of the sign-up rail: a title and, once done, a one-line summary.
class VStep {
  const VStep({required this.title, this.summary});
  final String title;
  final String? summary;
}

/// The sign-up wizard as one top-to-bottom page, the same as the web one:
/// a rail of numbered steps, done steps checked with their summary, and the current step opened below its title.
/// The opened step unrolls from the top when moving forward and from the bottom when moving back.
class VerticalSteps extends StatelessWidget {
  const VerticalSteps({
    super.key,
    required this.steps,
    required this.current,
    required this.body,
    this.forward = true,
  });

  final List<VStep> steps;
  final int current;
  final Widget body;
  final bool forward;

  @override
  Widget build(BuildContext context) {
    final reduce = MediaQuery.of(context).disableAnimations;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (var i = 0; i < steps.length; i++)
          _StepRow(
            index: i,
            step: steps[i],
            state: i < current ? _State.done : (i == current ? _State.current : _State.todo),
            last: i == steps.length - 1,
            reduce: reduce,
            child: i == current
                ? AnimatedSwitcher(
                    duration: reduce ? Duration.zero : const Duration(milliseconds: 420),
                    switchInCurve: Curves.easeOutCubic,
                    switchOutCurve: Curves.easeInCubic,
                    transitionBuilder: (child, anim) => FadeTransition(
                      opacity: anim,
                      child: SizeTransition(
                        sizeFactor: anim,
                        axisAlignment: forward ? -1 : 1,
                        child: child,
                      ),
                    ),
                    child: KeyedSubtree(key: ValueKey<int>(current), child: body),
                  )
                : null,
          ),
      ],
    );
  }
}

enum _State { done, current, todo }

class _StepRow extends StatelessWidget {
  const _StepRow({
    required this.index,
    required this.step,
    required this.state,
    required this.last,
    required this.reduce,
    this.child,
  });

  final int index;
  final VStep step;
  final _State state;
  final bool last;
  final bool reduce;
  final Widget? child;

  static const _dot = 32.0;

  @override
  Widget build(BuildContext context) {
    final done = state == _State.done;
    final current = state == _State.current;
    final label = Text(
      step.title,
      style: TextStyle(
        fontSize: current ? 18 : 15,
        fontWeight: current ? FontWeight.w700 : FontWeight.w600,
        letterSpacing: current ? -0.2 : 0,
        color: state == _State.todo ? AppColors.outline : AppColors.onSurface,
      ),
    );
    return Stack(
      children: [
        // The rail behind the dots: teal where the steps are done, grey after.
        if (!last)
          Positioned(
            left: _dot / 2 - 1,
            top: _dot,
            bottom: 0,
            child: AnimatedContainer(
              duration: reduce ? Duration.zero : const Duration(milliseconds: 320),
              width: 2,
              color: done ? AppColors.primary : AppColors.surfaceContainer,
            ),
          ),
        Padding(
          padding: EdgeInsets.only(bottom: last ? 0 : 18),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AnimatedContainer(
                duration: reduce ? Duration.zero : const Duration(milliseconds: 320),
                width: _dot,
                height: _dot,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: done || current ? AppColors.primary : AppColors.surfaceLowest,
                  border: Border.all(
                    color: done || current ? AppColors.primary : AppColors.outlineVariant,
                    width: 2,
                  ),
                  boxShadow: current
                      ? [BoxShadow(color: AppColors.primary.withValues(alpha: 0.18), spreadRadius: 4)]
                      : null,
                ),
                child: done
                    ? const Icon(Icons.check_rounded, size: 18, color: AppColors.onPrimary)
                    : Text(
                        '${index + 1}',
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w700,
                          color: current ? AppColors.onPrimary : AppColors.outline,
                        ),
                      ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    SizedBox(height: _dot, child: Align(alignment: Alignment.centerLeft, child: label)),
                    if (done && step.summary != null)
                      Text(
                        step.summary!,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(fontSize: 13, color: AppColors.onSurfaceVariant),
                      ),
                    if (child != null) Padding(padding: const EdgeInsets.only(top: 8), child: child),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

/// The card that holds the rail, with the wizard title above the steps.
class WizardCard extends StatelessWidget {
  const WizardCard({super.key, required this.child});
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    return Container(
      padding: const EdgeInsets.fromLTRB(20, 24, 20, 24),
      decoration: BoxDecoration(
        color: AppColors.surfaceLowest,
        borderRadius: BorderRadius.circular(AppRadii.xl),
        border: Border.all(color: const Color(0x1F6E7977)),
        boxShadow: const [BoxShadow(color: Color(0x0F005C55), blurRadius: 24, offset: Offset(0, 8))],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            l.authSignupTitle,
            style: const TextStyle(fontSize: 26, fontWeight: FontWeight.w700, letterSpacing: -0.4, color: AppColors.onSurface),
          ),
          const SizedBox(height: 4),
          Text(l.gsWizardSub, style: const TextStyle(fontSize: 14, color: AppColors.onSurfaceVariant)),
          const SizedBox(height: 22),
          child,
        ],
      ),
    );
  }
}

/// Brand mark, name and tagline at the top of the sign-up page.
class WizardBrand extends StatelessWidget {
  const WizardBrand({super.key});

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 34,
          height: 34,
          alignment: Alignment.center,
          decoration: BoxDecoration(color: AppColors.primary, borderRadius: BorderRadius.circular(10)),
          child: const Icon(Icons.account_balance_wallet_outlined, size: 18, color: AppColors.onPrimary),
        ),
        const SizedBox(width: 10),
        Flexible(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(l.appName, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w700, color: AppColors.onSurface)),
              Text(
                l.gsBrandTagline,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(fontSize: 11, color: AppColors.onSurfaceVariant),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

/// Back on the left, the primary action on the right, the same on every step.
class WizardFooter extends StatelessWidget {
  const WizardFooter({
    super.key,
    required this.backLabel,
    required this.onBack,
    required this.nextLabel,
    required this.onNext,
    this.busy = false,
  });

  final String backLabel;
  final VoidCallback? onBack;
  final String nextLabel;
  final VoidCallback? onNext;
  final bool busy;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 20),
      child: Row(
        children: [
          OutlinedButton.icon(
            onPressed: busy ? null : onBack,
            icon: const Icon(Icons.arrow_back_rounded, size: 18),
            label: Text(backLabel),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: FilledButton(
              onPressed: busy ? null : onNext,
              child: busy
                  ? const SizedBox(width: 20, height: 20, child: CircularProgressIndicator(strokeWidth: 2, color: AppColors.onPrimary))
                  : Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Flexible(child: Text(nextLabel, overflow: TextOverflow.ellipsis)),
                        const SizedBox(width: 6),
                        const Icon(Icons.arrow_forward_rounded, size: 18),
                      ],
                    ),
            ),
          ),
        ],
      ),
    );
  }
}
