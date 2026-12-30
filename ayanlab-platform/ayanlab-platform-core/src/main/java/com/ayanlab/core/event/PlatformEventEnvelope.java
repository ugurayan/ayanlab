package com.ayanlab.core.event;

import com.fasterxml.jackson.annotation.JsonInclude;
import lombok.Builder;
import lombok.Data;

import java.io.Serializable;
import java.time.Instant;
import java.util.Map;
import java.util.UUID;

/**
 * Standard wrapper for events sent between products over the event bus (Kafka).
 *
 * Fields: type (event name), tenantId, correlationId (to follow a request across services),
 * occurredAt (set to now by of()), and payload. Null fields are left out of the JSON.
 * Why: every consumer can read the same header fields without knowing the payload format.
 *
 * @createdDate 2026-12-12
 * @updateDate 2026-12-12
 */
@Data
@Builder
@JsonInclude(JsonInclude.Include.NON_NULL)
public class PlatformEventEnvelope implements Serializable {

    private static final long serialVersionUID = 1L;

    private String type;
    private UUID tenantId;
    private String correlationId;
    private Instant occurredAt;
    private Map<String, Object> payload;

    public static PlatformEventEnvelope of(
            String type,
            UUID tenantId,
            String correlationId,
            Map<String, Object> payload
    ) {
        return PlatformEventEnvelope.builder()
                .type(type)
                .tenantId(tenantId)
                .correlationId(correlationId)
                .occurredAt(Instant.now())
                .payload(payload)
                .build();
    }
}
