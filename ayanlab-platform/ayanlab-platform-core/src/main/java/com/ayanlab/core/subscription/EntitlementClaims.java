package com.ayanlab.core.subscription;

import java.time.Instant;
import java.util.Set;

/**
 * Subscription access carried in the access token, so an app backend can decide without a database call.
 *
 * The platform writes two claims when it issues a token for an organisation and an app:
 * - entStatus: the effective subscription status (TRIALING, ACTIVE, PAST_DUE, EXPIRED, CANCELLED, NONE)
 * - entEndsAt: when that access ends (ISO-8601 instant), or absent when it has no end (unlimited)
 *
 * allows() rechecks the end time against the clock, so a trial that runs out during the token's lifetime is
 * refused without waiting for a new token. Old tokens without the claims are not checked here.
 *
 * @createdDate 2026-12-31
 */
public final class EntitlementClaims {

    public static final String STATUS = "entStatus";
    public static final String ENDS_AT = "entEndsAt";
    /** Error code returned with HTTP 402 when the organisation has no active subscription for the app. */
    public static final String REQUIRED_CODE = "SUBSCRIPTION_REQUIRED";

    private static final Set<String> ACCESS_STATUSES = Set.of("TRIALING", "ACTIVE", "PAST_DUE");

    private EntitlementClaims() {
    }

    /** True when the status grants access and the access end, if any, is still in the future. */
    public static boolean allows(String status, Instant endsAt, Instant now) {
        if (status == null || !ACCESS_STATUSES.contains(status)) {
            return false;
        }
        return endsAt == null || endsAt.isAfter(now);
    }

    /** Parses the entEndsAt claim. Returns null when the claim is absent or not a valid instant. */
    public static Instant parseEndsAt(Object raw) {
        if (raw == null || raw.toString().isBlank()) {
            return null;
        }
        try {
            return Instant.parse(raw.toString());
        } catch (java.time.format.DateTimeParseException e) {
            return null;
        }
    }
}
