package com.ayanlab.core.session;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.time.Instant;
import java.util.UUID;

/**
 * One login session on one device, backed by a refresh token.
 *
 * Fields: session id, user, app, profile, client type, a human label (for example the device name),
 * creation, last seen and expiry times, and a revoked flag. Used to show and revoke devices.
 *
 * @createdDate 2026-12-12
 * @updateDate 2026-12-12
 */
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class DeviceSessionRecord {
    private String sessionId;
    private UUID userId;
    private UUID appId;
    private UUID profileId;
    private String clientType;
    private String label;
    private Instant createdAt;
    private Instant lastSeenAt;
    private Instant expiresAt;
    private boolean revoked;
}
