package com.ayanlab.hrm.backend.domain.review;

import com.ayanlab.core.dto.CoreContext;
import com.ayanlab.core.exception.BadRequestException;
import com.ayanlab.hrm.backend.infra.HrmDomainEventPublisher;
import java.time.Instant;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.UUID;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

/**
 * Persisted review queue (B1-05 harden) with Kafka {@code review.item.created} / {@code review.decided}.
 */
@Service
@RequiredArgsConstructor
public class ReviewItemService {

    private final ReviewItemRepository items;
    private final ReviewDecisionRepository decisions;
    private final HrmDomainEventPublisher events;
    private final ReviewSideEffects sideEffects;

    @Transactional
    public ReviewItemEntity enqueue(
            String itemType, UUID subjectUserId, String payloadKey, UUID refEntityId, CoreContext ctx) {
        ReviewItemEntity item = new ReviewItemEntity();
        item.setItemType(itemType);
        item.setSubjectUserId(subjectUserId);
        item.setPayloadKey(payloadKey);
        item.setRefEntityId(refEntityId);
        item.setStatus("queued");
        item.setPriority(1);
        item.setSlaDueAt(Instant.now().plusSeconds(24 * 3600));
        items.save(item);

        Map<String, Object> payload = new HashMap<>();
        payload.put("reviewItemId", item.getId().toString());
        payload.put("itemType", itemType);
        payload.put("subjectUserId", subjectUserId == null ? null : subjectUserId.toString());
        payload.put("refEntityId", refEntityId == null ? null : refEntityId.toString());
        events.publish(
                "review.item.created",
                ctx == null ? null : ctx.getOrgId(),
                correlation(ctx),
                item.getId().toString(),
                payload);
        return item;
    }

    @Transactional
    public ReviewItemEntity claim(UUID id, UUID reviewerId) {
        ReviewItemEntity current = items.findById(id)
                .orElseThrow(() -> new BadRequestException("review item not found"));
        if (!"queued".equals(current.getStatus()) && !"needs_info".equals(current.getStatus())) {
            throw new BadRequestException("review item not claimable: " + current.getStatus());
        }
        current.setStatus("in_review");
        current.setAssignedTo(reviewerId);
        return items.save(current);
    }

    @Transactional
    public ReviewItemEntity decide(
            UUID id, String decision, String reasonCode, String note, UUID reviewerId, CoreContext ctx) {
        ReviewItemEntity current = items.findById(id)
                .orElseThrow(() -> new BadRequestException("review item not found"));
        String status = switch (decision) {
            case "approve" -> "approved";
            case "reject" -> "rejected";
            case "request_info" -> "needs_info";
            default -> "escalated";
        };
        current.setStatus(status);
        current.setDecidedAt(Instant.now());
        items.save(current);

        ReviewDecisionEntity dec = new ReviewDecisionEntity();
        dec.setReviewItemId(id);
        dec.setReviewerId(reviewerId);
        dec.setDecision(decision);
        dec.setReasonCode(reasonCode);
        dec.setNote(note);
        decisions.save(dec);

        Map<String, Object> payload = new HashMap<>();
        payload.put("reviewItemId", id.toString());
        payload.put("itemType", current.getItemType());
        payload.put("decision", decision);
        payload.put("status", status);
        payload.put("reasonCode", reasonCode);
        payload.put("subjectUserId", current.getSubjectUserId() == null ? null : current.getSubjectUserId().toString());
        payload.put("refEntityId", current.getRefEntityId() == null ? null : current.getRefEntityId().toString());
        events.publish(
                "review.decided",
                ctx == null ? null : ctx.getOrgId(),
                correlation(ctx),
                id.toString(),
                payload);
        sideEffects.afterDecision(current, decision);
        return current;
    }

    @Transactional(readOnly = true)
    public List<ReviewItemEntity> list(String status) {
        if (status == null || status.isBlank()) {
            return items.findAll();
        }
        return items.findByStatusOrderByPriorityDescCreatedAtAsc(status);
    }

    @Transactional(readOnly = true)
    public ReviewItemEntity get(UUID id) {
        return items.findById(id).orElseThrow(() -> new BadRequestException("review item not found"));
    }

    private static String correlation(CoreContext ctx) {
        return ctx == null || ctx.getCorrelationId() == null ? null : ctx.getCorrelationId().toString();
    }
}
