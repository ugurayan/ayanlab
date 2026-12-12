import 'package:ayanlab_hrm_mobile/features/auth/signup_draft.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
  });

  test('signup draft round-trips prefs and age check', () async {
    final draft = SignupDraft(
      firstName: 'Ada',
      lastName: 'Lovelace',
      email: 'ada@example.com',
      phone: '5551234567',
      password: 'Secret123!',
      birthday: DateTime(1990, 1, 1),
      profileType: 'WORKER',
    );
    expect(draft.isAtLeast18, isTrue);
    await draft.save();

    final loaded = await SignupDraft.load();
    expect(loaded.firstName, 'Ada');
    expect(loaded.profileType, 'WORKER');
    expect(loaded.email, 'ada@example.com');

    await SignupDraft.clear();
    final empty = await SignupDraft.load();
    expect(empty.firstName, isEmpty);
  });

  test('underage birthday fails age gate', () {
    final draft = SignupDraft(birthday: DateTime.now().subtract(const Duration(days: 365 * 10)));
    expect(draft.isAtLeast18, isFalse);
  });
}
