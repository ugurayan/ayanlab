package com.ayanlab.hrm.backend.domain.matching;

import com.ayanlab.core.exception.BadRequestException;
import com.ayanlab.core.exception.ConflictException;
import com.ayanlab.core.exception.ForbiddenException;
import com.ayanlab.hrm.backend.domain.matching.MatchingRules.Candidate;
import com.ayanlab.hrm.backend.domain.shift.MarketplaceBooking;
import com.ayanlab.hrm.backend.domain.shift.MarketplaceBookingRepository;
import com.ayanlab.hrm.backend.domain.shift.MarketplaceShift;
import com.ayanlab.hrm.backend.domain.shift.MarketplaceShiftRepository;
import com.ayanlab.hrm.backend.domain.shift.ShiftListCache;
import com.ayanlab.hrm.backend.infra.HrmDomainEventPublisher;
import java.time.Instant;
import java.util.HashMap;
import java.util.HashSet;
import java.util.List;
import java.util.Map;
import java.util.Set;
import java.util.UUID;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

/**
 * Auto-acceptance cascade for shifts with {@code hiringMode = auto_matching}.
 *
 * <p>Round r sends {@link MatchingRules#roundSize(int)} new offers (1, 2, 4 …). Each offer lives
 * {@link MatchingRules#OFFER_TTL}. A new round starts only when nothing is outstanding and the
 * shift still has open capacity. The first worker to accept gets the booking; the rest are
 * marked {@code lost} and notified.
 */
@Slf4j
@Service
@RequiredArgsConstructor
public class OfferService {

    private static final Set<String> ACTIVE_BOOKING = Set.of("booked", "pending_employer", "checked_in");

    private final MarketplaceShiftRepository shifts;
    private final MarketplaceBookingRepository bookings;
    private final ShiftOfferRepository offers;
    private final CandidateRanker candidates;
    private final HrmDomainEventPublisher events;
    private final ShiftListCache listCache;

    /** Called when a shift is published. */
    @Transactional
    public void startCascade(UUID shiftId) {
        advance(shiftId);
    }

    /** Sends the next round if the shift is open and nothing is outstanding. */
    @Transactional
    public void advance(UUID shiftId) {
        MarketplaceShift shift = shifts.findByIdForUpdate(shiftId).orElse(null);
        if (shift == null
                || !"published".equals(shift.getStatus())
                || shift.isStopHiring()
                || !"auto_matching".equals(shift.getHiringMode())) {
            return;
        }
        Instant now = Instant.now();
        List<ShiftOffer> all = offers.findByShiftId(shiftId);
        if (all.stream().anyMatch(o -> o.isOutstanding(now))) {
            return; // wait for answers or expiry
        }
        long taken = bookings.countByShiftIdAndStatusIn(shiftId, List.copyOf(ACTIVE_BOOKING));
        if (taken >= shift.getCapacity()) {
            return;
        }
        int round = all.stream().mapToInt(ShiftOffer::getRound).max().orElse(0) + 1;
        Set<UUID> alreadyOffered = new HashSet<>();
        all.forEach(o -> alreadyOffered.add(o.getWorkerId()));

        List<Candidate> pool = candidates.eligibleFor(shift).stream()
                .filter(c -> !alreadyOffered.contains(c.workerId()))
                .limit(MatchingRules.roundSize(round))
                .toList();
        if (pool.isEmpty()) {
            log.info("No eligible candidates left for shift {} (round {})", shiftId, round);
            return;
        }
        Instant expires = now.plus(MatchingRules.OFFER_TTL);
        for (Candidate c : pool) {
            ShiftOffer offer = new ShiftOffer();
            offer.setShiftId(shiftId);
            offer.setWorkerId(c.workerId());
            offer.setRound(round);
            offer.setStatus(ShiftOffer.OFFERED);
            offer.setOfferedAt(now);
            offer.setExpiresAt(expires);
            offers.save(offer);
            publish("offer.created", shift, c.workerId(), Map.of("offerId", offer.getId().toString(),
                    "expiresAt", expires.toString()));
        }
        log.info("Shift {} round {} offered to {} worker(s)", shiftId, round, pool.size());
    }

