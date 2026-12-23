/// Signed-in user as the platform reports it (GET /core/api/me).
class MeInfo {
  const MeInfo({
    required this.email,
    required this.firstName,
    required this.lastName,
    required this.emailVerified,
    required this.mobileVerified,
  });

  factory MeInfo.fromJson(Map<String, dynamic> j) => MeInfo(
        email: (j['email'] as String?) ?? '',
        firstName: j['firstName'] as String?,
        lastName: j['lastName'] as String?,
        emailVerified: j['emailVerified'] == true,
        mobileVerified: j['mobileVerified'] == true,
      );

  final String email;
  final String? firstName;
  final String? lastName;
  final bool emailVerified;
  final bool mobileVerified;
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
  });

  factory OrgStatus.fromJson(Map<String, dynamic> j) => OrgStatus(
        orgId: j['orgId'] as String,
        orgName: j['orgName'] as String?,
        verificationStatus: j['verificationStatus'] as String?,
        accessAllowed: j['accessAllowed'] == true,
        missingDocuments: [for (final e in (j['missingDocuments'] as List? ?? const [])) e as String],
        profileComplete: j['profileComplete'] == true,
      );

  final String orgId;
  final String? orgName;
  final String? verificationStatus;
  final bool accessAllowed;
  final List<String> missingDocuments;
  final bool profileComplete;
}

/// A document the organisation must upload (GET /onboarding/organizations/document-requirements).
class DocRequirement {
  const DocRequirement({required this.key, required this.label, required this.required});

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
  'LLC', 'C_CORPORATION', 'S_CORPORATION', 'PARTNERSHIP', 'SOLE_PROPRIETORSHIP', 'NONPROFIT',
];

/// The 50 states and the District of Columbia, by code.
const List<String> usStateCodes = [
  'AL', 'AK', 'AZ', 'AR', 'CA', 'CO', 'CT', 'DE', 'DC', 'FL', 'GA', 'HI', 'ID', 'IL', 'IN', 'IA', 'KS', 'KY', 'LA',
  'ME', 'MD', 'MA', 'MI', 'MN', 'MS', 'MO', 'MT', 'NE', 'NV', 'NH', 'NJ', 'NM', 'NY', 'NC', 'ND', 'OH', 'OK', 'OR',
  'PA', 'RI', 'SC', 'SD', 'TN', 'TX', 'UT', 'VT', 'VA', 'WA', 'WV', 'WI', 'WY',
];
