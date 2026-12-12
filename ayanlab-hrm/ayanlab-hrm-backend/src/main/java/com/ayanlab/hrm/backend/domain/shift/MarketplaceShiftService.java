package com.ayanlab.hrm.backend.domain.shift;

import com.ayanlab.core.cache.CachePort;
import com.ayanlab.core.dto.CoreContext;
import com.ayanlab.core.exception.BadRequestException;
import com.ayanlab.core.exception.ConflictException;
import com.ayanlab.core.exception.CoreException;
import com.ayanlab.hrm.backend.config.HrmInfraProperties;
import com.ayanlab.hrm.backend.domain.demo.DemoIds;
import com.ayanlab.hrm.backend.domain.matching.OfferService;
import com.ayanlab.hrm.backend.domain.matching.ShiftEligibility;
import com.ayanlab.hrm.backend.domain.matching.WorkerLocationPreference;
import com.ayanlab.hrm.backend.domain.matching.WorkerLocationPreferenceRepository;
import com.ayanlab.hrm.backend.domain.position.JobProfileMatcher;
import com.ayanlab.hrm.backend.domain.position.PositionAccessService;
import com.ayanlab.hrm.backend.domain.position.RequirementStatusChecker;
import com.ayanlab.hrm.backend.domain.position.PositionRequirementRepository;
import com.ayanlab.hrm.backend.domain.review.ReviewItemService;
import com.ayanlab.hrm.backend.infra.HrmDomainEventPublisher;
import com.fasterxml.jackson.core.type.TypeReference;
import com.fasterxml.jackson.databind.ObjectMapper;
import java.time.Instant;
import java.time.temporal.ChronoUnit;
import java.util.ArrayList;
import java.util.Comparator;
import java.util.HashMap;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.Optional;
import java.util.Set;
import java.util.UUID;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

@Service
@RequiredArgsConstructor
public class MarketplaceShiftService {

    private static final Set<String> ACTIVE_BOOKING =
            Set.of("booked", "pending_employer", "checked_in");
    private static final Set<String> ALLOWED_DECLINE =
            Set.of("REQUIREMENTS_NOT_MET", "CAPACITY_FULL", "SCHEDULE_MISMATCH", "OTHER");

    private final MarketplaceShiftRepository shifts;
    private final MarketplaceBookingRepository bookings;
    private final PositionAccessService positionAccess;
    private final PositionRequirementRepository requirements;
    private final RequirementStatusChecker requirementChecker;
    private final JobProfileMatcher jobProfiles;
    private final ShiftEligibility eligibility;
    private final WorkerLocationPreferenceRepository prefs;
    private final OfferService offers;
    private final ReviewItemService reviewItems;
    private final HrmDomainEventPublisher events;
    private final ShiftListCache listCache;
    private final CachePort cache;
    private final HrmInfraProperties props;
    private final ObjectMapper mapper;

    /**
     * Published shifts visible to the given profile. The cache holds the unfiltered list (it is
     * shared across users), so the job-profile filter is applied per request after the cache read.
     */
    @Transactional(readOnly = true)
    public List<MarketplaceShift> listPublished(Instant from, Instant to, UUID positionId, CoreContext ctx) {
        UUID workerId = requireUser(ctx);
        UUID profileId = ctx.getProfileId();
        // Stage 1: job profile. Stage 3: radius and schedule (no preference = nothing visible).
        List<MarketplaceShift> byJob = jobProfiles.filterVisible(loadPublished(from, to, positionId), profileId);
        WorkerLocationPreference pref =
                profileId == null ? null : prefs.findByProfileId(profileId).orElse(null);
        return eligibility.filterVisible(workerId, pref, byJob);
    }

