/**
 * Kimlik formlarının kuralları (giriş, kayıt, şifre). Mobil uygulamadaki authValidation.dart ile aynı kurallar.
 * Kurallar saf fonksiyonlardır: her tuşta çağrılır, buton yalnızca hepsi geçince açılır.
 */

const EMAIL_RE = /^[A-Za-z0-9._%+-]+@[A-Za-z0-9-]+(\.[A-Za-z0-9-]+)*\.[A-Za-z]{2,}$/;

export function isValidEmail(value: string): boolean {
  return EMAIL_RE.test(value.trim());
}

/** Ad ve soyad: boşluk dışında en az 2 karakter. */
export function isValidName(value: string): boolean {
  return value.trim().length >= 2;
}

/** Yalnızca 10 rakam: yapıştırılan "+1" ülke kodu atılır. */
export function phoneDigits(value: string): string {
  let d = value.replace(/\D/g, '');
  if (d.length === 11 && d.startsWith('1')) d = d.slice(1);
  return d.slice(0, 10);
}

/** ABD formatı (NANP): 10 hane, alan kodu ve santral kodu 2-9 ile başlar. */
export function formatUsPhone(value: string): string {
  const d = phoneDigits(value);
  if (d.length === 0) return '';
  if (d.length < 4) return `(${d}`;
  if (d.length < 7) return `(${d.slice(0, 3)}) ${d.slice(3)}`;
  return `(${d.slice(0, 3)}) ${d.slice(3, 6)}-${d.slice(6)}`;
}

export function isValidUsPhone(value: string): boolean {
  return /^[2-9]\d{2}[2-9]\d{6}$/.test(phoneDigits(value));
}

export type PasswordRules = {
  length: boolean;
  upper: boolean;
  lower: boolean;
  digit: boolean;
};

/** En az 8 karakter, en az bir büyük harf, bir küçük harf ve bir rakam. */
export function checkPassword(password: string): PasswordRules {
  return {
    length: password.length >= 8,
    upper: /[A-Z]/.test(password),
    lower: /[a-z]/.test(password),
    digit: /\d/.test(password),
  };
}

export function isStrongPassword(password: string): boolean {
  const r = checkPassword(password);
  return r.length && r.upper && r.lower && r.digit;
}
