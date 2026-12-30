import 'package:flutter/services.dart';

/// Kimlik formlarının kuralları (giriş, kayıt, şifre). Web'deki authValidation.ts ile aynı kurallar.
final _emailRe = RegExp(
  r'^[A-Za-z0-9._%+-]+@[A-Za-z0-9-]+(\.[A-Za-z0-9-]+)*\.[A-Za-z]{2,}$',
);

bool isValidEmail(String value) => _emailRe.hasMatch(value.trim());

/// Ad ve soyad: boşluk dışında en az 2 karakter.
bool isValidName(String value) => value.trim().length >= 2;

/// Yalnızca 10 rakam: yapıştırılan "+1" ülke kodu atılır.
String phoneDigits(String value) {
  var d = value.replaceAll(RegExp(r'\D'), '');
  if (d.length == 11 && d.startsWith('1')) d = d.substring(1);
  return d.length > 10 ? d.substring(0, 10) : d;
}

/// ABD formatı (NANP): (555) 555-5555
String formatUsPhone(String value) {
  final d = phoneDigits(value);
  if (d.isEmpty) return '';
  if (d.length < 4) return '($d';
  if (d.length < 7) return '(${d.substring(0, 3)}) ${d.substring(3)}';
  return '(${d.substring(0, 3)}) ${d.substring(3, 6)}-${d.substring(6)}';
}

bool isValidUsPhone(String value) =>
    RegExp(r'^[2-9]\d{2}[2-9]\d{6}$').hasMatch(phoneDigits(value));

class PasswordRules {
  const PasswordRules({
    required this.length,
    required this.upper,
    required this.lower,
    required this.digit,
  });
  final bool length;
  final bool upper;
  final bool lower;
  final bool digit;

  bool get allMet => length && upper && lower && digit;
}

/// En az 8 karakter, en az bir büyük harf, bir küçük harf ve bir rakam.
PasswordRules checkPassword(String password) => PasswordRules(
  length: password.length >= 8,
  upper: RegExp(r'[A-Z]').hasMatch(password),
  lower: RegExp(r'[a-z]').hasMatch(password),
  digit: RegExp(r'\d').hasMatch(password),
);

bool isStrongPassword(String password) => checkPassword(password).allMet;

/// Telefon alanını yazarken anında (555) 555-5555 biçimine çevirir.
class UsPhoneFormatter extends TextInputFormatter {
  const UsPhoneFormatter();

  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    final text = formatUsPhone(newValue.text);
    return TextEditingValue(
      text: text,
      selection: TextSelection.collapsed(offset: text.length),
    );
  }
}
