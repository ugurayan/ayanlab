import 'package:flutter/material.dart';

import '../../features/staffing/staffing_theme.dart';

/// Status / feedback badge — Stitch Cobalt Crisp.
enum VpBadgeTone { success, pending, alert, info, neutral }

class VpBadge extends StatelessWidget {
  const VpBadge({
    super.key,
    required this.label,
    this.tone = VpBadgeTone.neutral,
    this.icon,
  });

  final String label;
  final VpBadgeTone tone;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    final (fg, bg) = switch (tone) {
      VpBadgeTone.success => (S.green, S.greenSoft),
      VpBadgeTone.pending => (S.warning, S.warningSoft),
      VpBadgeTone.alert => (S.danger, S.dangerSoft),
      VpBadgeTone.info => (S.accent, S.accentSoft),
      VpBadgeTone.neutral => (S.muted(context), S.chip(context)),
    };
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: fg.withValues(alpha: 0.25)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[
            Icon(icon, size: 12, color: fg),
            const SizedBox(width: 4),
          ],
          Text(
            label,
            style: TextStyle(
              color: fg,
              fontSize: 11,
              fontWeight: FontWeight.w700,
              letterSpacing: 0.2,
            ),
          ),
        ],
      ),
    );
  }
}

/// White / surface card with soft elevation.
class VpCard extends StatelessWidget {
  const VpCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(14),
    this.onTap,
    this.color,
  });

  final Widget child;
  final EdgeInsetsGeometry padding;
  final VoidCallback? onTap;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    final card = Container(
      padding: padding,
      decoration: BoxDecoration(
        color: color ?? S.bg(context),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: S.line(context)),
        boxShadow: S.cardShadow(context),
      ),
      child: child,
    );
    if (onTap == null) return card;
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(14),
        child: card,
      ),
    );
  }
}

/// Cobalt promo banner (Find shifts "Set yourself up for success").
class VpPromoBanner extends StatelessWidget {
  const VpPromoBanner({
    super.key,
    required this.title,
    required this.cta,
    required this.onPressed,
    this.subtitle,
  });

  final String title;
  final String? subtitle;
  final String cta;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [S.accent, S.accentContainer],
        ),
        boxShadow: S.cardShadow(context),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    height: 1.25,
                  ),
                ),
                if (subtitle != null) ...[
                  const SizedBox(height: 4),
                  Text(
                    subtitle!,
                    style: TextStyle(
                      color: Colors.white.withValues(alpha: 0.88),
                      fontSize: 13,
                      height: 1.3,
                    ),
                  ),
                ],
              ],
            ),
          ),
          const SizedBox(width: 12),
          FilledButton(
            onPressed: onPressed,
            style: FilledButton.styleFrom(
              backgroundColor: Colors.white,
              foregroundColor: S.accent,
              minimumSize: const Size(0, 40),
              padding: const EdgeInsets.symmetric(horizontal: 18),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(999),
              ),
              textStyle: const TextStyle(
                fontWeight: FontWeight.w700,
                fontSize: 14,
              ),
            ),
            child: Text(cta),
          ),
        ],
      ),
    );
  }
}

/// Pill primary / outline buttons matching Stitch.
ButtonStyle vpPrimaryButtonStyle({bool enabled = true}) {
  return FilledButton.styleFrom(
    backgroundColor: enabled ? S.accent : const Color(0xFFCBD5E1),
    foregroundColor: Colors.white,
    disabledBackgroundColor: const Color(0xFFCBD5E1),
    disabledForegroundColor: Colors.white,
    minimumSize: const Size.fromHeight(48),
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(999)),
    textStyle: const TextStyle(fontWeight: FontWeight.w700, letterSpacing: 0.2),
  );
}

ButtonStyle vpOutlineButtonStyle(BuildContext context) {
  return OutlinedButton.styleFrom(
    foregroundColor: S.ink(context),
    minimumSize: const Size.fromHeight(48),
    side: BorderSide(color: S.line(context)),
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(999)),
    textStyle: const TextStyle(fontWeight: FontWeight.w700, letterSpacing: 0.2),
  );
}

ButtonStyle vpDangerButtonStyle() {
  return FilledButton.styleFrom(
    backgroundColor: S.danger,
    foregroundColor: Colors.white,
    minimumSize: const Size.fromHeight(48),
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(999)),
    textStyle: const TextStyle(fontWeight: FontWeight.w700, letterSpacing: 0.2),
  );
}
