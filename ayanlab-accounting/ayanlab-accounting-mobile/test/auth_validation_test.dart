import 'package:flutter_test/flutter_test.dart';
import 'package:ayanlab_accounting_mobile/auth/auth_validation.dart';

void main() {
  test('email must look like an address', () {
    expect(isValidEmail('name@example.com'), isTrue);
    expect(isValidEmail('  name@example.com '), isTrue);
    expect(isValidEmail('name@'), isFalse);
    expect(isValidEmail('name@example'), isFalse);
    expect(isValidEmail('name example@x.com'), isFalse);
    expect(isValidEmail(''), isFalse);
  });

  test('names need at least two characters after trimming', () {
    expect(isValidName('Al'), isTrue);
    expect(isValidName('A'), isFalse);
    expect(isValidName('  A  '), isFalse);
  });

  test('US phone is masked while typing and needs 10 valid digits', () {
    expect(formatUsPhone('2'), '(2');
    expect(formatUsPhone('2125'), '(212) 5');
    expect(formatUsPhone('2125550205'), '(212) 555-0205');
    expect(formatUsPhone('+1 (212) 555-0205'), '(212) 555-0205');
    expect(isValidUsPhone('(212) 555-0205'), isTrue);
    expect(isValidUsPhone('(012) 555-0205'), isFalse, reason: 'area code starts 2-9');
    expect(isValidUsPhone('(212) 055-0205'), isFalse, reason: 'exchange starts 2-9');
    expect(isValidUsPhone('(212) 555-020'), isFalse);
  });

  test('password needs 8+ chars, upper, lower and a number', () {
    expect(isStrongPassword('Abcdef12'), isTrue);
    expect(isStrongPassword('Abcde12'), isFalse, reason: 'too short');
    expect(isStrongPassword('abcdefg1'), isFalse, reason: 'no uppercase');
    expect(isStrongPassword('ABCDEFG1'), isFalse, reason: 'no lowercase');
    expect(isStrongPassword('Abcdefgh'), isFalse, reason: 'no number');
  });

  test('phone formatter keeps the cursor at the end', () {
    const f = UsPhoneFormatter();
    final out = f.formatEditUpdate(
      const TextEditingValue(text: '212555020'),
      const TextEditingValue(text: '2125550205'),
    );
    expect(out.text, '(212) 555-0205');
    expect(out.selection.baseOffset, out.text.length);
  });
}
