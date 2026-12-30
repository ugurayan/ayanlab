package com.ayanlab.core.util;

import java.util.UUID;

/**
 * Builds the default URL slug for a profile: org-<organisationId> for organisation profiles,
 * personal for personal ones, with an optional suffix (org-<id>-<suffix>).
 *
 * @createdDate 2026-11-16
 * @updateDate 2026-11-18
 */
public final class ProfileSlugHelper {

    private ProfileSlugHelper() {}

    public static String defaultSlug(UUID organizationId, String suffix) {
        String base = organizationId != null ? "org-" + organizationId : "personal";
        if (suffix == null || suffix.isBlank()) {
            return base;
        }
        return base + "-" + suffix;
    }

    public static String defaultSlug(UUID organizationId) {
        return defaultSlug(organizationId, null);
    }
}