import '../l10n/app_localizations.dart';

/// HRM work-profile shells — mirrors UI `HrmShell` / backend navigation shells.
enum HrmProfileKind {
  /// Worker / staff: find shifts, apply, my work, messages.
  worker,

  /// Organization / employer: schedule, jobs, hours, hire.
  organization,

  /// System / platform staff: catalogs, reviews, audits.
  system,

  /// Generic signed-in user with a narrow permission set (no ops shell).
  user,
}

extension HrmProfileKindX on HrmProfileKind {
  String get id {
    switch (this) {
      case HrmProfileKind.worker:
        return 'worker';
      case HrmProfileKind.organization:
        return 'organization';
      case HrmProfileKind.system:
        return 'system';
      case HrmProfileKind.user:
        return 'user';
    }
  }

  String label(AppLocalizations loc) {
    switch (this) {
      case HrmProfileKind.worker:
        return loc.profileWorkerLabel;
      case HrmProfileKind.organization:
        return loc.profileOrgLabel;
      case HrmProfileKind.system:
        return loc.profileSystemLabel;
      case HrmProfileKind.user:
        return loc.profileUserLabel;
    }
  }

  String subtitle(AppLocalizations loc) {
    switch (this) {
      case HrmProfileKind.worker:
        return loc.profileWorkerSubtitle;
      case HrmProfileKind.organization:
        return loc.profileOrgSubtitle;
      case HrmProfileKind.system:
        return loc.profileSystemSubtitle;
      case HrmProfileKind.user:
        return loc.profileUserSubtitle;
    }
  }

  /// UI shell alias (`employer` | `worker` | `admin` | `user`).
  String get webShellId {
    switch (this) {
      case HrmProfileKind.worker:
        return 'worker';
      case HrmProfileKind.organization:
        return 'employer';
      case HrmProfileKind.system:
        return 'admin';
      case HrmProfileKind.user:
        return 'user';
    }
  }

  static HrmProfileKind? tryParse(String? raw) {
    switch (raw) {
      case 'worker':
        return HrmProfileKind.worker;
      case 'organization':
      case 'employer':
        return HrmProfileKind.organization;
      case 'system':
      case 'admin':
        return HrmProfileKind.system;
      case 'user':
        return HrmProfileKind.user;
      default:
        return null;
    }
  }
}

/// One selectable work profile for the signed-in person (multi-profile support).
class WorkProfile {
  const WorkProfile({
    required this.id,
    required this.kind,
    required this.displayName,
    required this.roles,
    required this.permissions,
    this.organizationName,
    this.policyGroups = const [],
  });

  final String id;
  final HrmProfileKind kind;
  final String displayName;
  final List<String> roles;
  final List<String> permissions;
  final String? organizationName;
  final List<String> policyGroups;

  bool get canCreateJobs =>
      kind == HrmProfileKind.organization && hasPermission('hrm:jobs:create');

  bool get canApproveApplications =>
      kind == HrmProfileKind.organization &&
      hasPermission('hrm:applications:update');

  bool get canApproveHours =>
      kind == HrmProfileKind.organization && hasPermission('hrm:hours:update');

  bool hasPermission(String code) => permissionMatches(permissions, code);
}

/// Wildcard-aware permission check (`hrm:*:*`, `hrm:jobs:*`, exact).
bool permissionMatches(List<String> grants, String code) {
  if (grants.contains(code) || grants.contains('hrm:*:*')) return true;
  final parts = code.split(':');
  if (parts.length != 3) return grants.contains(code);
  final app = parts[0];
  final resource = parts[1];
  final action = parts[2];
  for (final grant in grants) {
    final g = grant.split(':');
    if (g.length != 3 || g[0] != app) continue;
    final resourceOk = g[1] == '*' || g[1] == resource;
    final actionOk = g[2] == '*' || g[2] == action;
    if (resourceOk && actionOk) return true;
  }
  return false;
}

/// Demo profiles — one shell per kind (permission gating stays inside each list).
List<WorkProfile> mockProfilesForUser({required String email, required String name}) {
  return [
    WorkProfile(
      id: 'profile-worker',
      kind: HrmProfileKind.worker,
      displayName: '$name · Worker',
      roles: const ['WORKER'],
      policyGroups: const ['worker-default'],
      permissions: const [
        'hrm:dashboard:read',
        'hrm:shifts:read',
        'hrm:shifts:book',
        'hrm:jobs:read',
        'hrm:applications:read',
        'hrm:applications:create',
        'hrm:my-work:read',
        'hrm:messages:read',
        'hrm:messages:create',
        'hrm:notifications:read',
        'hrm:documents:read',
        'hrm:documents:create',
        'hrm:earnings:read',
        'hrm:skills:read',
        'hrm:quizzes:read',
        'hrm:attire:read',
        'hrm:attire:create',
        'hrm:support:read',
        'hrm:settings:read',
        'hrm:profile:read',
        'hrm:referrals:read',
        'hrm:referrals:create',
      ],
    ),
    WorkProfile(
      id: 'profile-org',
      kind: HrmProfileKind.organization,
      displayName: '$name · Organization',
      organizationName: 'Ayan Kitchen',
      roles: const ['ORG_ADMIN', 'EMPLOYER'],
      policyGroups: const ['employer-ops'],
      permissions: const [
        'hrm:dashboard:read',
        'hrm:jobs:read',
        'hrm:jobs:create',
        'hrm:jobs:update',
        'hrm:schedule:read',
        'hrm:shifts:read',
        'hrm:shifts:create',
        'hrm:hours:read',
        'hrm:hours:update',
        'hrm:applications:read',
        'hrm:applications:update',
        'hrm:tasks:read',
        'hrm:workers:read',
        'hrm:locations:read',
        'hrm:organizations:read',
        'hrm:inbox:read',
        'hrm:messages:read',
        'hrm:finance:read',
        'hrm:documents:read',
        'hrm:support:read',
        'hrm:settings:read',
        'hrm:profile:read',
        'hrm:notifications:read',
        'hrm:referrals:read',
      ],
    ),
    WorkProfile(
      id: 'profile-system',
      kind: HrmProfileKind.system,
      displayName: '$name · System',
      organizationName: 'AyanLab Platform',
      roles: const ['PLATFORM_ADMIN', 'SYSTEM_ADMIN'],
      policyGroups: const ['platform-staff'],
      permissions: const [
        'hrm:*:*',
      ],
    ),
    WorkProfile(
      id: 'profile-user',
      kind: HrmProfileKind.user,
      displayName: '$name · User',
      roles: const ['USER'],
      policyGroups: const ['user-basic'],
      permissions: const [
        'hrm:dashboard:read',
        'hrm:notifications:read',
        'hrm:support:read',
        'hrm:settings:read',
        'hrm:profile:read',
      ],
    ),
  ];
}
