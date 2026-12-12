import '../../core/l10n/app_localizations.dart';
import '../../core/security/hrm_profile.dart';
import '../../core/widgets/design_system.dart';
import '../staffing/staffing_theme.dart';
import 'admin_list_page.dart';

/// Status vocabulary shared by the back-office lists.
enum AdminStatus {
  active,
  paused,
  pending,
  inReview,
  approved,
  verified,
  expired,
  rejected,
  open,
  unread,
  paid,
  due,
}

String adminStatusLabel(AppLocalizations loc, AdminStatus s) {
  switch (s) {
    case AdminStatus.active:
      return loc.statusActive;
    case AdminStatus.paused:
      return loc.statusPaused;
    case AdminStatus.pending:
      return loc.statusPending;
    case AdminStatus.inReview:
      return loc.statusInReview;
    case AdminStatus.approved:
      return loc.statusApproved;
    case AdminStatus.verified:
      return loc.statusVerified;
    case AdminStatus.expired:
      return loc.statusExpired;
    case AdminStatus.rejected:
      return loc.statusRejected;
    case AdminStatus.open:
      return loc.statusOpen;
    case AdminStatus.unread:
      return loc.statusUnread;
    case AdminStatus.paid:
      return loc.statusPaid;
    case AdminStatus.due:
      return loc.statusDue;
  }
}

VpBadgeTone adminStatusTone(AdminStatus s) {
  switch (s) {
    case AdminStatus.active:
    case AdminStatus.approved:
    case AdminStatus.verified:
    case AdminStatus.paid:
      return VpBadgeTone.success;
    case AdminStatus.pending:
    case AdminStatus.inReview:
    case AdminStatus.due:
    case AdminStatus.paused:
      return VpBadgeTone.pending;
    case AdminStatus.expired:
    case AdminStatus.rejected:
      return VpBadgeTone.alert;
    case AdminStatus.open:
    case AdminStatus.unread:
      return VpBadgeTone.info;
  }
}

/// Builds the localized content for a back-office menu destination.
/// Returns null when [id] is not an admin list screen.
AdminListSpec? adminScreenSpec(
  String id,
  AppLocalizations loc,
  HrmProfileKind kind,
) {
  switch (id) {
    case 'tasks':
      return _tasks(loc);
    case 'workers':
      return kind == HrmProfileKind.system
          ? _platformWorkers(loc)
          : _organizationWorkers(loc);
    case 'locations':
      return _locations(loc);
    case 'organizations':
      return kind == HrmProfileKind.system
          ? _platformOrganizations(loc)
          : _ownOrganizations(loc);
    case 'inbox':
      return kind == HrmProfileKind.system
          ? _reviewInbox(loc)
          : _employerInbox(loc);
    case 'finance':
      return _finance(loc);
    case 'documents':
      return _documents(loc);
    case 'catalog-roles':
      return _catalogRoles(loc);
    case 'catalog-skills':
      return _catalogSkills(loc);
    case 'catalog-brands':
      return _catalogBrands(loc);
    case 'audits':
      return _audits(loc);
  }
  return null;
}

// ---------------------------------------------------------------------------
// Helpers
// ---------------------------------------------------------------------------

AdminRowView _row(
  AppLocalizations loc, {
  required String title,
  required String subtitle,
  AdminStatus? status,
  List<(String, String)> details = const [],
}) {
  return AdminRowView(
    title: title,
    subtitle: subtitle,
    badge: status == null ? null : adminStatusLabel(loc, status),
    tone: status == null ? VpBadgeTone.neutral : adminStatusTone(status),
    details: details,
  );
}

int _countStatus(List<AdminRowView> rows, AdminStatus s, AppLocalizations loc) {
  final label = adminStatusLabel(loc, s);
  return rows.where((r) => r.badge == label).length;
}

List<(String, String)> _basicStats(
  AppLocalizations loc,
  List<AdminRowView> rows,
  List<AdminStatus> highlight,
) {
  return [
    (loc.admStatTotal, '${rows.length}'),
    for (final s in highlight)
      (adminStatusLabel(loc, s), '${_countStatus(rows, s, loc)}'),
  ];
}

// ---------------------------------------------------------------------------
// Organization screens
// ---------------------------------------------------------------------------

