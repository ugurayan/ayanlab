package com.ayanlab.hrm.backend.domain.identity;

import com.ayanlab.core.dto.CoreContext;
import com.ayanlab.core.exception.BadRequestException;
import com.ayanlab.hrm.backend.domain.shift.MarketplaceShiftService;
import com.ayanlab.hrm.backend.infra.HrmDomainEventPublisher;
import java.time.Instant;
import java.util.Map;
import java.util.UUID;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

@Service
@RequiredArgsConstructor
public class AccountDeletionService {

    private final DeletionRequestRepository repo;
    private final MarketplaceShiftService shifts;
    private final HrmDomainEventPublisher events;

    @Transactional
    public DeletionRequestEntity requestDeletion(CoreContext ctx) {
        UUID userId = requireUser(ctx);
        DeletionRequestEntity req = new DeletionRequestEntity();
        req.setUserId(userId);
        req.setStatus("pending");
        req.setRequestedAt(Instant.now());
        repo.save(req);

        shifts.cancelOpenBookingsForDeletion(userId, ctx);

        events.publish(
                "account.deletion_requested",
                ctx.getOrgId(),
                ctx.getCorrelationId() == null ? null : ctx.getCorrelationId().toString(),
                req.getId().toString(),
                Map.of("userId", userId.toString(), "requestId", req.getId().toString()));
        return req;
    }

    private static UUID requireUser(CoreContext ctx) {
        if (ctx == null || ctx.getUserId() == null) {
            throw new BadRequestException("authenticated user required");
        }
        return ctx.getUserId();
    }
}
