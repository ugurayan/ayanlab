package com.ayanlab.hrm.backend.domain.matching;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertThrows;
import static org.mockito.ArgumentMatchers.any;
import static org.mockito.ArgumentMatchers.eq;
import static org.mockito.Mockito.never;
import static org.mockito.Mockito.times;
import static org.mockito.Mockito.verify;
import static org.mockito.Mockito.when;

import com.ayanlab.core.exception.ConflictException;
import com.ayanlab.hrm.backend.domain.matching.MatchingRules.Candidate;
import com.ayanlab.hrm.backend.domain.shift.MarketplaceBooking;
import com.ayanlab.hrm.backend.domain.shift.MarketplaceBookingRepository;
import com.ayanlab.hrm.backend.domain.shift.MarketplaceShift;
import com.ayanlab.hrm.backend.domain.shift.MarketplaceShiftRepository;
import com.ayanlab.hrm.backend.domain.shift.ShiftListCache;
import com.ayanlab.hrm.backend.infra.HrmDomainEventPublisher;
import java.time.Instant;
import java.util.List;
import java.util.Optional;
import java.util.UUID;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.extension.ExtendWith;
import org.mockito.Mock;
import org.mockito.junit.jupiter.MockitoExtension;

@ExtendWith(MockitoExtension.class)
class OfferServiceTest {

    @Mock
    MarketplaceShiftRepository shifts;
    @Mock
    MarketplaceBookingRepository bookings;
    @Mock
    ShiftOfferRepository offers;
    @Mock
    CandidateRanker candidates;
    @Mock
    HrmDomainEventPublisher events;
    @Mock
    ShiftListCache listCache;

    OfferService service;

    private void wire() {
        service = new OfferService(shifts, bookings, offers, candidates, events, listCache);
        // Assign ids the way @PrePersist would, so payloads can read them.
        org.mockito.Mockito.lenient().when(offers.save(any(ShiftOffer.class))).thenAnswer(inv -> {
            ShiftOffer o = inv.getArgument(0);
            if (o.getId() == null) {
                o.setId(UUID.randomUUID());
            }
            return o;
        });
        org.mockito.Mockito.lenient().when(bookings.save(any(MarketplaceBooking.class))).thenAnswer(inv -> {
            MarketplaceBooking b = inv.getArgument(0);
            if (b.getId() == null) {
                b.setId(UUID.randomUUID());
            }
            return b;
        });
    }

    private static MarketplaceShift openShift(int capacity) {
        MarketplaceShift s = new MarketplaceShift();
        s.setId(UUID.randomUUID());
        s.setEmployerId(UUID.randomUUID());
        s.setStatus("published");
        s.setHiringMode("auto_matching");
        s.setCapacity(capacity);
        s.setStopHiring(false);
        return s;
    }

    private static List<Candidate> three() {
        return List.of(
                new Candidate(UUID.randomUUID(), UUID.randomUUID(), 0, 0, 1),
                new Candidate(UUID.randomUUID(), UUID.randomUUID(), 0, 0, 2),
                new Candidate(UUID.randomUUID(), UUID.randomUUID(), 0, 0, 3));
    }

    @Test
    void firstRoundOffersOneWorker() {
        wire();
        MarketplaceShift shift = openShift(1);
        when(shifts.findByIdForUpdate(shift.getId())).thenReturn(Optional.of(shift));
        when(offers.findByShiftId(shift.getId())).thenReturn(List.of());
        when(bookings.countByShiftIdAndStatusIn(eq(shift.getId()), any())).thenReturn(0L);
        when(candidates.eligibleFor(shift)).thenReturn(three());

        service.startCascade(shift.getId());

        verify(offers, times(1)).save(any(ShiftOffer.class));
        verify(events, times(1)).publish(eq("offer.created"), any(), any(), any(), any());
    }