AdminListSpec _tasks(AppLocalizations loc) {
  final rows = [
    _row(
      loc,
      title: 'Maria Lopez',
      subtitle: 'TIPS alcohol certificate',
      status: AdminStatus.pending,
      details: [
        (loc.admFieldRole, 'Cook'),
        (loc.admFieldExpires, '2027-03-01'),
      ],
    ),
    _row(
      loc,
      title: 'Jordan Kim',
      subtitle: 'Attire photo (black shirt)',
      status: AdminStatus.inReview,
      details: [
        (loc.admFieldRole, 'Server'),
        (loc.admFieldUpdated, '2026-12-08'),
      ],
    ),
    _row(
      loc,
      title: 'Sam Okafor',
      subtitle: 'Handbook acknowledgement',
      status: AdminStatus.approved,
      details: [(loc.admFieldRole, 'Barista')],
    ),
    _row(
      loc,
      title: 'Priya Nair',
      subtitle: 'Phone skill assessment',
      status: AdminStatus.open,
      details: [
        (loc.admFieldRole, 'Bartender'),
        (loc.admFieldUpdated, '2026-12-09'),
      ],
    ),
  ];
  return AdminListSpec(
    description: loc.admDescTasks,
    stats: _basicStats(loc, rows, [AdminStatus.pending, AdminStatus.approved]),
    rows: rows,
  );
}

AdminListSpec _organizationWorkers(AppLocalizations loc) {
  final rows = [
    _row(
      loc,
      title: 'Maria Lopez',
      subtitle: 'Cook · 4.9 ★ · 42 shifts',
      status: AdminStatus.active,
      details: [
        (loc.admFieldRating, '4.9'),
        (loc.admFieldShiftsMonth, '6'),
      ],
    ),
    _row(
      loc,
      title: 'Jordan Kim',
      subtitle: 'Server · 4.7 ★ · 18 shifts',
      status: AdminStatus.active,
      details: [
        (loc.admFieldRating, '4.7'),
        (loc.admFieldShiftsMonth, '4'),
      ],
    ),
    _row(
      loc,
      title: 'Sam Okafor',
      subtitle: 'Barista · 4.5 ★ · 9 shifts',
      status: AdminStatus.paused,
      details: [
        (loc.admFieldRating, '4.5'),
        (loc.admFieldShiftsMonth, '0'),
      ],
    ),
    _row(
      loc,
      title: 'Lena Meier',
      subtitle: 'Bartender · 5.0 ★ · 27 shifts',
      status: AdminStatus.active,
      details: [
        (loc.admFieldRating, '5.0'),
        (loc.admFieldShiftsMonth, '8'),
      ],
    ),
  ];
  return AdminListSpec(
    description: loc.admDescWorkers,
    stats: _basicStats(loc, rows, [AdminStatus.active, AdminStatus.paused]),
    rows: rows,
  );
}

AdminListSpec _locations(AppLocalizations loc) {
  final rows = [
    _row(
      loc,
      title: 'Downtown kitchen',
      subtitle: '12 Market St · Free parking',
      status: AdminStatus.active,
      details: [
        (loc.admFieldAddress, '12 Market St'),
        (loc.admFieldShiftsMonth, '14'),
      ],
    ),
    _row(
      loc,
      title: 'Harbor bar',
      subtitle: '3 Pier Rd · Street parking',
      status: AdminStatus.active,
      details: [
        (loc.admFieldAddress, '3 Pier Rd'),
        (loc.admFieldShiftsMonth, '7'),
      ],
    ),
    _row(
      loc,
      title: 'Annex catering hall',
      subtitle: '48 Park Ave · Loading dock',
      status: AdminStatus.paused,
      details: [
        (loc.admFieldAddress, '48 Park Ave'),
        (loc.admFieldShiftsMonth, '0'),
      ],
    ),
  ];
  return AdminListSpec(
    description: loc.admDescLocations,
    stats: _basicStats(loc, rows, [AdminStatus.active]),
    rows: rows,
  );
}

AdminListSpec _ownOrganizations(AppLocalizations loc) {
  final rows = [
    _row(
      loc,
      title: 'Ayan Kitchen',
      subtitle: 'Headquarters · Restaurant',
      status: AdminStatus.verified,
      details: [
        (loc.admFieldOwner, 'Organization admin'),
        (loc.admFieldType, 'Restaurant'),
      ],
    ),
    _row(
      loc,
      title: 'Ayan Kitchen Annex',
      subtitle: 'Catering · Event venue',
      status: AdminStatus.pending,
      details: [
        (loc.admFieldOwner, 'Organization admin'),
        (loc.admFieldType, 'Catering'),
      ],
    ),
  ];
  return AdminListSpec(
    description: loc.admDescOrganizations,
    stats: _basicStats(loc, rows, [AdminStatus.verified]),
    rows: rows,
  );
}

