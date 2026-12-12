package com.ayanlab.hrm.backend.domain.position;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.mockito.ArgumentMatchers.*;
import static org.mockito.Mockito.verify;
import static org.mockito.Mockito.when;

import com.ayanlab.core.dto.CoreContext;
import com.ayanlab.hrm.backend.domain.review.ReviewItemEntity;
import com.ayanlab.hrm.backend.domain.review.ReviewItemService;
import java.util.List;
import java.util.Optional;
import java.util.UUID;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.extension.ExtendWith;
import org.mockito.Mock;
import org.mockito.junit.jupiter.MockitoExtension;

@ExtendWith(MockitoExtension.class)
class PositionAccessServiceTest {

    @Mock
    MarketplacePositionRepository positions;
    @Mock
    PositionRequirementRepository requirements;
    @Mock
    WorkerPositionAccessRepository accessRepo;
    @Mock
    ReviewItemService reviewItems;
    @Mock
    RequirementStatusChecker requirementChecker;
    @Mock
    JobProfileMatcher jobProfiles;

    PositionAccessService service;

    @BeforeEach
    void setUp() {
        service = new PositionAccessService(
                positions, requirements, accessRepo, reviewItems, requirementChecker, jobProfiles);
    }

    @Test
    void applyEnqueuesReviewWhenRequirementsMet() {
        UUID positionId = UUID.randomUUID();
        UUID workerId = UUID.randomUUID();
        MarketplacePosition pos = new MarketplacePosition();
        pos.setId(positionId);
        when(positions.findById(positionId)).thenReturn(Optional.of(pos));
        when(jobProfiles.allowsPosition(isNull(), any(MarketplacePosition.class))).thenReturn(true);
        when(accessRepo.findByWorkerIdAndPositionId(workerId, positionId)).thenReturn(Optional.empty());
        when(accessRepo.save(any())).thenAnswer(inv -> {
            WorkerPositionAccess a = inv.getArgument(0);
            if (a.getId() == null) {
                a.setId(UUID.randomUUID());
            }
            return a;
        });
        when(requirements.findByPositionId(positionId)).thenReturn(List.of());
        when(requirementChecker.missingSteps(eq(workerId), anyList())).thenReturn(List.of());
        when(reviewItems.enqueue(any(), any(), any(), any(), any())).thenReturn(new ReviewItemEntity());

        CoreContext ctx = CoreContext.builder().userId(workerId).build();
        WorkerPositionAccess access = service.apply(positionId, ctx);
        assertEquals("in_review", access.getState());
        verify(reviewItems).enqueue(eq("position_application"), eq(workerId), isNull(), any(), eq(ctx));
    }
}
