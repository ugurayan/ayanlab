package com.ayanlab.hrm.backend.domain.review;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.mockito.ArgumentMatchers.*;
import static org.mockito.Mockito.verify;
import static org.mockito.Mockito.when;

import com.ayanlab.core.dto.CoreContext;
import com.ayanlab.hrm.backend.infra.HrmDomainEventPublisher;
import java.util.Optional;
import java.util.UUID;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.extension.ExtendWith;
import org.mockito.Mock;
import org.mockito.junit.jupiter.MockitoExtension;

@ExtendWith(MockitoExtension.class)
class ReviewItemServiceTest {

    @Mock
    ReviewItemRepository items;
    @Mock
    ReviewDecisionRepository decisions;
    @Mock
    HrmDomainEventPublisher events;
    @Mock
    ReviewSideEffects sideEffects;

    ReviewItemService service;

    @BeforeEach
    void setUp() {
        service = new ReviewItemService(items, decisions, events, sideEffects);
    }

    @Test
    void enqueuePublishesCreated() {
        when(items.save(any())).thenAnswer(inv -> {
            ReviewItemEntity e = inv.getArgument(0);
            if (e.getId() == null) {
                e.setId(UUID.randomUUID());
            }
            return e;
        });
        CoreContext ctx = CoreContext.builder().userId(UUID.randomUUID()).build();
        ReviewItemEntity item = service.enqueue("attire_photo", ctx.getUserId(), "key", UUID.randomUUID(), ctx);
        assertEquals("queued", item.getStatus());
        verify(events).publish(eq("review.item.created"), any(), any(), any(), any());
    }

    @Test
    void decidePublishesAndSideEffects() {
        UUID id = UUID.randomUUID();
        ReviewItemEntity current = new ReviewItemEntity();
        current.setId(id);
        current.setItemType("attire_photo");
        current.setStatus("in_review");
        current.setSubjectUserId(UUID.randomUUID());
        when(items.findById(id)).thenReturn(Optional.of(current));
        when(items.save(any())).thenAnswer(inv -> inv.getArgument(0));
        when(decisions.save(any())).thenAnswer(inv -> inv.getArgument(0));

        CoreContext ctx = CoreContext.builder().userId(UUID.randomUUID()).build();
        ReviewItemEntity updated = service.decide(id, "approve", "OK", null, ctx.getUserId(), ctx);
        assertEquals("approved", updated.getStatus());
        verify(events).publish(eq("review.decided"), any(), any(), any(), any());
        verify(sideEffects).afterDecision(any(), eq("approve"));
    }
}
