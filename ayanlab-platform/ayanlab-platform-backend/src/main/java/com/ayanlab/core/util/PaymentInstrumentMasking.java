package com.ayanlab.core.util;

import java.util.UUID;

/**
 * Helpers for bank accounts and payment cards. They never store or show full numbers.
 *
 * What: keep only the last four digits for display (maskLast4, lastFour), check a card number with the
 * Luhn algorithm, guess the card brand from its prefix, check a US routing number (ABA checksum), check an
 * account number's length and a CVV's length, and create mock tokens for test payments.
 * Why: the platform shows masked values to users and validates input before it is sent to a payment
 * provider. Full numbers do not need to be stored.
 *
 * @createdDate 2026-12-10
 * @updateDate 2026-12-10
 */
public final class PaymentInstrumentMasking {

    private PaymentInstrumentMasking() {}

    public static String digitsOnly(String value) {
        if (value == null) {
            return "";
        }
        return value.replaceAll("\\D", "");
    }

    public static String maskLast4(String digits, int starCount) {
        String d = digitsOnly(digits);
        if (d.isEmpty()) {
            return null;
        }
        String last = d.length() <= 4 ? d : d.substring(d.length() - 4);
        return "*".repeat(Math.max(4, starCount)) + last;
    }

    public static boolean luhnValid(String cardNumber) {
        String d = digitsOnly(cardNumber);
        if (d.length() < 12 || d.length() > 19) {
            return false;
        }
        int sum = 0;
        boolean alternate = false;
        for (int i = d.length() - 1; i >= 0; i--) {
            int n = d.charAt(i) - '0';
            if (alternate) {
                n *= 2;
                if (n > 9) {
                    n -= 9;
                }
            }
            sum += n;
            alternate = !alternate;
        }
        return sum % 10 == 0;
    }

    public static String detectBrand(String cardNumber) {
        String d = digitsOnly(cardNumber);
        if (d.startsWith("4")) {
            return "Visa";
        }
        if (d.length() >= 2) {
            int prefix2 = Integer.parseInt(d.substring(0, 2));
            if (prefix2 >= 51 && prefix2 <= 55) {
                return "Mastercard";
            }
        }
        if (d.startsWith("34") || d.startsWith("37")) {
            return "Amex";
        }
        if (d.startsWith("6011") || d.startsWith("65")) {
            return "Discover";
        }
        return "Unknown";
    }

    public static String lastFour(String number) {
        String d = digitsOnly(number);
        if (d.length() < 4) {
            return d;
        }
        return d.substring(d.length() - 4);
    }

    public static String mockBankToken() {
        return "ba_mock_" + UUID.randomUUID();
    }

    public static String mockCardToken() {
        return "card_mock_" + UUID.randomUUID();
    }

    public static boolean validRoutingNumber(String routing) {
        String d = digitsOnly(routing);
        if (d.length() != 9) {
            return false;
        }
        int checksum = 0;
        int[] weights = {3, 7, 1, 3, 7, 1, 3, 7, 1};
        for (int i = 0; i < 9; i++) {
            checksum += (d.charAt(i) - '0') * weights[i];
        }
        return checksum % 10 == 0;
    }

    public static boolean validAccountNumber(String account) {
        String d = digitsOnly(account);
        return d.length() >= 4 && d.length() <= 17;
    }

    public static boolean validCvv(String cvv) {
        if (cvv == null || cvv.isBlank()) {
            return true;
        }
        String d = digitsOnly(cvv);
        return d.length() == 3 || d.length() == 4;
    }
}
