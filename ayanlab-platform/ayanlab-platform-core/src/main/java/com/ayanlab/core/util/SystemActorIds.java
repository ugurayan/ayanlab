package com.ayanlab.core.util;

import java.nio.charset.StandardCharsets;
import java.util.UUID;

/**
 * Stable ids for the system actor of each application (the user and profile that perform
 * automatic actions, such as approvals made during seeding).
 *
 * Why: these ids are derived from the app code (name-based UUIDs), so every import produces the same
 * id and references such as approvedBy stay consistent across restarts.
 *
 * @createdDate 2026-12-12
 * @updateDate 2026-12-12
 */
public final class SystemActorIds {

    private SystemActorIds() {}

    public static UUID userId(String appCode) {
        return UUID.nameUUIDFromBytes(("ayanlab:system-user:" + normalize(appCode)).getBytes(StandardCharsets.UTF_8));
    }

    public static UUID profileId(String appCode) {
        return UUID.nameUUIDFromBytes(("ayanlab:system-profile:" + normalize(appCode)).getBytes(StandardCharsets.UTF_8));
    }

    public static String email(String appCode) {
        return "system@" + normalize(appCode) + ".local";
    }

    private static String normalize(String appCode) {
        return appCode == null ? "app" : appCode.trim().toLowerCase();
    }
}