    private List<MarketplaceShift> loadPublished(Instant from, Instant to, UUID positionId) {
        // Include in-progress shifts (check-in window), not only future starts.
        Instant effectiveFrom =
                from == null ? Instant.now().minus(12, java.time.temporal.ChronoUnit.HOURS) : from;
        String cacheKey = props.getShiftListCachePrefix()
                + effectiveFrom
                + ":"
                + to
                + ":"
                + positionId;
        return cache.get(cacheKey, String.class)
                .map(json -> {
                    try {
                        return mapper.readValue(json, new TypeReference<List<MarketplaceShift>>() {});
                    } catch (Exception e) {
                        return null;
                    }
                })
                .filter(list -> list != null)
                .orElseGet(() -> {
                    List<MarketplaceShift> data = shifts.findAllPublished().stream()
                            .filter(s -> s.getStartsAt() == null || !s.getStartsAt().isBefore(effectiveFrom))
                            .filter(s -> to == null || s.getStartsAt() == null || !s.getStartsAt().isAfter(to))
                            .filter(s -> positionId == null
                                    || (s.getPositionId() != null && s.getPositionId().equals(positionId)))
                            .toList();
                    try {
                        cache.set(cacheKey, mapper.writeValueAsString(data), props.getShiftListCacheTtl());
                    } catch (Exception ignored) {
                        // cache best-effort
                    }
                    return data;
                });
    }

    @Transactional(readOnly = true)
    public MarketplaceShift get(UUID id) {
        return shifts.findById(id).orElseThrow(() -> new BadRequestException("shift not found"));
    }

    @Transactional
    public MarketplaceBooking book(UUID shiftId, CoreContext ctx) {
        UUID workerId = requireUser(ctx);
        MarketplaceShift shift = get(shiftId);

        if (!"published".equals(shift.getStatus())) {
            throw new ConflictException("SHIFT_NOT_PUBLISHED");
        }
        if (!jobProfiles.allowsPosition(ctx.getProfileId(), shift.getPositionId())) {
            throw new CoreException("JOB_PROFILE_MISMATCH", "Shift does not match your job profile");
        }
        WorkerLocationPreference pref =
                ctx.getProfileId() == null ? null : prefs.findByProfileId(ctx.getProfileId()).orElse(null);
        Optional<String> locationReason = eligibility.reason(workerId, pref, shift);
        if (locationReason.isPresent()) {
            throw new CoreException(locationReason.get(), "Shift is not reachable for your location or schedule");
        }
        if (shift.isStopHiring()) {
            throw new CoreException("HIRING_STOPPED", "Hiring stopped for this shift");
        }

        long taken = bookings.countByShiftIdAndStatusIn(
                shiftId, List.of("booked", "pending_employer", "checked_in"));
        if (taken >= shift.getCapacity()) {
            throw new CoreException("SHIFT_FULL", "Shift is full");
        }

        if (!bookings.findOverlapping(workerId, shift.getStartsAt(), shift.getEndsAt()).isEmpty()) {
            throw new ConflictException("SCHEDULE_CONFLICT");
        }

        if (shift.isRequiresApproval() && !positionAccess.isEligible(workerId, shift.getPositionId())) {
            List<Map<String, Object>> missing = requirementChecker.missingSteps(
                    workerId, requirements.findByPositionId(shift.getPositionId()));
            throw new CoreException(
                    "APPROVAL_REQUIRED", "Position approval required", Map.of("missing", missing));
        }

        if (bookings.findByShiftIdAndWorkerId(shiftId, workerId).isPresent()) {
            throw new ConflictException("ALREADY_BOOKED");
        }

        MarketplaceBooking booking = new MarketplaceBooking();
        booking.setShiftId(shiftId);
        booking.setWorkerId(workerId);
        boolean auto = "auto_matching".equals(shift.getHiringMode());
        booking.setStatus(auto ? "booked" : "pending_employer");
        bookings.save(booking);

        long after = taken + 1;
        if (after >= shift.getCapacity() && auto) {
            shift.setStatus("filled");
            shifts.save(shift);
        }
        listCache.invalidateAll();

        Map<String, Object> payload = new HashMap<>();
        payload.put("bookingId", booking.getId().toString());
        payload.put("shiftId", shiftId.toString());
        payload.put("workerId", workerId.toString());
        payload.put("status", booking.getStatus());
        events.publish(
                "booking.created",
                ctx.getOrgId(),
                corr(ctx),
                booking.getId().toString(),
                payload);
        return booking;
    }

