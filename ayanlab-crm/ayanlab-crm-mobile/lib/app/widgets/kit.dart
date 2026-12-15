import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../core/i18n/l10n_context.dart';
import '../theme/app_theme.dart';

/// Coloured circle with a glyph, used in lists and launcher tiles.
class IconBubble extends StatelessWidget {
  final IconData icon;
  final Color color;
  final double size;
  const IconBubble({super.key, required this.icon, required this.color, this.size = 36});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(color: color, shape: BoxShape.circle),
      child: Icon(icon, color: Colors.white, size: size * 0.5),
    );
  }
}

/// Initials avatar with a soft tone; used for people and companies.
class Avatar extends StatelessWidget {
  final String text;
  final Color color;
  final double radius;
  final String? heroTag;
  const Avatar({super.key, required this.text, required this.color, this.radius = 22, this.heroTag});

  @override
  Widget build(BuildContext context) {
    final child = CircleAvatar(
      radius: radius,
      backgroundColor: color.withValues(alpha: 0.12),
      child: Text(
        text.isEmpty ? '?' : text,
        style: TextStyle(color: color, fontWeight: FontWeight.w700, fontSize: radius * 0.7),
      ),
    );
    return heroTag == null ? child : Hero(tag: heroTag!, child: child);
  }

  static String initialsOf(String name) {
    final parts = name.trim().split(RegExp(r'\s+')).where((p) => p.isNotEmpty).toList();
    if (parts.isEmpty) return '?';
    if (parts.length == 1) return parts.first.characters.first.toUpperCase();
    return (parts.first.characters.first + parts.last.characters.first).toUpperCase();
  }
}

/// Section label in the grey band style used across record screens.
class SectionLabel extends StatelessWidget {
  final String text;
  const SectionLabel(this.text, {super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      color: AppColors.surface,
      padding: const EdgeInsets.fromLTRB(16, 18, 16, 8),
      child: Text(
        text.toUpperCase(),
        style: const TextStyle(color: AppColors.muted, fontSize: 12, fontWeight: FontWeight.w600, letterSpacing: 0.4),
      ),
    );
  }
}

/// Grouped form row: label on top, value below; tap opens a picker when [onTap] is set.
class FormRow extends StatelessWidget {
  final String label;
  final String? value;
  final VoidCallback? onTap;
  final bool required;
  final bool showChevron;
  const FormRow({
    super.key,
    required this.label,
    this.value,
    this.onTap,
    this.required = false,
    this.showChevron = false,
  });

  @override
  Widget build(BuildContext context) {
    final hasValue = value != null && value!.isNotEmpty;
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    required ? '$label *' : label,
                    style: TextStyle(color: hasValue ? AppColors.muted : AppColors.ink, fontSize: hasValue ? 12 : 16),
                  ),
                  if (hasValue)
                    Padding(
                      padding: const EdgeInsets.only(top: 2),
                      child: Text(value!, style: const TextStyle(fontSize: 16)),
                    ),
                ],
              ),
            ),
            if (onTap != null || showChevron) const Icon(Icons.chevron_right, color: AppColors.muted),
          ],
        ),
      ),
    );
  }
}

/// Text input styled as a row, for use inside grouped forms.
class FieldRow extends StatelessWidget {
  final TextEditingController controller;
  final String label;
  final bool required;
  final TextInputType? keyboard;
  final int maxLines;
  final String? Function(String?)? validator;
  const FieldRow({
    super.key,
    required this.controller,
    required this.label,
    this.required = false,
    this.keyboard,
    this.maxLines = 1,
    this.validator,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: TextFormField(
        controller: controller,
        keyboardType: keyboard,
        maxLines: maxLines,
        minLines: 1,
        validator: validator ??
            (required
                ? (v) => (v == null || v.trim().isEmpty) ? context.l10n.fieldRequired(label) : null
                : null),
        decoration: InputDecoration(labelText: required ? '$label *' : label),
      ),
    );
  }
}

