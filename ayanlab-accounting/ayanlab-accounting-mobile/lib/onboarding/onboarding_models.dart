/// Signed-in user as the platform reports it (GET /core/api/me).
class MeInfo {
  const MeInfo({
    required this.email,
    required this.firstName,
    required this.lastName,
    required this.emailVerified,
    required this.mobileVerified,
    this.agreementsAccepted = false,
    this.operator = false,
  });

  /// Application administrators and system users run the platform: no organisation, no sign-up wizard.
  static const operatorRoles = {'APPLICATION_ADMINISTRATOR', 'SYSTEM_USER', 'SUPER_ADMIN'};

  static bool _isOperator(Map<String, dynamic> j) {
    final auth = j['authorization'];
    if (auth is! Map) return false;
    final perms = (auth['permissionCodes'] as List?) ?? const [];
    final roles = (auth['roleCodes'] as List?) ?? const [];
    return perms.contains('core:organizations:manage') || roles.any(operatorRoles.contains);
  }

  factory MeInfo.fromJson(Map<String, dynamic> j) => MeInfo(
    email: (j['email'] as String?) ?? '',
    firstName: j['firstName'] as String?,
    lastName: j['lastName'] as String?,
    emailVerified: j['emailVerified'] == true,
    mobileVerified: j['mobileVerified'] == true,
    agreementsAccepted: j['agreementsAccepted'] == true,
    operator: _isOperator(j),
  );

  final String email;
  final String? firstName;
  final String? lastName;
  final bool emailVerified;
  final bool mobileVerified;

  /// False until the user accepts the sign-up agreements; the sign-up wizard is shown until then.
  final bool agreementsAccepted;

  /// A platform operator (application administrator or system user).
  final bool operator;
}

/// One organisation the user belongs to, with what is still missing before it is approved.
class OrgStatus {
  const OrgStatus({
    required this.orgId,
    required this.orgName,
    required this.verificationStatus,
    required this.accessAllowed,
    required this.missingDocuments,
    required this.profileComplete,
    this.role,
    this.membershipStatus,
    this.agreementsAccepted = false,
  });

  factory OrgStatus.fromJson(Map<String, dynamic> j) => OrgStatus(
    orgId: j['orgId'] as String,
    orgName: j['orgName'] as String?,
    role: j['role'] as String?,
    verificationStatus: j['verificationStatus'] as String?,
    accessAllowed: j['accessAllowed'] == true,
    missingDocuments: [
      for (final e in (j['missingDocuments'] as List? ?? const [])) e as String,
    ],
    profileComplete: j['profileComplete'] == true,
    membershipStatus: j['membershipStatus'] as String?,
    agreementsAccepted: j['agreementsAccepted'] == true,
  );

  final String orgId;
  final String? orgName;
  final String? verificationStatus;
  final bool accessAllowed;
  final List<String> missingDocuments;
  final bool profileComplete;

  /// MEMBER, or ORGANIZATION_ADMIN for the organisation the user created.
  final String? role;

  /// REQUESTED while waiting for an admin, ACTIVE once approved.
  final String? membershipStatus;

  /// True once the user accepted the sign-up agreements through this link.
  final bool agreementsAccepted;

  bool get isAdmin => role == 'ORGANIZATION_ADMIN';
}

/// An approved organisation found by search, for the join step of the sign-up wizard.
class FoundOrg {
  const FoundOrg({required this.id, required this.name, required this.code});

  factory FoundOrg.fromJson(Map<String, dynamic> j) => FoundOrg(
    id: j['id'] as String,
    name: (j['name'] as String?) ?? '',
    code: (j['code'] as String?) ?? '',
  );

  final String id;
  final String name;
  final String code;
}

/// A document the organisation must upload (GET /onboarding/organizations/document-requirements).
class DocRequirement {
  const DocRequirement({
    required this.key,
    required this.label,
    required this.required,
  });

  factory DocRequirement.fromJson(Map<String, dynamic> j) => DocRequirement(
    key: j['key'] as String,
    label: j['label'] as String,
    required: j['required'] == true,
  );

  final String key;
  final String label;
  final bool required;
}

/// Entity types offered by the company profile, in the order the form shows them.
const List<String> entityTypeKeys = [
  'LLC',
  'C_CORPORATION',
  'S_CORPORATION',
  'PARTNERSHIP',
  'SOLE_PROPRIETORSHIP',
  'NONPROFIT',
];

/// The 50 states and the District of Columbia, by code.
const List<String> usStateCodes = [
  'AL',
  'AK',
  'AZ',
  'AR',
  'CA',
  'CO',
  'CT',
  'DE',
  'DC',
  'FL',
  'GA',
  'HI',
  'ID',
  'IL',
  'IN',
  'IA',
  'KS',
  'KY',
  'LA',
  'ME',
  'MD',
  'MA',
  'MI',
  'MN',
  'MS',
  'MO',
  'MT',
  'NE',
  'NV',
  'NH',
  'NJ',
  'NM',
  'NY',
  'NC',
  'ND',
  'OH',
  'OK',
  'OR',
  'PA',
  'RI',
  'SC',
  'SD',
  'TN',
  'TX',
  'UT',
  'VT',
  'VA',
  'WA',
  'WV',
  'WI',
  'WY',
];
