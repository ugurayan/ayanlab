package com.ayanlab.hrm.backend.domain.referral;

import com.ayanlab.core.dto.CoreContext;
import com.ayanlab.core.exception.BadRequestException;
import com.ayanlab.core.exception.CoreException;
import com.ayanlab.hrm.backend.domain.review.ReviewItemEntity;
import com.ayanlab.hrm.backend.domain.review.ReviewItemService;
import com.ayanlab.hrm.backend.infra.HrmDomainEventPublisher;
import java.util.List;
import java.util.Map;
import java.util.UUID;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

@Service
@RequiredArgsConstructor
public class ReferralService {

    private final ReferralRepository referrals;
    private final BusinessSuggestionRepository suggestions;
    private final ReviewItemService reviewItems;
    private final HrmDomainEventPublisher events;

    @Transactional
    public ReferralEntity create(String kind, CoreContext ctx) {
        UUID userId = requireUser(ctx);
        if (!"business".equals(kind) && !"friend".equals(kind)) {
            throw new BadRequestException("kind must be business|friend");
        }
        ReferralEntity row = new ReferralEntity();
        row.setReferrerId(userId);
        row.setKind(kind);
        row.setCode(UUID.randomUUID().toString().replace("-", "").substring(0, 10));
        row.setStatus("pending");
        return referrals.save(row);
    }

    @Transactional(readOnly = true)
    public List<ReferralEntity> mine(CoreContext ctx) {
        return referrals.findByReferrerId(requireUser(ctx));
    }

    /** Mark earned when referred org completes first booking (no payout in MVP). */
    @Transactional
    public ReferralEntity markEarned(String code, UUID referredOrgId, CoreContext ctx) {
        ReferralEntity row =
                referrals.findByCode(code).orElseThrow(() -> new BadRequestException("referral not found"));
        if (ctx != null && ctx.getUserId() != null && ctx.getUserId().equals(row.getReferrerId())) {
            throw new CoreException("SELF_REFERRAL", "Cannot use own referral code");
        }
        if (!"pending".equals(row.getStatus())) {
            throw new CoreException("ALREADY_REFERRED", "Referral already processed");
        }
        row.setStatus("earned");
        row.setReferredOrgId(referredOrgId);
        referrals.save(row);
        events.publish(
                "referral.earned",
                referredOrgId,
                ctx == null || ctx.getCorrelationId() == null ? null : ctx.getCorrelationId().toString(),
                row.getId().toString(),
                Map.of("code", code, "referrerId", row.getReferrerId().toString(), "status", "earned"));
        return row;
    }

    @Transactional
    public BusinessSuggestionEntity contribute(
            String name, String address, String contact, String notes, CoreContext ctx) {
        UUID workerId = requireUser(ctx);
        if (name == null || name.isBlank() || address == null || address.isBlank()) {
            throw new BadRequestException("name and address required");
        }
        BusinessSuggestionEntity row = new BusinessSuggestionEntity();
        row.setWorkerId(workerId);
        row.setName(name);
        row.setAddress(address);
        row.setContact(contact);
        row.setNotes(notes);
        row.setStatus("pending_review");
        suggestions.save(row);
        ReviewItemEntity item = reviewItems.enqueue("business_contribute", workerId, null, row.getId(), ctx);
        row.setReviewItemId(item.getId());
        return suggestions.save(row);
    }

    private static UUID requireUser(CoreContext ctx) {
        if (ctx == null || ctx.getUserId() == null) {
            throw new BadRequestException("authenticated user required");
        }
        return ctx.getUserId();
    }
}
