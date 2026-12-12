import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

import '../../core/widgets/design_system.dart';
import '../../core/widgets/skeleton.dart';
import '../staffing/staffing_theme.dart';
import 'required_tasks_page.dart';
import 'worker_models.dart';
import 'worker_store.dart';
import 'package:ayanlab_hrm_mobile/core/l10n/app_localizations.dart';

/// Shift detail + approval gate + book/cancel (M3-06..08).
class ShiftDetailPage extends StatelessWidget {
  const ShiftDetailPage({super.key, required this.shiftId});

  final String shiftId;

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;
    final store = context.watch<WorkerStore>();
    if (store.loading) {
      return Scaffold(
        backgroundColor: S.surface(context),
        appBar: AppBar(backgroundColor: S.surface(context), elevation: 0),
        body: const SkeletonDetail(),
      );
    }

    final shift = store.shiftById(shiftId);
    if (shift == null) {
      return Scaffold(
        appBar: AppBar(title: Text(loc.uiShift)),
        body: Center(child: Text(loc.uiShiftNotFound)),
      );
    }

    final booked = store.isBooked(shiftId);
    WorkerBooking? booking;
    for (final b in store.upcomingBookings) {
      if (b.shiftId == shiftId) {
        booking = b;
        break;
      }
    }

    return Scaffold(
      backgroundColor: S.surface(context),
      appBar: AppBar(
        backgroundColor: S.surface(context),
        foregroundColor: S.ink(context),
        elevation: 0,
        title: Text(shift.position, style: S.title(context)),
        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.ios_share),
          ),
          IconButton(
            onPressed: () => Navigator.of(context).pushNamed('/referrals'),
            icon: const Icon(Icons.bookmark_border),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(0, 0, 0, 120),
        children: [
          Container(
            height: 180,
            margin: const EdgeInsets.symmetric(horizontal: 16),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  S.accentContainer.withValues(alpha: 0.85),
                  S.secondary.withValues(alpha: 0.9),
                ],
              ),
            ),
            child: Stack(
              children: [
                Positioned.fill(
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(16),
                      color: Colors.black.withValues(alpha: 0.12),
                    ),
                  ),
                ),
                Center(
                  child: Icon(
                    Icons.apartment_rounded,
                    size: 64,
                    color: Colors.white.withValues(alpha: 0.9),
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  shift.employer,
                  style: S.section(context).copyWith(fontSize: 18),
                ),
                const SizedBox(height: 4),
                Row(
                  children: [
                    const Icon(Icons.star, color: Color(0xFFF5A623), size: 18),
                    const SizedBox(width: 4),
                    Text(
                      '${shift.rating.toStringAsFixed(1)} · ${shift.location}',
                      style: S.caption(context),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Text(
                  '${DateFormat('EEE, MMM d · HH:mm').format(shift.startsAt)} – ${DateFormat('HH:mm').format(shift.endsAt)}',
                  style: S.caption(context),
                ),
                const SizedBox(height: 4),
                Text(
                  '${formatMoney(shift.totalCents)} · ${formatHourly(shift.hourlyCents)}',
                  style: S.mono(context).copyWith(fontWeight: FontWeight.w700, fontSize: 16),
                ),
                if (shift.requiresApproval) ...[
                  const SizedBox(height: 10),
                  VpBadge(
                    label: loc.uiNeedsApproval2,
                    tone: VpBadgeTone.info,
                    icon: Icons.lock_outline,
                  ),
                ],
                const SizedBox(height: 16),
                _Box(
                  title: loc.uiAttireRequirements,
                  child: Column(
                    children: [
                      for (final a in shift.attire)
                        _CheckRow(label: a, ok: true),
                    ],
                  ),
                ),
                const SizedBox(height: 10),
                _Box(
                  title: loc.uiGroomingRestrictions,
                  titleColor: S.danger,
                  child: Column(
                    children: [
                      for (final g in shift.groomingRules)
                        _CheckRow(label: g, ok: false),
                    ],
                  ),
                ),
                const SizedBox(height: 10),
                _Box(
                  title: loc.uiJobDuties,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      for (final d in shift.duties)
                        Padding(
                          padding: const EdgeInsets.only(bottom: 4),
                          child: Text('· $d', style: S.body(context)),
                        ),
                    ],
                  ),
                ),
                const SizedBox(height: 10),
                _Box(
                  title: loc.uiPrerequisites,
                  child: Column(
                    children: [
                      for (final p in shift.prerequisites)
                        _PrerequisiteRow(
                          label: p,
                          missing: shift.missingSteps.any(
                            (m) => m.toLowerCase().contains(
                                  p.toLowerCase().split(' ').first,
                                ),
                          ),
                        ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                _Box(
                  title: loc.uiPolicyAndTerms,
                  child: Text(shift.cancelPolicy, style: S.caption(context)),
                ),
              ],
            ),
          ),
        ],
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
          child: booked
              ? OutlinedButton(
                  onPressed: booking == null
                      ? null
                      : () => _cancel(context, store, booking!, shift),
                  style: vpOutlineButtonStyle(context).copyWith(
                    foregroundColor: WidgetStatePropertyAll(S.danger),
                  ),
                  child: Text(loc.uiCancelBooking),
                )
              : FilledButton(
                  onPressed: () => _book(context, store, shift),
                  style: vpPrimaryButtonStyle(),
                  child: Text(
                    shift.requiresApproval && shift.missingSteps.isNotEmpty
                        ? AppLocalizations.of(context)!.uiContinue
                        : AppLocalizations.of(context)!.uiBookShift,
                  ),
                ),
        ),
      ),
    );
  }

  Future<void> _book(
    BuildContext context,
    WorkerStore store,
    WorkerShift shift,
  ) async {
    final loc = AppLocalizations.of(context)!;
    if (shift.requiresApproval && shift.missingSteps.isNotEmpty) {
      final cont = await showModalBottomSheet<bool>(
        context: context,
        builder: (ctx) {
    final loc = AppLocalizations.of(ctx)!;
          return SafeArea(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 20, 16, 24),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(Icons.lock_outline, size: 32),
                  const SizedBox(height: 8),
                  Text(loc.uiNeedsApproval, style: S.section(ctx)),
                  const SizedBox(height: 8),
                  Text(
                    shift.missingSteps.first,
                    textAlign: TextAlign.center,
                    style: S.caption(ctx),
                  ),
                  const SizedBox(height: 16),
                  FilledButton(
                    onPressed: () => Navigator.pop(ctx, true),
                    style: vpPrimaryButtonStyle(),
                    child: Text(loc.uiContinue),
                  ),
                ],
              ),
            ),
          );
        },
      );
      if (cont == true && context.mounted) {
        await Navigator.of(context).push(
          MaterialPageRoute<void>(
            builder: (_) => const RequiredTasksPage(),
          ),
        );
      }
      return;
    }

    final err = store.bookShift(shift.id);
    if (!context.mounted) return;
    if (err != null) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(err)));
      return;
    }
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(loc.uiShiftBooked)),
    );
    Navigator.of(context).pop();
  }

  Future<void> _cancel(
    BuildContext context,
    WorkerStore store,
    WorkerBooking booking,
    WorkerShift shift,
  ) async {
    final loc = AppLocalizations.of(context)!;
    final within24 =
        shift.startsAt.difference(DateTime.now()).inHours <= 24;
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(loc.uiCancelShift2),
        content: Text(
          within24
              ? AppLocalizations.of(context)!.uiCancelingWithin24HoursMay
              : AppLocalizations.of(context)!.uiAreYouSureYouWant,
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: Text(loc.uiKeep),
          ),
          TextButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: Text(loc.uiCancelShift),
          ),
        ],
      ),
    );
    if (ok != true || !context.mounted) return;
    final penalty = store.cancelBooking(booking.id);
    if (!context.mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          penalty
              ? 'Canceled — priority penalty applied'
              : AppLocalizations.of(context)!.uiBookingCanceled,
        ),
      ),
    );
    Navigator.of(context).pop();
  }
}

