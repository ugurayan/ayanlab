package com.ayanlab.crm.backend.service;

import com.ayanlab.core.exception.BadRequestException;

import java.math.BigDecimal;
import java.util.Locale;

/** Small shared helpers for request validation and text matching. */
public final class CrmValidation {

    private CrmValidation() {}

    public static String required(String value, String label) {
        if (value == null || value.isBlank()) {
            throw new BadRequestException(label + " is required");
        }
        return value.trim();
    }

    public static String trimOrNull(String value) {
        if (value == null) return null;
        String t = value.trim();
        return t.isEmpty() ? null : t;
    }

    public static BigDecimal nz(BigDecimal value, BigDecimal fallback) {
        return value != null ? value : fallback;
    }

    public static boolean contains(String haystack, String needle) {
        return haystack != null && haystack.toLowerCase(Locale.ROOT).contains(needle);
    }

    public static String normalizeQuery(String q) {
        return q == null ? "" : q.trim().toLowerCase(Locale.ROOT);
    }
}