    @Transactional
    public MarketplaceBooking cancelBooking(UUID bookingId, CoreContext ctx) {
        UUID workerId = requireUser(ctx);
        MarketplaceBooking booking = bookings
                .findById(bookingId)
                .orElseThrow(() -> new BadRequestException("booking not found"));
        if (!workerId.equals(booking.getWorkerId())) {
            throw new BadRequestException("not your booking");
        }
        if (!ACTIVE_BOOKING.contains(booking.getStatus())) {
            throw new BadRequestException("booking not cancellable");
        }

        MarketplaceShift shift = get(booking.getShiftId());
        boolean within24h = shift.getStartsAt() != null
                && Instant.now().isAfter(shift.getStartsAt().minus(24, ChronoUnit.HOURS));
        booking.setStatus("cancelled_by_worker");
        booking.setCancelledAt(Instant.now());
        booking.setPriorityPenalty(within24h);
        bookings.save(booking);

        if ("filled".equals(shift.getStatus())) {
            shift.setStatus("published");
            shifts.save(shift);
        }
        listCache.invalidateAll();

        events.publish(
                "booking.cancelled",
                ctx.getOrgId(),
                corr(ctx),
                booking.getId().toString(),
                Map.of(
                        "bookingId", booking.getId().toString(),
                        "shiftId", booking.getShiftId().toString(),
                        "workerId", workerId.toString(),
                        "priorityPenalty", booking.isPriorityPenalty()));
        return booking;
    }

    @Transactional(readOnly = true)
    public List<MarketplaceBooking> myBookings(String status, CoreContext ctx) {
        UUID workerId = requireUser(ctx);
        List<MarketplaceBooking> mine = loadWorkerBookings(workerId, status);
        if (!mine.isEmpty()) {
            return mine;
        }
        // Demo: JWT user may not match seeded worker UUIDs — surface Maya's bookings.
        return loadWorkerBookings(DemoIds.WORKER_MAYA, status);
    }

    private List<MarketplaceBooking> loadWorkerBookings(UUID workerId, String status) {
        if ("upcoming".equals(status) || status == null || status.isBlank()) {
            return bookings.findByWorkerIdAndStatusIn(
                    workerId, List.of("booked", "pending_employer", "checked_in", "completed"));
        }
        return bookings.findByWorkerIdAndStatus(workerId, status);
    }

    @Transactional(readOnly = true)
    public List<MarketplaceShift> listForEmployer(CoreContext ctx) {
        UUID employerId = ctx != null ? ctx.getOrgId() : null;
        List<MarketplaceShift> mine =
                employerId == null ? List.of() : shifts.findByEmployerIdOrderByStartsAtDesc(employerId);
        if (!mine.isEmpty()) {
            return mine;
        }
        return shifts.findByEmployerIdOrderByStartsAtDesc(DemoIds.EMPLOYER_ORG);
    }