AdminListSpec _employerInbox(AppLocalizations loc) {
  final rows = [
    _row(
      loc,
      title: 'Lena Meier applied',
      subtitle: 'Evening bar · Bartender',
      status: AdminStatus.unread,
    ),
    _row(
      loc,
      title: 'Alcohol permit reminder',
      subtitle: 'Expires in 30 days · upload a renewal',
      status: AdminStatus.pending,
    ),
    _row(
      loc,
      title: 'Settlement ready',
      subtitle: 'November 2026 hours report',
      status: AdminStatus.approved,
    ),
  ];
  return AdminListSpec(
    description: loc.admDescInbox,
    stats: _basicStats(loc, rows, [AdminStatus.unread]),
    rows: rows,
  );
}

AdminListSpec _finance(AppLocalizations loc) {
  final rows = [
    _row(
      loc,
      title: 'November 2026',
      subtitle: 'Settlement report · 312.0 h',
      status: AdminStatus.paid,
      details: [
        (loc.admFieldAmount, money(4820)),
        (loc.admFieldUpdated, '2026-12-01'),
      ],
    ),
    _row(
      loc,
      title: 'December 2026 (to date)',
      subtitle: 'Running total · 118.5 h',
      status: AdminStatus.due,
      details: [
        (loc.admFieldAmount, money(1275.5)),
        (loc.admFieldUpdated, '2026-12-10'),
      ],
    ),
    _row(
      loc,
      title: 'October 2026',
      subtitle: 'Settlement report · 290.0 h',
      status: AdminStatus.paid,
      details: [
        (loc.admFieldAmount, money(4315.25)),
        (loc.admFieldUpdated, '2026-11-01'),
      ],
    ),
  ];
  return AdminListSpec(
    description: loc.admDescFinance,
    stats: [
      (loc.admStatPaid, money(4820 + 4315.25)),
      (loc.admStatDue, money(1275.5)),
      (loc.admStatHoursBilled, '720.5'),
    ],
    rows: rows,
    exportLabel: loc.admExportCsv,
  );
}

AdminListSpec _documents(AppLocalizations loc) {
  final rows = [
    _row(
      loc,
      title: 'Tax registration',
      subtitle: 'Business tax certificate',
      status: AdminStatus.approved,
      details: [(loc.admFieldExpires, '2027-06-30')],
    ),
    _row(
      loc,
      title: 'Health permit',
      subtitle: 'Food service license',
      status: AdminStatus.pending,
      details: [(loc.admFieldUpdated, '2026-12-09')],
    ),
    _row(
      loc,
      title: 'Alcohol license',
      subtitle: 'TIPS-based serving permit',
      status: AdminStatus.expired,
      details: [(loc.admFieldExpires, '2026-11-30')],
    ),
  ];
  return AdminListSpec(
    description: loc.admDescDocuments,
    stats: _basicStats(
      loc,
      rows,
      [AdminStatus.pending, AdminStatus.expired],
    ),
    rows: rows,
  );
}

// ---------------------------------------------------------------------------
// System admin screens
// ---------------------------------------------------------------------------

AdminListSpec _platformWorkers(AppLocalizations loc) {
  final rows = [
    _row(
      loc,
      title: 'Maria Lopez',
      subtitle: 'Cook · Ayan Kitchen',
      status: AdminStatus.active,
      details: [(loc.admFieldRating, '4.9')],
    ),
    _row(
      loc,
      title: 'Jordan Kim',
      subtitle: 'Server · Harbor bar',
      status: AdminStatus.pending,
      details: [(loc.admFieldRating, '4.7')],
    ),
    _row(
      loc,
      title: 'Priya Nair',
      subtitle: 'Bartender · Annex catering',
      status: AdminStatus.paused,
      details: [(loc.admFieldRating, '4.4')],
    ),
  ];
  return AdminListSpec(
    description: loc.admDescSysWorkers,
    stats: _basicStats(loc, rows, [AdminStatus.active, AdminStatus.pending]),
    rows: rows,
  );
}

AdminListSpec _platformOrganizations(AppLocalizations loc) {
  final rows = [
    _row(
      loc,
      title: 'Ayan Kitchen',
      subtitle: 'Restaurant · 3 locations',
      status: AdminStatus.verified,
      details: [(loc.admFieldType, 'Restaurant')],
    ),
    _row(
      loc,
      title: 'Harbor Cafe',
      subtitle: 'Cafe · 1 location',
      status: AdminStatus.pending,
      details: [(loc.admFieldType, 'Cafe')],
    ),
    _row(
      loc,
      title: 'Northside Events',
      subtitle: 'Event staffing · 2 locations',
      status: AdminStatus.expired,
      details: [(loc.admFieldType, 'Events')],
    ),
  ];
  return AdminListSpec(
    description: loc.admDescSysOrgs,
    stats: _basicStats(loc, rows, [AdminStatus.verified, AdminStatus.pending]),
    rows: rows,
  );
}