class _Box extends StatelessWidget {
  const _Box({required this.title, required this.child, this.titleColor});

  final String title;
  final Widget child;
  final Color? titleColor;

  @override
  Widget build(BuildContext context) {
    return VpCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: S.body(context).copyWith(
              fontWeight: FontWeight.w700,
              color: titleColor,
            ),
          ),
          const SizedBox(height: 8),
          child,
        ],
      ),
    );
  }
}

class _CheckRow extends StatelessWidget {
  const _CheckRow({required this.label, required this.ok});

  final String label;
  final bool ok;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 4),
      child: Row(
        children: [
          Icon(
            ok ? Icons.check_circle : Icons.cancel,
            size: 18,
            color: ok ? S.green : S.danger,
          ),
          const SizedBox(width: 8),
          Expanded(child: Text(label, style: S.body(context))),
        ],
      ),
    );
  }
}

class _PrerequisiteRow extends StatelessWidget {
  const _PrerequisiteRow({required this.label, required this.missing});

  final String label;
  final bool missing;

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Row(
        children: [
          Icon(
            missing ? Icons.radio_button_unchecked : Icons.check_circle,
            size: 18,
            color: missing ? S.warning : S.green,
          ),
          const SizedBox(width: 8),
          Expanded(child: Text(label, style: S.body(context))),
          if (missing)
            VpBadge(label: loc.uiMissing, tone: VpBadgeTone.pending),
        ],
      ),
    );
  }
}