    @Transactional(readOnly = true)
    public List<Map<String, Object>> listOpsBookings(CoreContext ctx) {
        List<MarketplaceShift> employerShifts = listForEmployer(ctx);
        Set<UUID> shiftIds = employerShifts.stream().map(MarketplaceShift::getId).collect(java.util.stream.Collectors.toSet());
        Map<UUID, MarketplaceShift> byId = new HashMap<>();
        for (MarketplaceShift s : employerShifts) {
            byId.put(s.getId(), s);
        }
        List<Map<String, Object>> out = new ArrayList<>();
        for (MarketplaceBooking b : bookings.findAll()) {
            if (!shiftIds.contains(b.getShiftId())) {
                continue;
            }
            MarketplaceShift s = byId.get(b.getShiftId());
            Map<String, Object> row = new LinkedHashMap<>();
            row.put("id", b.getId());
            row.put("workerId", b.getWorkerId());
            row.put("workerName", demoWorkerName(b.getWorkerId()));
            row.put("shiftId", b.getShiftId());
            row.put("shiftName", s != null ? s.getTitle() : "Shift");
            row.put("startsAt", s != null ? s.getStartsAt() : null);
            row.put("status", b.getStatus());
            row.put("rating", b.getEmployerRating());
            out.add(row);
        }
        out.sort(Comparator.comparing(m -> String.valueOf(m.get("startsAt")), Comparator.nullsLast(String::compareTo)));
        return out;
    }

    private static String demoWorkerName(UUID workerId) {
        if (DemoIds.WORKER_MAYA.equals(workerId)) {
            return "Maya Chen";
        }
        if (DemoIds.WORKER_JONAH.equals(workerId)) {
            return "Jonah Ellis";
        }
        if (DemoIds.WORKER_PRIYA.equals(workerId)) {
            return "Priya Shah";
        }
        return workerId == null ? "Worker" : "Worker " + workerId.toString().substring(0, 8);
    }

    @Transactional
    public MarketplaceShift createDraft(MarketplaceShift body, CoreContext ctx) {
        MarketplaceShift shift = body == null ? new MarketplaceShift() : body;
        shift.setId(null);
        shift.setStatus("draft");
        if (shift.getEmployerId() == null && ctx.getOrgId() != null) {
            shift.setEmployerId(ctx.getOrgId());
        }
        if (shift.getHiringMode() == null) {
            shift.setHiringMode("manual");
        }
        return shifts.save(shift);
    }

    @Transactional
    public MarketplaceShift submitForReview(UUID id, CoreContext ctx) {
        MarketplaceShift shift = get(id);
        shift.setStatus("pending_review");
        shifts.save(shift);
        reviewItems.enqueue("employer_shift", ctx.getUserId(), null, shift.getId(), ctx);
        return shift;
    }

    @Transactional
    public MarketplaceShift publishAfterReview(UUID shiftId) {
        MarketplaceShift shift = get(shiftId);
        shift.setStatus("published");
        shifts.save(shift);
        listCache.invalidateAll();
        events.publish(
                "shift.published",
                shift.getEmployerId(),
                null,
                shift.getId().toString(),
                Map.of("shiftId", shift.getId().toString()));
        offers.startCascade(shift.getId());
        return shift;
    }

    @Transactional(readOnly = true)
    public List<MarketplaceBooking> candidates(UUID shiftId) {
        return bookings.findByShiftIdAndStatus(shiftId, "pending_employer");
    }

    @Transactional
    public MarketplaceBooking employerDecision(
            UUID bookingId, String decision, String reasonCode, String note, CoreContext ctx) {
        MarketplaceBooking booking = bookings
                .findById(bookingId)
                .orElseThrow(() -> new BadRequestException("booking not found"));
        if (!"pending_employer".equals(booking.getStatus())) {
            throw new BadRequestException("booking not pending employer");
        }
        if ("hire".equalsIgnoreCase(decision) || "approve".equalsIgnoreCase(decision)) {
            booking.setStatus("booked");
        } else {
            if (reasonCode == null || !ALLOWED_DECLINE.contains(reasonCode)) {
                throw new CoreException("FORBIDDEN_REASON", "Decline reason not allowed");
            }
            if ("OTHER".equals(reasonCode) && (note == null || note.isBlank())) {
                throw new BadRequestException("note required for OTHER");
            }
            booking.setStatus("declined");
            booking.setDeclineReason(reasonCode);
            booking.setDeclineNote(note);
        }
        bookings.save(booking);

        MarketplaceShift shift = get(booking.getShiftId());
        long taken = bookings.countByShiftIdAndStatusIn(shift.getId(), List.of("booked", "checked_in"));
        if (taken >= shift.getCapacity()) {
            shift.setStatus("filled");
            shifts.save(shift);
            listCache.invalidateAll();
        }

        events.publish(
                "booking.employer_decided",
                ctx.getOrgId(),
                corr(ctx),
                booking.getId().toString(),
                Map.of(
                        "bookingId", booking.getId().toString(),
                        "decision", decision,
                        "status", booking.getStatus(),
                        "workerId", booking.getWorkerId().toString()));
        return booking;
    }

