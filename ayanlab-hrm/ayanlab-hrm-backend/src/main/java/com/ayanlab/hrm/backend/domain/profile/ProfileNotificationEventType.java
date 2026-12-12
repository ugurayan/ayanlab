package com.ayanlab.hrm.backend.domain.profile;

import java.util.Arrays;
import java.util.LinkedHashSet;
import java.util.Locale;
import java.util.Optional;
import java.util.Set;

/**
 * Preference keys for per-profile notification channel matrix (HRM-only).
 * Inbox rows in {@link ProfileNotificationEntity} use free-form {@code kind} strings;
 * these enums are for Settings → Notifications preferences.
 */
public enum ProfileNotificationEventType {
    LOGIN,
    PASSWORD_UPDATE,
    JOB_APPLICATION_UPDATES,
    SHIFT_REMINDER,
    SHIFT_UPDATES,
    SOMEONE_FOLLOWS_ME,
    JOB_POSTING_REPLIES,
    NEW_JOBS,
    PAYMENTS,
    COMPANY_UPDATES,
    DOCUMENT_VERIFICATION,
    SECURITY_ALERTS,
    MENTIONS,
    MESSAGES;

    public static final Set<ProfileNotificationEventType> ALL =
            new LinkedHashSet<>(Arrays.asList(values()));

    public static Optional<ProfileNotificationEventType> fromCode(String raw) {
        if (raw == null || raw.isBlank()) {
            return Optional.empty();
        }
        try {
            return Optional.of(valueOf(raw.trim().toUpperCase(Locale.ROOT)));
        } catch (IllegalArgumentException ex) {
            return Optional.empty();
        }
    }
}
