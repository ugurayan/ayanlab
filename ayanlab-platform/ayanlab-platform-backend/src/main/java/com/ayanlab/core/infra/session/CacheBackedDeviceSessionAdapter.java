package com.ayanlab.core.infra.session;

import com.ayanlab.core.cache.CachePort;
import com.ayanlab.core.session.DeviceSessionPort;
import com.ayanlab.core.session.DeviceSessionRecord;

import java.time.Duration;
import java.time.Instant;
import java.util.ArrayList;
import java.util.List;
import java.util.Optional;
import java.util.UUID;

/**
 * Stores device sessions and the access-token blacklist in the cache (Redis, or memory in tests).
 *
 * Keys: each session is stored under device-session:<sessionId> with its TTL (30 days when none is given).
 * Each user has an index of their session ids (device-sessions-user:<userId>), so the sessions can be listed.
 * Revoked sessions stay for one day (so they still read as revoked), and their id is removed from the user's index.
 * Blacklisted access tokens are stored under access-bl:<jti> until the token would expire (default one hour).
 *
 * touch() refreshes the last-seen time and keeps the record's TTL. A session counts as active only when it is
 * not revoked and has not expired.
 *
 * @createdDate 2026-12-12
 * @updateDate 2026-12-12
 */
public class CacheBackedDeviceSessionAdapter implements DeviceSessionPort {

    private static final String SESSION_PREFIX = "device-session:";
    private static final String USER_INDEX_PREFIX = "device-sessions-user:";
    private static final String ACCESS_BL_PREFIX = "access-bl:";

    private final CachePort cache;

    public CacheBackedDeviceSessionAdapter(CachePort cache) {
        this.cache = cache;
    }

    @Override
    public DeviceSessionRecord register(
            UUID userId,
            UUID appId,
            UUID profileId,
            String sessionId,
            String clientType,
            String label,
            Duration ttl
    ) {
        Instant now = Instant.now();
        DeviceSessionRecord record = DeviceSessionRecord.builder()
                .sessionId(sessionId)
                .userId(userId)
                .appId(appId)
                .profileId(profileId)
                .clientType(clientType)
                .label(label != null && !label.isBlank() ? label : defaultLabel(clientType))
                .createdAt(now)
                .lastSeenAt(now)
                .expiresAt(ttl != null ? now.plus(ttl) : null)
                .revoked(false)
                .build();
        Duration storeTtl = ttl != null ? ttl : Duration.ofDays(30);
        cache.set(SESSION_PREFIX + sessionId, record, storeTtl);
        indexAdd(userId, sessionId, storeTtl);
        return record;
    }

    @Override
    public Optional<DeviceSessionRecord> find(String sessionId) {
        if (sessionId == null || sessionId.isBlank()) {
            return Optional.empty();
        }
        return cache.get(SESSION_PREFIX + sessionId, DeviceSessionRecord.class);
    }

    @Override
    public boolean isActive(String sessionId) {
        return find(sessionId)
                .filter(r -> !r.isRevoked())
                .filter(r -> r.getExpiresAt() == null || r.getExpiresAt().isAfter(Instant.now()))
                .isPresent();
    }

    @Override
    public void touch(String sessionId) {
        find(sessionId).ifPresent(r -> {
            if (r.isRevoked()) {
                return;
            }
            r.setLastSeenAt(Instant.now());
            Duration ttl = r.getExpiresAt() != null
                    ? Duration.between(Instant.now(), r.getExpiresAt())
                    : Duration.ofDays(30);
            if (ttl.isNegative() || ttl.isZero()) {
                return;
            }
            cache.set(SESSION_PREFIX + sessionId, r, ttl);
        });
    }

    @Override
    public void revoke(String sessionId) {
        find(sessionId).ifPresent(r -> {
            r.setRevoked(true);
            cache.set(SESSION_PREFIX + sessionId, r, Duration.ofDays(1));
            if (r.getUserId() != null) {
                indexRemove(r.getUserId(), sessionId);
            }
        });
    }

    /**
     * Revokes every active session of the user, then clears the user's index. Each revoked session gets the
     * one-day revoked marker.
     *
     * @createdDate 2026-12-12
     * @updateDate 2026-12-12
     */
    @Override
    public void revokeAllForUser(UUID userId) {
        if (userId == null) {
            return;
        }
        for (DeviceSessionRecord r : listForUser(userId)) {
            revoke(r.getSessionId());
        }
        cache.invalidate(USER_INDEX_PREFIX + userId);
    }

    @Override
    public List<DeviceSessionRecord> listForUser(UUID userId) {
        if (userId == null) {
            return List.of();
        }
        SessionIndex index = cache.get(USER_INDEX_PREFIX + userId, SessionIndex.class).orElse(null);
        if (index == null || index.ids == null || index.ids.isEmpty()) {
            return List.of();
        }
        List<DeviceSessionRecord> out = new ArrayList<>();
        for (String id : index.ids) {
            find(id).filter(r -> !r.isRevoked()).ifPresent(out::add);
        }
        return out;
    }

    /**
     * Adds the token id to the blacklist for the given time (one hour when none is given). The JWT filter
     * treats any token whose id is on the list as anonymous, so a logged-out token stops working at once.
     *
     * @createdDate 2026-12-12
     * @updateDate 2026-12-12
     */
    @Override
    public void blacklistAccess(String jti, Duration ttl) {
        if (jti == null || jti.isBlank()) {
            return;
        }
        Duration storeTtl = ttl != null && !ttl.isNegative() && !ttl.isZero() ? ttl : Duration.ofHours(1);
        cache.set(ACCESS_BL_PREFIX + jti, Boolean.TRUE, storeTtl);
    }

    @Override
    public boolean isAccessBlacklisted(String jti) {
        if (jti == null || jti.isBlank()) {
            return false;
        }
        return cache.get(ACCESS_BL_PREFIX + jti, Boolean.class).orElse(Boolean.FALSE);
    }

    private void indexAdd(UUID userId, String sessionId, Duration ttl) {
        SessionIndex index = cache.get(USER_INDEX_PREFIX + userId, SessionIndex.class)
                .orElseGet(SessionIndex::new);
        if (index.ids == null) {
            index.ids = new ArrayList<>();
        }
        if (!index.ids.contains(sessionId)) {
            index.ids.add(sessionId);
        }
        cache.set(USER_INDEX_PREFIX + userId, index, ttl);
    }

    private void indexRemove(UUID userId, String sessionId) {
        SessionIndex index = cache.get(USER_INDEX_PREFIX + userId, SessionIndex.class).orElse(null);
        if (index == null || index.ids == null) {
            return;
        }
        index.ids.remove(sessionId);
        cache.set(USER_INDEX_PREFIX + userId, index, Duration.ofDays(30));
    }

    private static String defaultLabel(String clientType) {
        return clientType != null ? clientType : "Unknown";
    }

    /** JSON-friendly index payload for CachePort. */
    public static class SessionIndex {
        public List<String> ids = new ArrayList<>();
    }
}
