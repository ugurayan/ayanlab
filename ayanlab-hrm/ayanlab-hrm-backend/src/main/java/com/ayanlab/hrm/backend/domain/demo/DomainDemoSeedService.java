package com.ayanlab.hrm.backend.domain.demo;

import com.ayanlab.hrm.backend.domain.employer.EmployerVerificationEntity;
import com.ayanlab.hrm.backend.domain.employer.EmployerVerificationRepository;
import com.ayanlab.hrm.backend.domain.employer.FavoriteWorkerEntity;
import com.ayanlab.hrm.backend.domain.employer.FavoriteWorkerRepository;
import com.ayanlab.hrm.backend.domain.onboarding.OnboardingStepEntity;
import com.ayanlab.hrm.backend.domain.onboarding.OnboardingStepRepository;
import com.ayanlab.hrm.backend.domain.review.ReviewItemEntity;
import com.ayanlab.hrm.backend.domain.review.ReviewItemRepository;
import com.ayanlab.hrm.backend.domain.shift.MarketplaceBooking;
import com.ayanlab.hrm.backend.domain.shift.MarketplaceBookingRepository;
import com.ayanlab.hrm.backend.domain.shift.MarketplaceShift;
import com.ayanlab.hrm.backend.domain.shift.MarketplaceShiftRepository;
import java.time.Instant;
import java.time.temporal.ChronoUnit;
import java.util.List;
import java.util.UUID;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

/**
 * Idempotent demo rows for worker/employer/admin slice (shifts, bookings, reviews, …).
 */
@Slf4j
@Service
@RequiredArgsConstructor
public class DomainDemoSeedService {

    private final MarketplaceShiftRepository shifts;
    private final MarketplaceBookingRepository bookings;
    private final ReviewItemRepository reviews;
    private final OnboardingStepRepository onboarding;
    private final EmployerVerificationRepository verifications;
    private final FavoriteWorkerRepository favorites;

    @Transactional
    public void seedIfEmpty() {
        if (shifts.existsById(DemoIds.SHIFT_DINNER)) {
            log.info("[DomainDemoSeed] Already present — skip");
            return;
        }
        Instant now = Instant.now();
        seedShifts(now);
        seedBookings(now);
        seedReviews(now);
        seedOnboarding();
        seedVerifications();
        seedFavorites();
        log.info("[DomainDemoSeed] Seeded marketplace demo shifts/bookings/reviews/onboarding/verifications/favorites");
    }

    private void seedShifts(Instant now) {
        shifts.save(shift(
                DemoIds.SHIFT_DINNER,
                "Barista · Dinner",
                "published",
                now.plus(2, ChronoUnit.HOURS),
                now.plus(6, ChronoUnit.HOURS),
                3));
        shifts.save(shift(
                DemoIds.SHIFT_LUNCH,
                "Waiter · Lunch",
                "published",
                now.minus(30, ChronoUnit.MINUTES),
                now.plus(3, ChronoUnit.HOURS),
                2));
        shifts.save(shift(
                DemoIds.SHIFT_WAREHOUSE,
                "Warehouse · Morning",
                "published",
                now.minus(26, ChronoUnit.HOURS),
                now.minus(18, ChronoUnit.HOURS),
                2));
    }

    private MarketplaceShift shift(
            UUID id, String title, String status, Instant start, Instant end, int capacity) {
        MarketplaceShift s = new MarketplaceShift();
        s.setId(id);
        s.setEmployerId(DemoIds.EMPLOYER_ORG);
        s.setTitle(title);
        s.setStatus(status);
        s.setStartsAt(start);
        s.setEndsAt(end);
        s.setHourlyCents(3200L);
        s.setTotalCents(3200L * ChronoUnit.HOURS.between(start, end));
        s.setCapacity(capacity);
        s.setHiringMode("manual");
        s.setShiftType("single");
        s.setStopHiring(false);
        s.setRequiresApproval(false);
        return s;
    }

    private void seedBookings(Instant now) {
        bookings.save(booking(
                DemoIds.BOOKING_PENDING,
                DemoIds.SHIFT_DINNER,
                DemoIds.WORKER_MAYA,
                "pending_employer"));
        bookings.save(booking(
                DemoIds.BOOKING_BOOKED,
                DemoIds.SHIFT_DINNER,
                DemoIds.WORKER_JONAH,
                "booked"));
        MarketplaceBooking checkedIn = booking(
                DemoIds.BOOKING_CHECKED_IN,
                DemoIds.SHIFT_LUNCH,
                DemoIds.WORKER_PRIYA,
                "checked_in");
        checkedIn.setCheckedInAt(now.minus(20, ChronoUnit.MINUTES));
        bookings.save(checkedIn);
        MarketplaceBooking completed = booking(
                DemoIds.BOOKING_COMPLETED,
                DemoIds.SHIFT_WAREHOUSE,
                DemoIds.WORKER_MAYA,
                "completed");
        completed.setCheckedInAt(now.minus(26, ChronoUnit.HOURS));
        completed.setCompletedAt(now.minus(18, ChronoUnit.HOURS));
        completed.setEmployerRating(5);
        bookings.save(completed);
    }