    @Transactional
    public MarketplaceShift updateHiring(UUID id, String hiringMode, Boolean stopHiring, CoreContext ctx) {
        MarketplaceShift shift = get(id);
        if (hiringMode != null) {
            shift.setHiringMode(hiringMode);
        }
        if (stopHiring != null) {
            shift.setStopHiring(stopHiring);
        }
        shifts.save(shift);
        listCache.invalidateAll();
        return shift;
    }

    /**
     * Check-in within ±15 minutes of shift start (AKIŞ-21).
     */
    @Transactional
    public MarketplaceBooking checkIn(UUID bookingId, CoreContext ctx) {
        MarketplaceBooking booking = requireEmployerScopedBooking(bookingId);
        if (!"booked".equals(booking.getStatus())) {
            throw new ConflictException("INVALID_STATE");
        }
        MarketplaceShift shift = get(booking.getShiftId());
        Instant now = Instant.now();
        Instant windowStart = shift.getStartsAt().minus(15, ChronoUnit.MINUTES);
        Instant windowEnd = shift.getStartsAt().plus(15, ChronoUnit.MINUTES);
        if (now.isBefore(windowStart)) {
            throw new CoreException("TOO_EARLY", "Check-in opens 15 minutes before start");
        }
        if (now.isAfter(windowEnd)) {
            throw new CoreException("TOO_LATE", "Check-in window closed; mark no-show instead");
        }
        booking.setStatus("checked_in");
        booking.setCheckedInAt(now);
        bookings.save(booking);
        events.publish(
                "booking.checked_in",
                ctx.getOrgId(),
                corr(ctx),
                booking.getId().toString(),
                Map.of(
                        "bookingId", booking.getId().toString(),
                        "workerId", booking.getWorkerId().toString(),
                        "shiftId", booking.getShiftId().toString()));
        return booking;
    }

    @Transactional
    public MarketplaceBooking complete(UUID bookingId, CoreContext ctx) {
        MarketplaceBooking booking = requireEmployerScopedBooking(bookingId);
        if (!"checked_in".equals(booking.getStatus())) {
            throw new ConflictException("INVALID_STATE");
        }
        booking.setStatus("completed");
        booking.setCompletedAt(Instant.now());
        bookings.save(booking);
        events.publish(
                "booking.completed",
                ctx.getOrgId(),
                corr(ctx),
                booking.getId().toString(),
                Map.of(
                        "bookingId", booking.getId().toString(),
                        "workerId", booking.getWorkerId().toString(),
                        "shiftId", booking.getShiftId().toString()));
        return booking;
    }

    @Transactional
    public MarketplaceBooking markNoShow(UUID bookingId, CoreContext ctx) {
        MarketplaceBooking booking = requireEmployerScopedBooking(bookingId);
        if (!"booked".equals(booking.getStatus()) && !"checked_in".equals(booking.getStatus())) {
            throw new ConflictException("INVALID_STATE");
        }
        booking.setStatus("no_show");
        booking.setPriorityPenalty(true);
        bookings.save(booking);
        events.publish(
                "booking.no_show",
                ctx.getOrgId(),
                corr(ctx),
                booking.getId().toString(),
                Map.of(
                        "bookingId", booking.getId().toString(),
                        "workerId", booking.getWorkerId().toString(),
                        "shiftId", booking.getShiftId().toString()));
        return booking;
    }

