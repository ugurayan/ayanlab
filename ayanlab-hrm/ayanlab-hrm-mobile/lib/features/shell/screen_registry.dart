import 'package:flutter/material.dart';

import '../../core/l10n/app_localizations.dart';
import '../../core/security/hrm_profile.dart';
import '../admin/admin_list_page.dart';
import '../admin/admin_screen_specs.dart';
import '../admin/reviews_page.dart';
import '../dashboard/organization_dashboard_page.dart';
import '../dashboard/system_dashboard_page.dart';
import '../dashboard/user_dashboard_page.dart';
import '../dashboard/worker_dashboard_page.dart';
import '../notifications/notifications_page.dart';
import '../profile/help_page.dart';
import '../profile/profile_page.dart';
import '../profile/settings_page.dart';
import '../staffing/applications_page.dart';
import '../staffing/hours_page.dart';
import '../staffing/jobs_page.dart';
import '../staffing/schedule_page.dart';
import '../worker/attire_page.dart';
import '../worker/find_shifts_page.dart';
import '../worker/messages_page.dart';
import '../worker/my_work_page.dart';
import '../worker/worker_jobs_page.dart';
import '../worker/worker_notifications_page.dart';

/// Maps a menu id (see `MenuCatalog`) to its screen for the given profile kind.
///
/// Returns `null` when the destination has no implementation yet; the shell
/// then shows `MenuPlaceholderPage`. A test asserts that every catalog entry
/// resolves, so new menu ids must be wired here.
Widget? screenForMenuId(
  AppLocalizations loc,
  String id, {
  required HrmProfileKind kind,
  required ValueChanged<String> onNavigate,
}) {
  switch (id) {
    case 'dashboard':
      return switch (kind) {
        HrmProfileKind.worker =>
          WorkerDashboardPage(onNavigate: onNavigate),
        HrmProfileKind.organization =>
          OrganizationDashboardPage(onNavigate: onNavigate),
        HrmProfileKind.system => SystemDashboardPage(onNavigate: onNavigate),
        HrmProfileKind.user => UserDashboardPage(onNavigate: onNavigate),
      };
    case 'shifts':
      return const FindShiftsPage();
    case 'my-work':
      return const MyWorkPage();
    case 'messages':
      return const MessagesPage();
    case 'hours':
      return const HoursPage(embedded: true);
    case 'reviews':
      return const ReviewsPage();
    case 'support':
      return const HelpPage();
    case 'settings':
      return const SettingsPage();
    case 'profile':
      return const ProfilePage();
    case 'schedule':
      return const SchedulePage();
    case 'applications':
      return const ApplicationsPage();
    case 'jobs':
      if (kind == HrmProfileKind.worker) return const WorkerJobsPage();
      return JobsPage(mode: _jobsMode(kind));
    case 'notifications':
      if (kind == HrmProfileKind.worker) {
        return const WorkerNotificationsPage();
      }
      return const NotificationsPage();
    case 'documents':
      // Worker documents are the attire / verification photos.
      if (kind == HrmProfileKind.worker) return const AttirePage();
      break;
  }

  final spec = adminScreenSpec(id, loc, kind);
  return spec == null ? null : AdminListPage(spec: spec);
}

JobsPageMode _jobsMode(HrmProfileKind kind) {
  switch (kind) {
    case HrmProfileKind.worker:
      return JobsPageMode.workerBrowse;
    case HrmProfileKind.organization:
      return JobsPageMode.employerManage;
    case HrmProfileKind.system:
      return JobsPageMode.systemOversee;
    case HrmProfileKind.user:
      return JobsPageMode.workerBrowse;
  }
}