    private MarketplaceBooking booking(UUID id, UUID shiftId, UUID workerId, String status) {
        MarketplaceBooking b = new MarketplaceBooking();
        b.setId(id);
        b.setShiftId(shiftId);
        b.setWorkerId(workerId);
        b.setStatus(status);
        return b;
    }

    private void seedReviews(Instant now) {
        reviews.save(review(
                UUID.fromString("d0e10000-0000-4000-8000-000000000301"),
                "attire_photo",
                DemoIds.WORKER_MAYA,
                "queued",
                2,
                now.plus(6, ChronoUnit.HOURS)));
        reviews.save(review(
                UUID.fromString("d0e10000-0000-4000-8000-000000000302"),
                "skill_video",
                DemoIds.WORKER_JONAH,
                "in_review",
                1,
                now.plus(4, ChronoUnit.HOURS)));
        reviews.save(review(
                UUID.fromString("d0e10000-0000-4000-8000-000000000303"),
                "certificate",
                DemoIds.WORKER_PRIYA,
                "needs_info",
                3,
                now.plus(12, ChronoUnit.HOURS)));
        reviews.save(review(
                UUID.fromString("d0e10000-0000-4000-8000-000000000304"),
                "employer_shift",
                null,
                "queued",
                1,
                now.plus(2, ChronoUnit.HOURS),
                DemoIds.SHIFT_DINNER));
        reviews.save(review(
                UUID.fromString("d0e10000-0000-4000-8000-000000000305"),
                "position_application",
                DemoIds.WORKER_MAYA,
                "queued",
                2,
                now.plus(8, ChronoUnit.HOURS)));
        reviews.save(review(
                UUID.fromString("d0e10000-0000-4000-8000-000000000306"),
                "employer_org",
                null,
                "queued",
                2,
                now.plus(24, ChronoUnit.HOURS)));
    }

    private ReviewItemEntity review(
            UUID id, String type, UUID subject, String status, int priority, Instant sla) {
        return review(id, type, subject, status, priority, sla, null);
    }

    private ReviewItemEntity review(
            UUID id,
            String type,
            UUID subject,
            String status,
            int priority,
            Instant sla,
            UUID ref) {
        ReviewItemEntity r = new ReviewItemEntity();
        r.setId(id);
        r.setItemType(type);
        r.setSubjectUserId(subject);
        r.setStatus(status);
        r.setPriority(priority);
        r.setSlaDueAt(sla);
        r.setPayloadKey("demo:" + type);
        r.setRefEntityId(ref);
        return r;
    }

    private void seedOnboarding() {
        for (UUID worker : List.of(DemoIds.WORKER_MAYA, DemoIds.WORKER_JONAH, DemoIds.WORKER_PRIYA)) {
            onboarding.save(step(worker, "identity", "Government ID", "approved"));
            onboarding.save(step(worker, "tax_stub", "Tax details", "approved"));
            onboarding.save(step(worker, "emergency", "Emergency contact", "approved"));
        }
    }

    private OnboardingStepEntity step(UUID worker, String code, String title, String status) {
        OnboardingStepEntity s = new OnboardingStepEntity();
        s.setWorkerId(worker);
        s.setCode(code);
        s.setTitle(title);
        s.setDescription("Demo onboarding step");
        s.setStatus(status);
        return s;
    }

    private void seedVerifications() {
        EmployerVerificationEntity v1 = new EmployerVerificationEntity();
        v1.setId(UUID.fromString("d0e10000-0000-4000-8000-000000000401"));
        v1.setOrgId(DemoIds.EMPLOYER_ORG);
        v1.setCompanyName("Ayan Kitchen GmbH");
        v1.setTaxId("CHE-123.456.789");
        v1.setContactEmail("ops@ayankitchen.test");
        v1.setStatus("approved");
        verifications.save(v1);

        EmployerVerificationEntity v2 = new EmployerVerificationEntity();
        v2.setId(UUID.fromString("d0e10000-0000-4000-8000-000000000402"));
        v2.setCompanyName("Lake Bistro AG");
        v2.setTaxId("CHE-987.654.321");
        v2.setContactEmail("hr@lakebistro.test");
        v2.setStatus("approved");
        verifications.save(v2);

        EmployerVerificationEntity v3 = new EmployerVerificationEntity();
        v3.setId(UUID.fromString("d0e10000-0000-4000-8000-000000000403"));
        v3.setCompanyName("Night Shift Events");
        v3.setTaxId("CHE-111.222.333");
        v3.setContactEmail("hello@nightshift.test");
        v3.setStatus("approved");
        verifications.save(v3);
    }

    private void seedFavorites() {
        favorites.save(fav(DemoIds.WORKER_MAYA, "Barista", 4.9, true, false));
        favorites.save(fav(DemoIds.WORKER_JONAH, "Waiter", 4.7, true, true));
        favorites.save(fav(DemoIds.WORKER_PRIYA, "Bartender", 4.2, false, false));
    }

    private FavoriteWorkerEntity fav(
            UUID workerId, String role, double rating, boolean eligible, boolean invited) {
        FavoriteWorkerEntity f = new FavoriteWorkerEntity();
        f.setEmployerId(DemoIds.EMPLOYER_ORG);
        f.setWorkerId(workerId);
        f.setRole(role);
        f.setRating(rating);
        f.setEligible(eligible);
        f.setInvited(invited);
        return f;
    }
}
