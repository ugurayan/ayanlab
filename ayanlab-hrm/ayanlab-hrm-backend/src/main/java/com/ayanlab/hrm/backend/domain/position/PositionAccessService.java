package com.ayanlab.hrm.backend.domain.position;

import com.ayanlab.core.dto.CoreContext;
import com.ayanlab.core.exception.BadRequestException;
import com.ayanlab.core.exception.CoreException;
import com.ayanlab.hrm.backend.domain.review.ReviewItemService;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.UUID;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

@Service
@RequiredArgsConstructor
public class PositionAccessService {

    private final MarketplacePositionRepository positions;
    private final PositionRequirementRepository requirements;
    private final WorkerPositionAccessRepository accessRepo;
    private final ReviewItemService reviewItems;
    private final RequirementStatusChecker requirementChecker;
    private final JobProfileMatcher jobProfiles;

    @Transactional
    public WorkerPositionAccess apply(UUID positionId, CoreContext ctx) {
        UUID workerId = requireUser(ctx);
        MarketplacePosition position = positions
                .findById(positionId)
                .orElseThrow(() -> new BadRequestException("position not found"));
        // Stage 1: job profile must satisfy the position's job definition.
        if (!jobProfiles.allowsPosition(ctx.getProfileId(), position)) {
            throw new CoreException("JOB_PROFILE_MISMATCH", "Position does not match your job profile");
        }

        WorkerPositionAccess access = accessRepo
                .findByWorkerIdAndPositionId(workerId, positionId)
                .orElseGet(() -> {
                    WorkerPositionAccess a = new WorkerPositionAccess();
                    a.setWorkerId(workerId);
                    a.setPositionId(positionId);
                    a.setState("available");
                    return a;
                });

        if ("eligible".equals(access.getState()) || "in_review".equals(access.getState())) {
            return access;
        }

        access.setState("applied");
        access.setReasonCode(null);
        accessRepo.save(access);

        List<PositionRequirement> reqs = requirements.findByPositionId(positionId);
        List<Map<String, Object>> missing = requirementChecker.missingSteps(workerId, reqs);
        if (!missing.isEmpty()) {
            access.setState("needs_more_info");
            access.setReasonCode("REQUIREMENTS_INCOMPLETE");
            return accessRepo.save(access);
        }

        access.setState("in_review");
        accessRepo.save(access);
        reviewItems.enqueue("position_application", workerId, null, access.getId(), ctx);
        return access;
    }

    @Transactional(readOnly = true)
    public Map<String, Object> myAccess(CoreContext ctx) {
        UUID workerId = requireUser(ctx);
        List<WorkerPositionAccess> rows = accessRepo.findByWorkerId(workerId);
        Map<String, Long> counts = new HashMap<>();
        for (String s : List.of(
                "available", "applied", "in_review", "eligible", "not_eligible", "needs_more_info")) {
            counts.put(s, rows.stream().filter(r -> s.equals(r.getState())).count());
        }
        // also count positions never touched as available
        long totalPositions = positions.findByActiveTrue().size();
        long touched = rows.size();
        counts.put("available", Math.max(0, totalPositions - touched)
                + counts.getOrDefault("available", 0L));

        Map<String, Object> out = new HashMap<>();
        out.put("counts", counts);
        out.put("items", rows);
        return out;
    }

    @Transactional(readOnly = true)
    public List<Map<String, Object>> requirementsFor(UUID positionId, CoreContext ctx) {
        UUID workerId = requireUser(ctx);
        List<PositionRequirement> reqs = requirements.findByPositionId(positionId);
        return requirementChecker.missingSteps(workerId, reqs);
    }

    @Transactional
    public void onReviewDecided(UUID accessId, String decision) {
        accessRepo.findById(accessId).ifPresent(access -> {
            if ("approve".equals(decision)) {
                access.setState("eligible");
                access.setReasonCode(null);
            } else if ("reject".equals(decision)) {
                access.setState("not_eligible");
                access.setReasonCode("REVIEW_REJECTED");
            } else if ("request_info".equals(decision)) {
                access.setState("needs_more_info");
                access.setReasonCode("NEEDS_MORE_INFO");
            }
            accessRepo.save(access);
        });
    }

    @Transactional
    public void reevaluateAfterCredential(UUID workerId, UUID positionId, CoreContext ctx) {
        accessRepo.findByWorkerIdAndPositionId(workerId, positionId).ifPresent(access -> {
            if (!"needs_more_info".equals(access.getState()) && !"applied".equals(access.getState())) {
                return;
            }
            List<PositionRequirement> reqs = requirements.findByPositionId(positionId);
            if (requirementChecker.missingSteps(workerId, reqs).isEmpty()) {
                access.setState("in_review");
                access.setReasonCode(null);
                accessRepo.save(access);
                reviewItems.enqueue("position_application", workerId, null, access.getId(), ctx);
            }
        });
    }

    public boolean isEligible(UUID workerId, UUID positionId) {
        return accessRepo
                .findByWorkerIdAndPositionId(workerId, positionId)
                .map(a -> "eligible".equals(a.getState()))
                .orElse(false);
    }

    private static UUID requireUser(CoreContext ctx) {
        if (ctx == null || ctx.getUserId() == null) {
            throw new BadRequestException("authenticated user required");
        }
        return ctx.getUserId();
    }
}
