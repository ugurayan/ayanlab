package com.ayanlab.core.dto.response;

import lombok.Builder;
import lombok.Data;

import java.time.Instant;
import java.util.UUID;

/**
 * One signed-in device, as listed on the "active sessions" screen. current = true marks the session
 * that made the request.
 *
 * @createdDate 2026-12-12
 * @updateDate 2026-12-12
 */
@Data
@Builder
public class DeviceSessionResponse {
    private String sessionId;
    private UUID appId;
    private UUID profileId;
    private String clientType;
    private String label;
    private Instant createdAt;
    private Instant lastSeenAt;
    private boolean current;
}
