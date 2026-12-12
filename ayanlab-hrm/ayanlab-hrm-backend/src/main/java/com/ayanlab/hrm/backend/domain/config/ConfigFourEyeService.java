package com.ayanlab.hrm.backend.domain.config;

import com.ayanlab.core.dto.CoreContext;
import com.ayanlab.core.exception.BadRequestException;
import com.ayanlab.core.exception.CoreException;
import com.ayanlab.hrm.backend.infra.HrmDomainEventPublisher;
import java.util.List;
import java.util.Map;
import java.util.UUID;
import java.util.concurrent.ConcurrentHashMap;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

@Service
@RequiredArgsConstructor
public class ConfigFourEyeService {

    private final ConfigChangeRepository changes;
    private final HrmDomainEventPublisher events;

    /** Live config values (in-memory until settings table exists). */
    private final ConcurrentHashMap<String, String> live = new ConcurrentHashMap<>();

    @Transactional
    public ConfigChangeEntity submit(String snapshotJson, String note, CoreContext ctx) {
        UUID proposer = requireUser(ctx);
        if (snapshotJson == null || snapshotJson.isBlank()) {
            throw new BadRequestException("snapshotJson required");
        }
        ConfigChangeEntity row = new ConfigChangeEntity();
        row.setProposerId(proposer);
        row.setSnapshotJson(snapshotJson);
        row.setNote(note);
        row.setStatus("pending_approval");
        changes.save(row);
        events.publish(
                "config.change.submitted",
                ctx.getOrgId(),
                ctx.getCorrelationId() == null ? null : ctx.getCorrelationId().toString(),
                row.getId().toString(),
                Map.of("changeId", row.getId().toString(), "proposerId", proposer.toString()));
        return row;
    }

    @Transactional(readOnly = true)
    public List<ConfigChangeEntity> pending() {
        return changes.findByStatusOrderByCreatedAtDesc("pending_approval");
    }

    @Transactional
    public ConfigChangeEntity decide(UUID id, boolean approve, CoreContext ctx) {
        UUID approver = requireUser(ctx);
        ConfigChangeEntity row =
                changes.findById(id).orElseThrow(() -> new BadRequestException("config change not found"));
        if (!"pending_approval".equals(row.getStatus())) {
            throw new BadRequestException("not pending");
        }
        if (approver.equals(row.getProposerId())) {
            throw new CoreException("SOD_VIOLATION", "Second approver required (four-eye)");
        }
        row.setApproverId(approver);
        if (approve) {
            row.setStatus("approved");
            // Live apply is opaque JSON; stash whole blob under key "last_approved".
            live.put("last_approved", row.getSnapshotJson());
        } else {
            row.setStatus("rejected");
        }
        changes.save(row);
        events.publish(
                "config.change.decided",
                ctx.getOrgId(),
                ctx.getCorrelationId() == null ? null : ctx.getCorrelationId().toString(),
                row.getId().toString(),
                Map.of(
                        "changeId",
                        row.getId().toString(),
                        "approved",
                        approve,
                        "approverId",
                        approver.toString()));
        return row;
    }

    public Map<String, String> liveSnapshot() {
        return Map.copyOf(live);
    }

    private static UUID requireUser(CoreContext ctx) {
        if (ctx == null || ctx.getUserId() == null) {
            throw new BadRequestException("authenticated user required");
        }
        return ctx.getUserId();
    }
}