class SwitchRow extends StatelessWidget {
  final String label;
  final bool value;
  final ValueChanged<bool> onChanged;
  const SwitchRow({super.key, required this.label, required this.value, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return SwitchListTile(
      title: Text(label),
      value: value,
      onChanged: onChanged,
      contentPadding: const EdgeInsets.symmetric(horizontal: 16),
    );
  }
}

class EmptyState extends StatelessWidget {
  final IconData icon;
  final String title;
  final String? message;
  final String? actionLabel;
  final VoidCallback? onAction;
  const EmptyState({super.key, required this.icon, required this.title, this.message, this.actionLabel, this.onAction});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 96,
              height: 96,
              decoration: const BoxDecoration(color: AppColors.surface, shape: BoxShape.circle),
              child: Icon(icon, size: 40, color: AppColors.muted),
            ),
            const SizedBox(height: 18),
            Text(title, style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w700)),
            if (message != null) ...[
              const SizedBox(height: 6),
              Text(message!, textAlign: TextAlign.center, style: const TextStyle(color: AppColors.muted)),
            ],
            if (actionLabel != null && onAction != null) ...[
              const SizedBox(height: 20),
              FilledButton(onPressed: onAction, child: Text(actionLabel!)),
            ],
          ],
        ),
      ),
    );
  }
}

class ErrorState extends StatelessWidget {
  final String message;
  final VoidCallback onRetry;
  const ErrorState({super.key, required this.message, required this.onRetry});

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    return EmptyState(
      icon: Icons.cloud_off_outlined,
      title: l.errorGeneric,
      message: message,
      actionLabel: l.tryAgain,
      onAction: onRetry,
    );
  }
}

/// Alphabet index on the right edge of long lists (A-Z).
class AlphaIndex extends StatelessWidget {
  final ValueChanged<String> onLetter;
  final Color color;
  const AlphaIndex({super.key, required this.onLetter, required this.color});

  static const letters = ['A', 'B', 'C', 'D', 'E', 'F', 'G', 'H', 'I', 'J', 'K', 'L', 'M', 'N', 'O', 'P', 'R', 'S', 'T', 'U', 'V', 'Y', 'Z'];

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        for (final l in letters)
          GestureDetector(
            onTap: () => onLetter(l),
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 1, horizontal: 4),
              child: Text(l, style: TextStyle(color: color, fontSize: 11, fontWeight: FontWeight.w700)),
            ),
          ),
      ],
    );
  }
}

/// Entry in a record list: avatar or icon, two lines of text, optional trailing widget.
class RecordTile extends StatelessWidget {
  final Widget leading;
  final String title;
  final String? subtitle;
  final Widget? trailing;
  final VoidCallback? onTap;
  const RecordTile({super.key, required this.leading, required this.title, this.subtitle, this.trailing, this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        child: Row(
          children: [
            leading,
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, maxLines: 1, overflow: TextOverflow.ellipsis,
                      style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
                  if (subtitle != null && subtitle!.isNotEmpty)
                    Padding(
                      padding: const EdgeInsets.only(top: 2),
                      child: Text(subtitle!, maxLines: 1, overflow: TextOverflow.ellipsis,
                          style: const TextStyle(color: AppColors.muted, fontSize: 14)),
                    ),
                ],
              ),
            ),
            if (trailing != null) trailing!,
          ],
        ),
      ),
    );
  }
}

/// Fades and rises each child in order, for list entrances.
class StaggeredFadeIn extends StatelessWidget {
  final int index;
  final Widget child;
  const StaggeredFadeIn({super.key, required this.index, required this.child});

  @override
  Widget build(BuildContext context) {
    final delay = (index.clamp(0, 12)) * 35;
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: 1),
      duration: Duration(milliseconds: 260 + delay),
      curve: Curves.easeOutCubic,
      builder: (_, t, c) => Opacity(
        opacity: t,
        child: Transform.translate(offset: Offset(0, (1 - t) * 10), child: c),
      ),
      child: child,
    );
  }
}

/// Locale for number and date formatting, falling back to English when intl has no data for it.
String _formatLocale() {
  final tag = Intl.getCurrentLocale();
  try {
    NumberFormat.decimalPattern(tag);
    return tag;
  } catch (_) {
    return 'en_US';
  }
}

/// Money display in the active locale, for example 1,234.50 USD or 1.234,50 € in German.
String money(num value, [String currency = 'USD']) {
  try {
    return NumberFormat.simpleCurrency(locale: _formatLocale(), name: currency).format(value);
  } catch (_) {
    return '${NumberFormat.decimalPattern('en_US').format(value)} $currency';
  }
}

/// Localized numeric date, for example 1/5/2026 in en-US or 05.01.2026 in Turkish.
String shortDate(String? iso) {
  if (iso == null || iso.isEmpty) return '—';
  final d = DateTime.tryParse(iso);
  if (d == null) return iso;
  try {
    return DateFormat.yMd(_formatLocale()).format(d);
  } catch (_) {
    return iso;
  }
}
