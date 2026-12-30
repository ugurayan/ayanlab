package com.ayanlab.core.infra.audit;

import com.ayanlab.core.audit.AuditAppendPort;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;

/**
 * Default audit sink: writes each audit event to the application log.
 * It is the fallback when no database audit table is configured. Replace it with a JPA implementation of
 * AuditAppendPort to keep the events in the database. Callers do not change.
 *
 * @createdDate 2026-12-12
 * @updateDate 2026-12-12
 */
public class LoggingAuditAppendAdapter implements AuditAppendPort {

    private static final Logger log = LoggerFactory.getLogger(LoggingAuditAppendAdapter.class);

    @Override
    public void append(AuditEvent event) {
        if (event == null) {
            return;
        }
        log.info(
                "AUDIT actor={} role={} action={} entity={}:{} ip={}",
                event.actorId(),
                event.actorRole(),
                event.action(),
                event.entityType(),
                event.entityId(),
                event.ip()
        );
    }
}