    @Test
    void nextRoundOffersTwoAfterRoundOneExpired() {
        wire();
        MarketplaceShift shift = openShift(1);
        ShiftOffer round1 = new ShiftOffer();
        round1.setShiftId(shift.getId());
        round1.setWorkerId(UUID.randomUUID());
        round1.setRound(1);
        round1.setStatus(ShiftOffer.EXPIRED);
        round1.setExpiresAt(Instant.now().minusSeconds(60));
        when(shifts.findByIdForUpdate(shift.getId())).thenReturn(Optional.of(shift));
        when(offers.findByShiftId(shift.getId())).thenReturn(List.of(round1));
        when(bookings.countByShiftIdAndStatusIn(eq(shift.getId()), any())).thenReturn(0L);
        when(candidates.eligibleFor(shift)).thenReturn(three());

        service.startCascade(shift.getId());

        // Round 2 = 2 new workers (the expired worker is not re-offered).
        verify(offers, times(2)).save(any(ShiftOffer.class));
    }

    @Test
    void waitsWhileAnOfferIsStillOutstanding() {
        wire();
        MarketplaceShift shift = openShift(1);
        ShiftOffer open = new ShiftOffer();
        open.setShiftId(shift.getId());
        open.setWorkerId(UUID.randomUUID());
        open.setRound(1);
        open.setStatus(ShiftOffer.OFFERED);
        open.setExpiresAt(Instant.now().plusSeconds(300));
        when(shifts.findByIdForUpdate(shift.getId())).thenReturn(Optional.of(shift));
        when(offers.findByShiftId(shift.getId())).thenReturn(List.of(open));

        service.startCascade(shift.getId());

        verify(candidates, never()).eligibleFor(any());
        verify(offers, never()).save(any(ShiftOffer.class));
    }

    @Test
    void acceptAfterExpiryIsRejected() {
        wire();
        MarketplaceShift shift = openShift(1);
        ShiftOffer expired = new ShiftOffer();
        expired.setId(UUID.randomUUID());
        expired.setShiftId(shift.getId());
        UUID workerId = UUID.randomUUID();
        expired.setWorkerId(workerId);
        expired.setRound(1);
        expired.setStatus(ShiftOffer.OFFERED);
        expired.setExpiresAt(Instant.now().minusSeconds(1));
        when(offers.findById(expired.getId())).thenReturn(Optional.of(expired));
        when(shifts.findByIdForUpdate(shift.getId())).thenReturn(Optional.of(shift));

        assertThrows(ConflictException.class, () -> service.accept(expired.getId(), workerId));
    }

    @Test
    void firstAcceptWinsAndFillsShift() {
        wire();
        MarketplaceShift shift = openShift(1);
        UUID workerId = UUID.randomUUID();
        ShiftOffer offer = new ShiftOffer();
        offer.setId(UUID.randomUUID());
        offer.setShiftId(shift.getId());
        offer.setWorkerId(workerId);
        offer.setRound(1);
        offer.setStatus(ShiftOffer.OFFERED);
        offer.setExpiresAt(Instant.now().plusSeconds(300));
        when(offers.findById(offer.getId())).thenReturn(Optional.of(offer));
        when(shifts.findByIdForUpdate(shift.getId())).thenReturn(Optional.of(shift));
        when(bookings.countByShiftIdAndStatusIn(eq(shift.getId()), any())).thenReturn(0L);
        when(offers.findByShiftIdAndStatus(shift.getId(), ShiftOffer.OFFERED)).thenReturn(List.of());

        ShiftOffer accepted = service.accept(offer.getId(), workerId);

        assertEquals(ShiftOffer.ACCEPTED, accepted.getStatus());
        verify(bookings).save(any(MarketplaceBooking.class));
        assertEquals("filled", shift.getStatus());
        verify(events).publish(eq("booking.created"), any(), any(), any(), any());
    }

    @Test
    void otherWorkerCannotAcceptOffer() {
        wire();
        ShiftOffer offer = new ShiftOffer();
        offer.setId(UUID.randomUUID());
        offer.setWorkerId(UUID.randomUUID());
        when(offers.findById(offer.getId())).thenReturn(Optional.of(offer));

        assertThrows(
                com.ayanlab.core.exception.ForbiddenException.class,
                () -> service.accept(offer.getId(), UUID.randomUUID()));
        verify(bookings, never()).save(any(MarketplaceBooking.class));
    }
}
