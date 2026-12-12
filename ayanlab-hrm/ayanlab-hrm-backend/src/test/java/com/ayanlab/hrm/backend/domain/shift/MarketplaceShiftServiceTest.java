package com.ayanlab.hrm.backend.domain.shift;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertThrows;
import static org.mockito.ArgumentMatchers.*;
import static org.mockito.Mockito.lenient;
import static org.mockito.Mockito.verify;
import static org.mockito.Mockito.when;

import com.ayanlab.core.cache.CachePort;
import com.ayanlab.core.dto.CoreContext;
import com.ayanlab.core.exception.CoreException;
import com.ayanlab.hrm.backend.config.HrmInfraProperties;
import com.ayanlab.hrm.backend.domain.matching.OfferService;
import com.ayanlab.hrm.backend.domain.matching.ShiftEligibility;
import com.ayanlab.hrm.backend.domain.matching.WorkerLocationPreferenceRepository;
import com.ayanlab.hrm.backend.domain.position.JobProfileMatcher;
import com.ayanlab.hrm.backend.domain.position.PositionAccessService;
import com.ayanlab.hrm.backend.domain.position.PositionRequirementRepository;
import com.ayanlab.hrm.backend.domain.position.RequirementStatusChecker;
import com.ayanlab.hrm.backend.domain.review.ReviewItemService;
import com.ayanlab.hrm.backend.infra.HrmDomainEventPublisher;
import com.fasterxml.jackson.databind.ObjectMapper;
import java.time.Instant;
import java.util.List;
import java.util.Optional;
import java.util.UUID;
import org.mockito.ArgumentMatchers;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.extension.ExtendWith;
import org.mockito.Mock;
import org.mockito.junit.jupiter.MockitoExtension;

@ExtendWith(MockitoExtension.class)
class MarketplaceShiftServiceTest {

    @Mock
    MarketplaceShiftRepository shifts;
    @Mock
    MarketplaceBookingRepository bookings;
    @Mock
    PositionAccessService positionAccess;
    @Mock
    PositionRequirementRepository requirements;
    @Mock
    RequirementStatusChecker requirementChecker;
    @Mock
    ReviewItemService reviewItems;
    @Mock
    HrmDomainEventPublisher events;
    @Mock
    ShiftListCache listCache;
    @Mock
    CachePort cache;

    MarketplaceShiftService service;
    HrmInfraProperties props = new HrmInfraProperties();

    @Mock
    JobProfileMatcher jobProfiles;
    @Mock
    ShiftEligibility eligibility;
    @Mock
    WorkerLocationPreferenceRepository prefs;
    @Mock
    OfferService offers;

    @BeforeEach
    void setUp() {
        // Default: profile satisfies the job definition and location/time. Tests override when needed.
        lenient().when(jobProfiles.allowsPosition(any(), ArgumentMatchers.<UUID>any())).thenReturn(true);
        service = new MarketplaceShiftService(
                shifts,
                bookings,
                positionAccess,
                requirements,
                requirementChecker,
                jobProfiles,
                eligibility,
                prefs,
                offers,
                reviewItems,
                events,
                listCache,
                cache,
                props,
                new ObjectMapper());
    }

    @Test
    void bookAutoMatchingCreatesBooked() {
        UUID shiftId = UUID.randomUUID();
        UUID workerId = UUID.randomUUID();
        MarketplaceShift shift = new MarketplaceShift();
        shift.setId(shiftId);
        shift.setStatus("published");
        shift.setHiringMode("auto_matching");
        shift.setCapacity(2);
        shift.setRequiresApproval(false);
        shift.setStartsAt(Instant.now().plusSeconds(3600));
        shift.setEndsAt(Instant.now().plusSeconds(7200));

        when(shifts.findById(shiftId)).thenReturn(Optional.of(shift));
        when(bookings.countByShiftIdAndStatusIn(eq(shiftId), anyList())).thenReturn(0L);
        when(bookings.findOverlapping(eq(workerId), any(), any())).thenReturn(List.of());
        when(bookings.findByShiftIdAndWorkerId(shiftId, workerId)).thenReturn(Optional.empty());
        when(bookings.save(any())).thenAnswer(inv -> {
            MarketplaceBooking b = inv.getArgument(0);
            if (b.getId() == null) {
                b.setId(UUID.randomUUID());
            }
            return b;
        });

        CoreContext ctx = CoreContext.builder().userId(workerId).build();
        MarketplaceBooking booking = service.book(shiftId, ctx);
        assertEquals("booked", booking.getStatus());
        verify(events).publish(eq("booking.created"), any(), any(), any(), any());
    }