    @Transactional
    public ShiftOffer accept(UUID offerId, UUID workerId) {
        ShiftOffer offer = ownedOffer(offerId, workerId);
        MarketplaceShift shift = shifts.findByIdForUpdate(offer.getShiftId())
                .orElseThrow(() -> new BadRequestException("shift not found"));
        Instant now = Instant.now();
        if (!ShiftOffer.OFFERED.equals(offer.getStatus())) {
            throw new ConflictException("OFFER_NOT_OPEN");
        }
        if (!offer.isOutstanding(now)) {
            throw new ConflictException("OFFER_EXPIRED"); // scheduler marks it expired
        }
        long taken = bookings.countByShiftIdAndStatusIn(shift.getId(), List.copyOf(ACTIVE_BOOKING));
        if (taken >= shift.getCapacity()) {
            throw new ConflictException("SHIFT_FULL");
        }
        if (shift.getStartsAt() != null
                && shift.getEndsAt() != null
                && !bookings.findOverlapping(workerId, shift.getStartsAt(), shift.getEndsAt()).isEmpty()) {
            throw new ConflictException("SCHEDULE_CONFLICT");
        }

        MarketplaceBooking booking = new MarketplaceBooking();
        booking.setShiftId(shift.getId());
        booking.setWorkerId(workerId);
        booking.setStatus("booked");
        bookings.save(booking);

        offer.setStatus(ShiftOffer.ACCEPTED);
        offer.setRespondedAt(now);
        offers.save(offer);

        if (taken + 1 >= shift.getCapacity()) {
            shift.setStatus("filled");
            shifts.save(shift);
            for (ShiftOffer other : offers.findByShiftIdAndStatus(shift.getId(), ShiftOffer.OFFERED)) {
                if (other.getId().equals(offer.getId())) {
                    continue;
                }
                other.setStatus(ShiftOffer.LOST);
                other.setRespondedAt(now);
                offers.save(other);
                publish("offer.lost", shift, other.getWorkerId(), Map.of("offerId", other.getId().toString()));
            }
        }
        listCache.invalidateAll();

        Map<String, Object> payload = new HashMap<>();
        payload.put("bookingId", booking.getId().toString());
        payload.put("shiftId", shift.getId().toString());
        payload.put("workerId", workerId.toString());
        payload.put("status", booking.getStatus());
        events.publish("booking.created", shift.getEmployerId(), null, booking.getId().toString(), payload);
        return offer;
    }

    @Transactional
    public ShiftOffer decline(UUID offerId, UUID workerId) {
        ShiftOffer offer = ownedOffer(offerId, workerId);
        if (!ShiftOffer.OFFERED.equals(offer.getStatus())) {
            throw new ConflictException("OFFER_NOT_OPEN");
        }
        offer.setStatus(ShiftOffer.DECLINED);
        offer.setRespondedAt(Instant.now());
        offers.save(offer);
        advance(offer.getShiftId());
        return offer;
    }

    /**
     * Scheduler entry: expires due offers, then advances every open auto-matching shift.
     * Advancing all of them (not only those with expired offers) also refills capacity freed by
     * cancellations. {@link #advance} is idempotent and returns early when offers are outstanding.
     */
    @Transactional
    public void expireDue() {
        Instant now = Instant.now();
        for (ShiftOffer o : offers.findByStatusAndExpiresAtBefore(ShiftOffer.OFFERED, now)) {
            o.setStatus(ShiftOffer.EXPIRED);
            offers.save(o);
        }
        shifts.findAllPublished().stream()
                .filter(s -> "auto_matching".equals(s.getHiringMode()))
                .map(MarketplaceShift::getId)
                .forEach(this::advance);
    }

    @Transactional(readOnly = true)
    public List<ShiftOffer> mine(UUID workerId) {
        return offers.findByWorkerIdOrderByOfferedAtDesc(workerId);
    }

    private ShiftOffer ownedOffer(UUID offerId, UUID workerId) {
        ShiftOffer offer = offers.findById(offerId).orElseThrow(() -> new BadRequestException("offer not found"));
        if (!offer.getWorkerId().equals(workerId)) {
            throw new ForbiddenException("Offer belongs to another worker");
        }
        return offer;
    }

    private void publish(String type, MarketplaceShift shift, UUID workerId, Map<String, String> extra) {
        Map<String, Object> payload = new HashMap<>(extra);
        payload.put("shiftId", shift.getId().toString());
        payload.put("workerId", workerId.toString());
        events.publish(type, shift.getEmployerId(), null, shift.getId().toString(), payload);
    }
}
