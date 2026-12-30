package com.ayanlab.core.audit;

import java.util.Map;
import java.util.UUID;

/**
 * Port (interface) for writing append-only audit events.
 *
 * What: one method, append(event), records who did what to which entity.
 * Why: compliance and debugging need an immutable history of changes. A port keeps
 * the business code independent of where the audit log is stored.
 * How: products implement this port with their own database table. AuditEvent carries
 * the actor, action, entity, the before/after snapshots and the client IP.
 *
 * @createdDate 2026-12-12
 * @updateDate 2026-12-12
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
