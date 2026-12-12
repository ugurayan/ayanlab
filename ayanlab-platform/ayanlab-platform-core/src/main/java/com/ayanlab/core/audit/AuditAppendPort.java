package com.ayanlab.core.audit;

import java.util.Map;
import java.util.UUID;

/**
 * Append-only audit event API (HRM TODO P0-07).
 */
public interface AuditAppendPort {

    void append(AuditEvent event);

    record AuditEvent(
            UUID actorId,
            String actorRole,
            String action,
            String entityType,
            UUID entityId,
            Map<String, Object> before,
            Map<String, Object> after,
            String ip
    ) {}
}
