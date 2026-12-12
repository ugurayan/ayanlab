package com.ayanlab.core.dto.response;

import lombok.Builder;
import lombok.Data;

import java.time.Instant;
import java.util.UUID;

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
