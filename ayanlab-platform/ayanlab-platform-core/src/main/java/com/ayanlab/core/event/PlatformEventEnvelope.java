package com.ayanlab.core.event;

import com.fasterxml.jackson.annotation.JsonInclude;
import lombok.Builder;
import lombok.Data;

import java.io.Serializable;
import java.time.Instant;
import java.util.Map;
import java.util.UUID;

/**
 * Cross-product Kafka / event-bus envelope (HRM TODO P0-01, docs TR-ARC-002).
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