    @Test
    void bookFailsWhenHiringStopped() {
        UUID shiftId = UUID.randomUUID();
        MarketplaceShift shift = new MarketplaceShift();
        shift.setId(shiftId);
        shift.setStatus("published");
        shift.setStopHiring(true);
        when(shifts.findById(shiftId)).thenReturn(Optional.of(shift));

        CoreContext ctx = CoreContext.builder().userId(UUID.randomUUID()).build();
        CoreException ex = assertThrows(CoreException.class, () -> service.book(shiftId, ctx));
        assertEquals("HIRING_STOPPED", ex.getCode());
    }

    @Test
    void checkInTooEarly() {
        UUID bookingId = UUID.randomUUID();
        UUID shiftId = UUID.randomUUID();
        MarketplaceBooking booking = new MarketplaceBooking();
        booking.setId(bookingId);
        booking.setShiftId(shiftId);
        booking.setStatus("booked");
        booking.setWorkerId(UUID.randomUUID());

        MarketplaceShift shift = new MarketplaceShift();
        shift.setId(shiftId);
        shift.setStartsAt(Instant.now().plusSeconds(3600));

        when(bookings.findById(bookingId)).thenReturn(Optional.of(booking));
        when(shifts.findById(shiftId)).thenReturn(Optional.of(shift));

        CoreContext ctx = CoreContext.builder().userId(UUID.randomUUID()).build();
        CoreException ex = assertThrows(CoreException.class, () -> service.checkIn(bookingId, ctx));
        assertEquals("TOO_EARLY", ex.getCode());
    }

    @Test
    void checkInInWindow() {
        UUID bookingId = UUID.randomUUID();
        UUID shiftId = UUID.randomUUID();
        MarketplaceBooking booking = new MarketplaceBooking();
        booking.setId(bookingId);
        booking.setShiftId(shiftId);
        booking.setStatus("booked");
        booking.setWorkerId(UUID.randomUUID());

        MarketplaceShift shift = new MarketplaceShift();
        shift.setId(shiftId);
        shift.setStartsAt(Instant.now().plusSeconds(60));

        when(bookings.findById(bookingId)).thenReturn(Optional.of(booking));
        when(shifts.findById(shiftId)).thenReturn(Optional.of(shift));
        when(bookings.save(any())).thenAnswer(inv -> inv.getArgument(0));

        CoreContext ctx = CoreContext.builder().orgId(UUID.randomUUID()).userId(UUID.randomUUID()).build();
        MarketplaceBooking result = service.checkIn(bookingId, ctx);
        assertEquals("checked_in", result.getStatus());
    }

    @Test
    void completeAfterCheckInPublishesEvent() {
        UUID bookingId = UUID.randomUUID();
        UUID shiftId = UUID.randomUUID();
        UUID workerId = UUID.randomUUID();
        MarketplaceBooking booking = new MarketplaceBooking();
        booking.setId(bookingId);
        booking.setShiftId(shiftId);
        booking.setWorkerId(workerId);
        booking.setStatus("checked_in");

        when(bookings.findById(bookingId)).thenReturn(Optional.of(booking));
        when(bookings.save(any())).thenAnswer(inv -> inv.getArgument(0));

        CoreContext ctx = CoreContext.builder().orgId(UUID.randomUUID()).userId(UUID.randomUUID()).build();
        MarketplaceBooking result = service.complete(bookingId, ctx);
        assertEquals("completed", result.getStatus());
        verify(events).publish(eq("booking.completed"), any(), any(), any(), any());
    }
}
