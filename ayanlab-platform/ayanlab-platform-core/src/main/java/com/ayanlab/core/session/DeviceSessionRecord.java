package com.ayanlab.core.session;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.time.Instant;
import java.util.UUID;

/** One refresh-token-backed device session (P0-13 / FR-AUTH-003). */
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
