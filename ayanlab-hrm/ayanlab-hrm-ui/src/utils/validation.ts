import {
  AsYouType,
  parsePhoneNumberFromString,
  type CountryCode
} from "libphonenumber-js";

/** Map UI language → default dial region for national numbers. */
const LANG_TO_COUNTRY: Record<string, CountryCode> = {
  en: "US",
  de: "DE",
  tr: "TR",
  es: "ES",
  fr: "FR",
  it: "IT",
  nl: "NL",
  pt: "PT",
  pl: "PL",
  ru: "RU",
  ar: "AE",
  zh: "CN",
  ja: "JP",
  ko: "KR"
};

export function defaultPhoneCountry(language?: string | null): CountryCode {
  if (language && LANG_TO_COUNTRY[language]) return LANG_TO_COUNTRY[language];
  return "US";
}

/**
 * Strict phone check (same rules as platform PhoneNumberHelper / libphonenumber).
 * Wizard step 1 must use this so Finish does not surprise with a 400.
 */
export function validatePhone(phone: string, country?: CountryCode): boolean {
  if (!phone?.trim()) return false;
  const parsed = parsePhoneNumberFromString(phone.trim(), country ?? defaultPhoneCountry());
  return !!parsed?.isValid();
}

export function validateEmail(email: string): boolean {
  const emailRegex = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
  return emailRegex.test(email);
}

export function validateSSN(ssn: string): boolean {
  const cleaned = ssn.replace(/[\s-]/g, "");
  return /^\d{9}$/.test(cleaned);
}

export function validateITIN(itin: string): boolean {
  const cleaned = itin.replace(/[\s-]/g, "");
  return /^9\d{8}$/.test(cleaned);
}

export function validateName(name: string): boolean {
  return name.trim().length >= 2 && /^[a-zA-Z\s'-]+$/.test(name.trim());
}

export function validatePassword(password: string): boolean {
  const hasUpperCase = /[A-Z]/.test(password);
  const hasLowerCase = /[a-z]/.test(password);
  const hasNumber = /\d/.test(password);
  const hasSpecialChar = /[!@#$%^&*()_+\-=\[\]{};':"\\|,.<>\/?]/.test(password);

  return (
    hasUpperCase &&
    hasLowerCase &&
    hasNumber &&
    hasSpecialChar &&
    password.length >= 8
  );
}

/**
 * Input mask for phone fields. Uses a default country for national typing so a
 * US number like 973… becomes +1 973… — not +973 (Bahrain).
 * Leading '+' switches to international AsYouType.
 */
export function maskPhoneInput(raw: string, country?: CountryCode): string {
  const trimmed = raw.trim();
  if (!trimmed) return "";
  const cc = country ?? defaultPhoneCountry();
  if (trimmed.startsWith("+")) {
    const digits = trimmed.replace(/\D/g, "").slice(0, 15);
    return digits ? new AsYouType().input(`+${digits}`) : "+";
  }
  return new AsYouType(cc).input(trimmed);
}

/** E.164 for API payloads. Returns "" if the number is not valid. */
export function formatPhone(phone: string, country?: CountryCode): string {
  const cc = country ?? defaultPhoneCountry();
  const parsed = parsePhoneNumberFromString(phone.trim(), cc);
  if (parsed?.isValid()) return parsed.format("E.164");
  return "";
}

/** ISO 3166-1 alpha-2 for the parsed number (when valid). */
export function phoneCountryIso(phone: string, country?: CountryCode): string | undefined {
  const cc = country ?? defaultPhoneCountry();
  const parsed = parsePhoneNumberFromString(phone.trim(), cc);
  return parsed?.isValid() ? parsed.country : undefined;
}

export function formatSSN(ssn: string): string {
  return ssn.replace(/\D/g, "");
}

export function formatITIN(itin: string): string {
  return itin.replace(/\D/g, "");
}

export function formatDate(date: string): string {
  if (!date) return "";
  const parts = date.split("-");
  if (parts.length === 3) {
    return `${parts[1]}/${parts[2]}/${parts[0]}`;
  }
  return date;
}

/** Minimum age (in full years) for the person signing up. */
export const MIN_AGE_YEARS = 10;

/** Latest birthday (YYYY-MM-DD) that still satisfies the minimum age; used as the date input's max. */
export function maxBirthdayDate(minYears: number = MIN_AGE_YEARS): string {
  const d = new Date();
  d.setFullYear(d.getFullYear() - minYears);
  const y = d.getFullYear();
  const m = String(d.getMonth() + 1).padStart(2, "0");
  const day = String(d.getDate()).padStart(2, "0");
  return `${y}-${m}-${day}`;
}

/** True when a YYYY-MM-DD birthday is a real date and the person has completed `minYears` full years. */
export function isAtLeastAge(birthday: string, minYears: number = MIN_AGE_YEARS): boolean {
  if (!/^\d{4}-\d{2}-\d{2}$/.test(birthday)) return false;
  return birthday <= maxBirthdayDate(minYears);
}

/** US EIN format: 12-3456789 or 123456789. */
export function validateCompanyTaxId(value: string): boolean {
  return /^\d{2}-?\d{7}$/.test(value.trim());
}

/** VAT: optional 2-letter country prefix followed by 8-12 letters/digits. */
export function validateVAT(value: string): boolean {
  const cleaned = value.replace(/[\s.-]/g, "").toUpperCase();
  return /^(?:[A-Z]{2})?[0-9A-Z]{8,12}$/.test(cleaned);
}

/** Registration number: 5-20 letters, digits, '-', '/' or '.'. */
export function validateRegistrationNumber(value: string): boolean {
  return /^[0-9A-Za-z][0-9A-Za-z\-/.]{4,19}$/.test(value.trim());
}

export type CompanyInfoErrors = {
  companyTaxId?: string;
  vatNumber?: string;
  registrationNumber?: string;
  itin?: string;
};

/** Soft format checks for new-organization fields (empty is allowed except where UI requires separately). */
export function validateCompanyInfo(data: {
  companyTaxId?: string;
  vatNumber?: string;
  registrationNumber?: string;
  itin?: string;
}): CompanyInfoErrors {
  const errors: CompanyInfoErrors = {};
  if (data.companyTaxId?.trim() && !validateCompanyTaxId(data.companyTaxId)) {
    errors.companyTaxId = "Invalid tax ID format";
  }
  if (data.vatNumber?.trim() && !validateVAT(data.vatNumber)) {
    errors.vatNumber = "Invalid VAT format";
  }
  if (data.registrationNumber?.trim() && !validateRegistrationNumber(data.registrationNumber)) {
    errors.registrationNumber = "Invalid registration number";
  }
  if (data.itin?.trim() && !validateITIN(data.itin)) {
    errors.itin = "Invalid ITIN";
  }
  return errors;
}
