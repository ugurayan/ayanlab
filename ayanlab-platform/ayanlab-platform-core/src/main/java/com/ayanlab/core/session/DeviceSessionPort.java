package com.ayanlab.core.session;

import java.time.Duration;
import java.util.List;
import java.util.Optional;
import java.util.UUID;

/**
 * Device-scoped refresh sessions + short-lived access blacklist (P0-13).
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
