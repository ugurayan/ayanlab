package com.ayanlab.hrm.backend.domain.employer;

import com.ayanlab.core.dto.CoreContext;
import com.ayanlab.core.exception.BadRequestException;
import com.ayanlab.hrm.backend.domain.review.ReviewItemEntity;
import com.ayanlab.hrm.backend.domain.review.ReviewItemService;
import java.util.List;
import java.util.UUID;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

@Service
@RequiredArgsConstructor
public class EmployerVerificationService {

    private final EmployerVerificationRepository repo;
    private final ReviewItemService reviewItems;

    @Transactional
    public EmployerVerificationEntity submit(
            String companyName, String taxId, String contactEmail, String documentKey, CoreContext ctx) {
        if (companyName == null || companyName.isBlank()) {
            throw new BadRequestException("companyName required");
        }
        EmployerVerificationEntity row = new EmployerVerificationEntity();
        row.setCompanyName(companyName);
        row.setTaxId(taxId);
        row.setContactEmail(contactEmail);
        row.setDocumentKey(documentKey);
        row.setOrgId(ctx == null ? null : ctx.getOrgId());
        row.setSubmittedBy(ctx == null ? null : ctx.getUserId());
        row.setStatus("pending");
        repo.save(row);

        ReviewItemEntity item =
                reviewItems.enqueue("employer_org", ctx == null ? null : ctx.getUserId(), documentKey, row.getId(), ctx);
        row.setReviewItemId(item.getId());
        return repo.save(row);
    }

    @Transactional(readOnly = true)
    public List<EmployerVerificationEntity> list(String status) {
        if (status == null || status.isBlank() || "all".equalsIgnoreCase(status)) {
            return repo.findAllByOrderByCreatedAtDesc();
        }
        return repo.findByStatusOrderByCreatedAtDesc(status);
    }

    @Transactional
    public EmployerVerificationEntity markFromReview(UUID id, String status) {
        EmployerVerificationEntity row =
                repo.findById(id).orElseThrow(() -> new BadRequestException("verification not found"));
        row.setStatus(status);
        return repo.save(row);
    }

    @Transactional
    public EmployerVerificationEntity decide(UUID id, String status, String reason, String note, CoreContext ctx) {
        EmployerVerificationEntity row =
                repo.findById(id).orElseThrow(() -> new BadRequestException("verification not found"));
        String normalized = status == null ? "" : status.trim().toLowerCase();
        if (!List.of("approved", "rejected", "needs_info", "in_review", "pending").contains(normalized)) {
            throw new BadRequestException("invalid status");
        }
        row.setStatus(normalized);
        if (row.getReviewItemId() != null && ctx != null && ctx.getUserId() != null) {
            String decision =
                    "approved".equals(normalized)
                            ? "approved"
                            : "rejected".equals(normalized) ? "rejected" : "needs_info";
            if (!"in_review".equals(normalized) && !"pending".equals(normalized)) {
                try {
                    reviewItems.decide(
                            row.getReviewItemId(), decision, reason, note, ctx.getUserId(), ctx);
                } catch (Exception ignored) {
                    // verification row still updated
                }
            } else if ("in_review".equals(normalized)) {
                try {
                    reviewItems.claim(row.getReviewItemId(), ctx.getUserId());
                } catch (Exception ignored) {
                    // ok
                }
            }
        }
        return repo.save(row);
    }
}
