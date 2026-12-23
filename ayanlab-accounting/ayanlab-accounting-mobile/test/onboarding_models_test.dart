import 'package:flutter_test/flutter_test.dart';
import 'package:ayanlab_accounting_mobile/onboarding/onboarding_models.dart';

void main() {
  test('me reports email and mobile verification', () {
    final me = MeInfo.fromJson({
      'email': 'a@example.com',
      'firstName': 'Ada',
      'lastName': 'Lovelace',
      'emailVerified': true,
      'mobileVerified': false,
    });
    expect(me.emailVerified, isTrue);
    expect(me.mobileVerified, isFalse);
    expect(me.firstName, 'Ada');
  });

  test('a missing verification flag counts as not verified', () {
    final me = MeInfo.fromJson({'email': 'a@example.com'});
    expect(me.emailVerified, isFalse);
    expect(me.mobileVerified, isFalse);
  });

  test('org status lists missing documents and the profile flag', () {
    final s = OrgStatus.fromJson({
      'orgId': 'o1',
      'orgName': 'Ayan Labs',
      'verificationStatus': 'NEEDS_DOCUMENTS',
      'accessAllowed': false,
      'missingDocuments': ['EIN_LETTER'],
      'profileComplete': true,
    });
    expect(s.missingDocuments, ['EIN_LETTER']);
    expect(s.profileComplete, isTrue);
    expect(s.accessAllowed, isFalse);
  });

  test('me reports whether the sign-up agreements were accepted', () {
    final accepted = MeInfo.fromJson({'email': 'a@example.com', 'agreementsAccepted': true});
    final pending = MeInfo.fromJson({'email': 'a@example.com'});
    expect(accepted.agreementsAccepted, isTrue);
    expect(pending.agreementsAccepted, isFalse);
  });

  test('org status exposes the admin role and FoundOrg parses search results', () {
    final admin = OrgStatus.fromJson({'orgId': 'o1', 'role': 'ORGANIZATION_ADMIN', 'profileComplete': false});
    final member = OrgStatus.fromJson({'orgId': 'o2', 'role': 'MEMBER', 'profileComplete': false});
    expect(admin.isAdmin, isTrue);
    expect(member.isAdmin, isFalse);
    final found = FoundOrg.fromJson({'id': 'o3', 'name': 'Ayan Labs', 'code': 'AYAN'});
    expect(found.name, 'Ayan Labs');
    expect(found.code, 'AYAN');
  });
}
