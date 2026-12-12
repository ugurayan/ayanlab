import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/l10n/app_localizations.dart';
import '../../core/nav/menu_catalog.dart';
import '../../core/security/profile_store.dart';
import '../../core/state/app_state.dart';
import '../../core/security/hrm_profile.dart';
import '../../core/widgets/design_system.dart';
import '../../core/widgets/language_sheet.dart';
import '../notifications/notifications_page.dart';
import '../staffing/hours_page.dart';
import '../staffing/staffing_store.dart';
import '../staffing/staffing_theme.dart';
import '../worker/attire_page.dart';
import '../worker/onboarding_checklist_page.dart';
import '../worker/quiz_page.dart';
import '../worker/worker_store.dart';
import 'my_photos_page.dart';
import 'photo_store.dart';

/// Account tab — Stitch profile + attire verification layout.
class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;
    final session = context.watch<SessionNotifier>();
    final profile = context.watch<ProfileStore>().activeProfile;
    final photoCount = context.watch<PhotoStore>().count;
    final initial =
        session.name.isNotEmpty ? session.name[0].toUpperCase() : 'A';
    final orgLabel = profile?.organizationName ?? kCompanyName;
    final canApproveHours = profile?.canApproveApplications ?? false;
    final isWorker = profile?.kind == HrmProfileKind.worker;
    final worker = isWorker ? context.watch<WorkerStore>() : null;

    return ColoredBox(
      color: S.surface(context),
      child: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
        children: [
          VpCard(
            child: Row(
              children: [
                CircleAvatar(
                  radius: 30,
                  backgroundColor: S.accentSoft,
                  child: Text(
                    initial,
                    style: const TextStyle(
                      color: S.accent,
                      fontWeight: FontWeight.w700,
                      fontSize: 22,
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Flexible(
                            child: Text(
                              session.name,
                              style: S.section(context),
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                          const SizedBox(width: 8),
                          VpBadge(
                            label: loc.statusVerified,
                            tone: VpBadgeTone.success,
                            icon: Icons.verified,
                          ),
                        ],
                      ),
                      Text(session.email, style: S.caption(context)),
                      Text(
                        [
                          if (profile != null)
                            profileKindLabel(loc, profile.kind),
                          orgLabel,
                        ].join(' · '),
                        style: S.caption(context),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          if (worker != null) ...[
            const SizedBox(height: 12),
            VpCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          loc.uiProfileStrength,
                          style: S.body(context)
                              .copyWith(fontWeight: FontWeight.w700),
                        ),
                      ),
                      Text(
                        worker.profileStrengthLabel,
                        style: S.caption(context)
                            .copyWith(color: S.green, fontWeight: FontWeight.w700),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(999),
                    child: LinearProgressIndicator(
                      value: worker.profileStrengthPercent / 100,
                      minHeight: 10,
                      backgroundColor: S.chip(context),
                      color: S.green,
                    ),
                  ),
                  const SizedBox(height: 12),
                  for (final step in worker.profileSteps)
                    ListTile(
                      contentPadding: EdgeInsets.zero,
                      dense: true,
                      leading: Icon(
                        step.done
                            ? Icons.check_circle
                            : Icons.radio_button_unchecked,
                        color: step.done ? S.green : S.muted(context),
                        size: 22,
                      ),
                      title: Text(step.title, style: S.body(context)),
                      onTap: step.done
                          ? null
                          : () {
                              if (step.id == 'ps-quiz') {
                                Navigator.of(context).push(
                                  MaterialPageRoute<void>(
                                    builder: (_) => const QuizPage(),
                                  ),
                                );
                              } else {
                                worker.completeProfileStep(step.id);
                              }
                            },
                    ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            VpCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    loc.uiAttireVerification,
                    style:
                        S.body(context).copyWith(fontWeight: FontWeight.w700),
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      for (final a in worker.attireTypes.take(2)) ...[
                        Expanded(
                          child: _AttireThumb(
                            name: a.name,
                            status: a.status.name,
                          ),
                        ),
                        if (a != worker.attireTypes.take(2).last)
                          const SizedBox(width: 10),
                      ],
                    ],
                  ),
                  const SizedBox(height: 12),
                  FilledButton(
                    onPressed: () => Navigator.of(context).push(
                      MaterialPageRoute<void>(
                        builder: (_) => const AttirePage(),
                      ),
                    ),
                    style: vpPrimaryButtonStyle(),
                    child: Text(loc.uiSubmitForReview),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            VpPromoBanner(
              title: loc.uiOnboardingChecklist,
              subtitle: loc.uiFinishCertificatesToUnlockMore,
              cta: loc.uiStart,
              onPressed: () => Navigator.of(context).push(
                MaterialPageRoute<void>(
                  builder: (_) => const OnboardingChecklistPage(),
                ),
              ),
            ),
            const SizedBox(height: 8),
            _row(
              context,
              loc.profileAddEducation,
              null,
              onTap: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(loc.uiEducationCertificatesFormMockSaved),
                  ),
                );
                worker.completeProfileStep('ps-exp');
              },
            ),
          ],
          const SizedBox(height: 8),
          VpCard(
            padding: EdgeInsets.zero,
            child: Column(
              children: [
                _row(context, loc.profileEdit, '/profile/edit'),
                Divider(height: 1, color: S.line(context)),
                _row(
                  context,
                  loc.myPhotos,
                  null,
                  subtitle: photoCount == 0 ? null : '$photoCount',
                  onTap: () {
                    Navigator.of(context).push(
                      MaterialPageRoute<void>(
                        builder: (_) => const MyPhotosPage(),
                      ),
                    );
                  },
                ),
                if (canApproveHours) ...[
                  Divider(height: 1, color: S.line(context)),
                  _row(context, loc.uiHoursApproval, null, onTap: () {
                    Navigator.of(context).push(
                      MaterialPageRoute<void>(
                        builder: (_) => const HoursPage(),
                      ),
                    );
                  }),
                ],
                Divider(height: 1, color: S.line(context)),
                _row(context, loc.tabNotifications, null, onTap: () {
                  Navigator.of(context).push(
                    MaterialPageRoute<void>(
                      builder: (_) => Scaffold(
                        appBar: AppBar(title: Text(loc.tabNotifications)),
                        body: const NotificationsPage(),
                      ),
                    ),
                  );
                }),
                Divider(height: 1, color: S.line(context)),
                _row(context, loc.changePassword, '/account/password'),
                Divider(height: 1, color: S.line(context)),
                _row(context, loc.settingsTitle, '/settings'),
                Divider(height: 1, color: S.line(context)),
                _row(
                  context,
                  loc.language,
                  null,
                  onTap: () => showLanguageSheet(context),
                ),
                Divider(height: 1, color: S.line(context)),
                _row(context, loc.securityTitle, '/security'),
                Divider(height: 1, color: S.line(context)),
                _row(context, loc.helpTitle, '/help'),
                Divider(height: 1, color: S.line(context)),
                _row(context, loc.aboutTitle, '/about'),
                Divider(height: 1, color: S.line(context)),
                _row(context, loc.termsTitle, '/terms'),
              ],
            ),
          ),
          const SizedBox(height: 16),
          FilledButton(
            onPressed: () =>
                Navigator.of(context).pushNamed('/account/delete'),
            style: vpDangerButtonStyle(),
            child: Text(loc.uiDeleteAccount2),
          ),
          const SizedBox(height: 10),
          OutlinedButton(
            onPressed: () {
              context.read<SessionNotifier>().logout();
              context.read<ProfileStore>().clear();
              Navigator.of(context)
                  .pushNamedAndRemoveUntil('/login', (_) => false);
            },
            style: vpOutlineButtonStyle(context),
            child: Text(loc.logout),
          ),
        ],
      ),
    );
  }

  Widget _row(
    BuildContext context,
    String title,
    String? route, {
    VoidCallback? onTap,
    String? subtitle,
  }) {
    return ListTile(
      title: Text(title, style: S.body(context)),
      subtitle: subtitle == null
          ? null
          : Text(subtitle, style: S.caption(context)),
      trailing: Icon(Icons.chevron_right, color: S.muted(context)),
      onTap: onTap ?? () => Navigator.of(context).pushNamed(route!),
    );
  }
}

class _AttireThumb extends StatelessWidget {
  const _AttireThumb({required this.name, required this.status});

  final String name;
  final String status;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: S.field(context),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: S.line(context)),
      ),
      child: Column(
        children: [
          Container(
            height: 72,
            width: double.infinity,
            decoration: BoxDecoration(
              color: S.accentSoft,
              borderRadius: BorderRadius.circular(10),
            ),
            child: const Icon(Icons.person_outline, color: S.accent, size: 36),
          ),
          const SizedBox(height: 8),
          Text(
            name,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: S.caption(context).copyWith(
              color: S.ink(context),
              fontWeight: FontWeight.w600,
            ),
          ),
          Text(status, style: S.caption(context).copyWith(fontSize: 11)),
        ],
      ),
    );
  }
}
