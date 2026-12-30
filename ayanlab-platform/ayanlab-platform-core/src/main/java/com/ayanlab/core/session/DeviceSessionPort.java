package com.ayanlab.core.session;

import java.time.Duration;
import java.util.List;
import java.util.Optional;
import java.util.UUID;

/**
 * Port for per-device login sessions.
 *
 * What: register a session when a user logs in on a device, find, touch (refresh last seen),
 * revoke one or all sessions, list them, and blacklist an access token's id (jti) on logout.
 * Why: users can see and end sessions per device, and a logged-out access token stops working
 * before it expires naturally.
 * How: implementations keep the records with a TTL, so expired sessions disappear on their own.
 *
 * @createdDate 2026-12-12
 * @updateDate 2026-12-12
 */
public interface DeviceSessionPort {

    DeviceSessionRecord register(
            UUID userId,
            UUID appId,
            UUID profileId,
            String sessionId,
            String clientType,
            String label,
            Duration ttl
    );

    Optional<DeviceSessionRecord> find(String sessionId);

    boolean isActive(String sessionId);

    void touch(String sessionId);

    void revoke(String sessionId);

    void revokeAllForUser(UUID userId);

    List<DeviceSessionRecord> listForUser(UUID userId);

    /** Blacklist access token until natural expiry (logout). */
    void blacklistAccess(String jti, Duration ttl);

    boolean isAccessBlacklisted(String jti);
}
