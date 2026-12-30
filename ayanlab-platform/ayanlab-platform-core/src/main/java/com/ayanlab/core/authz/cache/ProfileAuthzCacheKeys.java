package com.ayanlab.core.authz.cache;

import java.util.UUID;

/**
 * Builds the Redis key for a profile's cached authorization snapshot.
 *
 * What: key(prefix, profileId) returns "prefix:profileId", e.g. "crm:4f2a...".
 * Why: every product uses the same key shape, and the prefix keeps products from
 * overwriting each other's entries in a shared Redis.
 * How: validates that the prefix is not blank and contains no ':' (the separator), and
 * that the profile id is present, so malformed keys cannot be created.
 *
 * @createdDate 2026-11-26
 * @updateDate 2026-11-26
 */
public final class ProfileAuthzCacheKeys {

    private ProfileAuthzCacheKeys() {
    }

    public static String key(String prefix, UUID profileId) {
        if (prefix == null || prefix.isBlank() || prefix.indexOf(':') >= 0) {
            throw new IllegalArgumentException("authz cache key prefix is required");
        }
        if (profileId == null) {
            throw new IllegalArgumentException("profile id is required");
        }
        return prefix.trim() + ":" + profileId;
    }
}