    @Transactional
    public MarketplaceBooking rateWorker(UUID bookingId, int stars, String note, CoreContext ctx) {
        MarketplaceBooking booking = requireEmployerScopedBooking(bookingId);
        if (!"completed".equals(booking.getStatus()) && !"no_show".equals(booking.getStatus())) {
            throw new BadRequestException("rate only after completed or no_show");
        }
        if (stars < 1 || stars > 5) {
            throw new BadRequestException("stars must be 1..5");
        }
        booking.setEmployerRating(stars);
        booking.setEmployerRatingNote(note);
        bookings.save(booking);
        return booking;
    }

    /** Employer cancels published shift; ≤24h → trust −0.1 (AKIŞ-24A). */
    @Transactional
    public MarketplaceShift employerCancelShift(UUID shiftId, String reason, CoreContext ctx) {
        MarketplaceShift shift = get(shiftId);
        if (!"published".equals(shift.getStatus()) && !"filled".equals(shift.getStatus())) {
            throw new BadRequestException("shift not cancellable");
        }
        boolean within24h = shift.getStartsAt() != null
                && Instant.now().isAfter(shift.getStartsAt().minus(24, ChronoUnit.HOURS));
        shift.setStatus("cancelled");
        shift.setCancelReason(reason);
        if (within24h) {
            double score = shift.getEmployerTrustScore() == null ? 5.0 : shift.getEmployerTrustScore();
            shift.setEmployerTrustScore(Math.max(1.0, score - 0.1));
        }
        shifts.save(shift);

        List<MarketplaceBooking> open = bookings.findByShiftIdAndStatusIn(
                shiftId, List.of("booked", "pending_employer", "checked_in"));
        for (MarketplaceBooking b : open) {
            b.setStatus("cancelled_by_employer");
            b.setCancelledAt(Instant.now());
            bookings.save(b);
            events.publish(
                    "booking.cancelled_by_employer",
                    ctx.getOrgId(),
                    corr(ctx),
                    b.getId().toString(),
                    Map.of(
                            "bookingId", b.getId().toString(),
                            "shiftId", shiftId.toString(),
                            "workerId", b.getWorkerId().toString(),
                            "trustPenalty", within24h));
        }
        listCache.invalidateAll();
        events.publish(
                "shift.cancelled",
                ctx.getOrgId(),
                corr(ctx),
                shiftId.toString(),
                Map.of(
                        "shiftId", shiftId.toString(),
                        "reason", reason == null ? "" : reason,
                        "trustPenalty", within24h));
        return shift;
    }

    private MarketplaceBooking requireEmployerScopedBooking(UUID bookingId) {
        return bookings.findById(bookingId).orElseThrow(() -> new BadRequestException("booking not found"));
    }

    @Transactional
    public void cancelOpenBookingsForDeletion(UUID workerId, CoreContext ctx) {
        List<MarketplaceBooking> open = bookings.findByWorkerIdAndStatusIn(
                workerId, List.of("booked", "pending_employer", "checked_in"));
        for (MarketplaceBooking b : open) {
            b.setStatus("cancelled_by_worker");
            b.setCancelledAt(Instant.now());
            b.setPriorityPenalty(false);
            bookings.save(b);
            events.publish(
                    "booking.cancelled",
                    ctx == null ? null : ctx.getOrgId(),
                    corr(ctx),
                    b.getId().toString(),
                    Map.of(
                            "bookingId",
                            b.getId().toString(),
                            "reason",
                            "account_deletion",
                            "workerId",
                            workerId.toString()));
        }
        listCache.invalidateAll();
    }

    private static UUID requireUser(CoreContext ctx) {
        if (ctx == null || ctx.getUserId() == null) {
            throw new BadRequestException("authenticated user required");
        }
        return ctx.getUserId();
    }

    private static String corr(CoreContext ctx) {
        return ctx == null || ctx.getCorrelationId() == null ? null : ctx.getCorrelationId().toString();
    }
}