AdminListSpec _reviewInbox(AppLocalizations loc) {
  final rows = [
    _row(
      loc,
      title: 'Skill video · Jordan Kim',
      subtitle: 'Barista · submitted 2 h ago',
      status: AdminStatus.pending,
    ),
    _row(
      loc,
      title: 'Attire photo · Sam Okafor',
      subtitle: 'Escalated by reviewer 1',
      status: AdminStatus.inReview,
    ),
    _row(
      loc,
      title: 'Organization verification · Harbor Cafe',
      subtitle: 'Tax certificate needs a second look',
      status: AdminStatus.pending,
    ),
  ];
  return AdminListSpec(
    description: loc.admDescSysInbox,
    stats: _basicStats(loc, rows, [AdminStatus.pending, AdminStatus.inReview]),
    rows: rows,
  );
}

AdminListSpec _catalogRoles(AppLocalizations loc) {
  final rows = [
    _row(
      loc,
      title: 'Cook',
      subtitle: 'Food preparation · 14 skills',
      status: AdminStatus.active,
      details: [(loc.admFieldCount, '14')],
    ),
    _row(
      loc,
      title: 'Server',
      subtitle: 'Dining and customer service · 9 skills',
      status: AdminStatus.active,
      details: [(loc.admFieldCount, '9')],
    ),
    _row(
      loc,
      title: 'Bartender',
      subtitle: 'Beverage service · 12 skills',
      status: AdminStatus.active,
      details: [(loc.admFieldCount, '12')],
    ),
    _row(
      loc,
      title: 'Event steward',
      subtitle: 'Event management · 6 skills',
      status: AdminStatus.paused,
      details: [(loc.admFieldCount, '6')],
    ),
  ];
  return AdminListSpec(
    description: loc.admDescCatalogRoles,
    stats: _basicStats(loc, rows, [AdminStatus.active]),
    rows: rows,
  );
}

AdminListSpec _catalogSkills(AppLocalizations loc) {
  final rows = [
    _row(
      loc,
      title: 'Beverage service',
      subtitle: 'Category · 22 skills',
      status: AdminStatus.active,
      details: [(loc.admFieldCount, '22')],
    ),
    _row(
      loc,
      title: 'Cleaning and maintenance',
      subtitle: 'Category · 47 skills',
      status: AdminStatus.active,
      details: [(loc.admFieldCount, '47')],
    ),
    _row(
      loc,
      title: 'Warehouse and logistics',
      subtitle: 'Category · 16 skills',
      status: AdminStatus.active,
      details: [(loc.admFieldCount, '16')],
    ),
  ];
  return AdminListSpec(
    description: loc.admDescCatalogSkills,
    stats: _basicStats(loc, rows, [AdminStatus.active]),
    rows: rows,
  );
}

AdminListSpec _catalogBrands(AppLocalizations loc) {
  final rows = [
    _row(
      loc,
      title: 'Ayan Kitchen',
      subtitle: 'Restaurant brand · 3 locations',
      status: AdminStatus.active,
      details: [(loc.admFieldCount, '3')],
    ),
    _row(
      loc,
      title: 'Harbor Cafe',
      subtitle: 'Cafe brand · 1 location',
      status: AdminStatus.pending,
      details: [(loc.admFieldCount, '1')],
    ),
  ];
  return AdminListSpec(
    description: loc.admDescCatalogBrands,
    stats: _basicStats(loc, rows, [AdminStatus.active]),
    rows: rows,
  );
}

AdminListSpec _audits(AppLocalizations loc) {
  final rows = [
    _row(
      loc,
      title: 'Organization verified',
      subtitle: '09:42 · Admin team',
      details: [(loc.admFieldUpdated, '2026-12-10 09:42')],
    ),
    _row(
      loc,
      title: 'Job role added to catalog',
      subtitle: '09:10 · Catalog editor',
      details: [(loc.admFieldUpdated, '2026-12-10 09:10')],
    ),
    _row(
      loc,
      title: 'Attire photo approved',
      subtitle: '08:55 · Reviewer 2',
      details: [(loc.admFieldUpdated, '2026-12-10 08:55')],
    ),
    _row(
      loc,
      title: 'Configuration change approved (4-eyes)',
      subtitle: '08:31 · Admin team',
      details: [(loc.admFieldUpdated, '2026-12-10 08:31')],
    ),
  ];
  return AdminListSpec(
    description: loc.admDescAudits,
    stats: [
      (loc.admStatTotal, '${rows.length}'),
      (loc.dashStatAuditsToday, '${rows.length}'),
    ],
    rows: rows,
  );
}
