/// Demo numbers for the platform-admin dashboard.
/// Replace with the HRM admin summary endpoint once it exists.
class SystemOverviewMock {
  const SystemOverviewMock({
    required this.activeWorkers,
    required this.organizations,
    required this.auditsToday,
    required this.pendingSkillVideo,
    required this.pendingSkillPhone,
    required this.pendingAttire,
    required this.pendingCertificates,
    required this.pendingOrgVerification,
    required this.roles,
    required this.skills,
    required this.brands,
    required this.recentAudits,
  });

  final int activeWorkers;
  final int organizations;
  final int auditsToday;
  final int pendingSkillVideo;
  final int pendingSkillPhone;
  final int pendingAttire;
  final int pendingCertificates;
  final int pendingOrgVerification;
  final int roles;
  final int skills;
  final int brands;
  final List<AuditEventMock> recentAudits;

  int get pendingReviews =>
      pendingSkillVideo +
      pendingSkillPhone +
      pendingAttire +
      pendingCertificates +
      pendingOrgVerification;
}

class AuditEventMock {
  const AuditEventMock({
    required this.time,
    required this.action,
    required this.actor,
  });

  final String time;
  final String action;
  final String actor;
}

const systemOverviewMock = SystemOverviewMock(
  activeWorkers: 1284,
  organizations: 37,
  auditsToday: 56,
  pendingSkillVideo: 12,
  pendingSkillPhone: 5,
  pendingAttire: 9,
  pendingCertificates: 7,
  pendingOrgVerification: 3,
  roles: 42,
  skills: 318,
  brands: 27,
  recentAudits: [
    AuditEventMock(
      time: '09:42',
      action: 'Organization verified',
      actor: 'Admin team',
    ),
    AuditEventMock(
      time: '09:10',
      action: 'Job role added to catalog',
      actor: 'Catalog editor',
    ),
    AuditEventMock(
      time: '08:55',
      action: 'Attire photo approved',
      actor: 'Reviewer 2',
    ),
    AuditEventMock(
      time: '08:31',
      action: 'Configuration change approved (4-eyes)',
      actor: 'Admin team',
    ),
  ],
);
