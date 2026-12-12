package com.ayanlab.core.util;

import java.nio.charset.StandardCharsets;
import java.util.UUID;

/**
 * Stable System actor ids per application. Seed catalogs may override with explicit UUIDs;
 * when omitted, importers use these deterministic values so {@code approvedBy} stays consistent.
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
