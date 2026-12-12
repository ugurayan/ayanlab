package com.ayanlab.hrm.backend.domain.employer;

import com.ayanlab.core.dto.CoreContext;
import com.ayanlab.core.exception.BadRequestException;
import com.ayanlab.hrm.backend.domain.demo.DemoIds;
import com.ayanlab.hrm.backend.infra.HrmDomainEventPublisher;
import java.util.List;
import java.util.Map;
import java.util.UUID;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

@Service
@RequiredArgsConstructor
public class FavoriteWorkerService {

    private final FavoriteWorkerRepository favorites;
    private final HrmDomainEventPublisher events;

    @Transactional(readOnly = true)
    public List<FavoriteWorkerEntity> listEligible(CoreContext ctx) {
        UUID employerId = ctx != null && ctx.getOrgId() != null ? ctx.getOrgId() : DemoIds.EMPLOYER_ORG;
        List<FavoriteWorkerEntity> mine = favorites.findByEmployerIdAndEligibleTrue(employerId);
        if (!mine.isEmpty()) {
            return mine;
        }
        // Demo fallback until org UUID matches platform seed org.
        return favorites.findByEmployerIdAndEligibleTrue(DemoIds.EMPLOYER_ORG);
    }

    @Transactional
    public FavoriteWorkerEntity upsert(
            UUID workerId, String role, Double rating, boolean eligible, CoreContext ctx) {
        UUID employerId = requireOrg(ctx);
        FavoriteWorkerEntity row = favorites
                .findByEmployerIdAndWorkerId(employerId, workerId)
                .orElseGet(FavoriteWorkerEntity::new);
        row.setEmployerId(employerId);
        row.setWorkerId(workerId);
        row.setRole(role);
        row.setRating(rating);
        row.setEligible(eligible);
        return favorites.save(row);
    }

    @Transactional
    public FavoriteWorkerEntity invite(UUID workerId, CoreContext ctx) {
        UUID employerId = requireOrg(ctx);
        FavoriteWorkerEntity row = favorites
                .findByEmployerIdAndWorkerId(employerId, workerId)
                .orElseThrow(() -> new BadRequestException("favorite not found"));
        if (!row.isEligible()) {
            throw new BadRequestException("worker not eligible");
        }
        row.setInvited(true);
        favorites.save(row);
        events.publish(
                "favorite.invited",
                employerId,
                ctx.getCorrelationId() == null ? null : ctx.getCorrelationId().toString(),
                row.getId().toString(),
                Map.of("workerId", workerId.toString(), "employerId", employerId.toString()));
        return row;
    }

    private static UUID requireOrg(CoreContext ctx) {
        if (ctx == null || ctx.getOrgId() == null) {
            throw new BadRequestException("organization context required");
        }
        return ctx.getOrgId();
    }
}
