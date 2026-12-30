package com.ayanlab.accounting.service;

import java.util.Currency;
import java.util.Locale;

/** ISO 4217 para birimi doğrulaması. Raporlama para birimi USD'dir. */
public final class Currencies {

    public static final String BASE = "USD";

    private Currencies() {
    }

    /** Boşsa USD; geçerli bir ISO 4217 kodu değilse 400. */
    public static String normalize(String code) {
        if (code == null || code.isBlank()) {
            return BASE;
        }
        String c = code.trim().toUpperCase(Locale.ROOT);
        try {
            Currency.getInstance(c);
        } catch (IllegalArgumentException e) {
            throw ApiException.badRequest("Unsupported currency: " + code);
        }
        return c;
    }
}
