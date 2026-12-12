package com.ayanlab.core.infra.audit;

import com.ayanlab.core.audit.AuditAppendPort;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;

/**
 * Append-only audit sink (HRM TODO P0-07). Swap for JPA table without changing callers.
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
