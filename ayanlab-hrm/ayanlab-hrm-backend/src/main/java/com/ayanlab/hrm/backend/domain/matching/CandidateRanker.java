package com.ayanlab.hrm.backend.domain.matching;

import com.ayanlab.hrm.backend.domain.matching.MatchingRules.Candidate;
import com.ayanlab.hrm.backend.domain.position.JobProfileMatcher;
import com.ayanlab.hrm.backend.domain.position.PositionAccessService;
import com.ayanlab.hrm.backend.domain.shift.MarketplaceBooking;
import com.ayanlab.hrm.backend.domain.shift.MarketplaceBookingRepository;
import com.ayanlab.hrm.backend.domain.shift.MarketplaceShift;
import java.util.ArrayList;
import java.util.List;
import java.util.Objects;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Component;

/**
 * Builds the ranked list of workers eligible for a shift, applying stages 1–3 in order:
 * job profile, approval/requirements, location and time. Stages 4–5 only sort the result.
 */
@Component
@RequiredArgsConstructor
public class CandidateRanker {

    private final WorkerLocationPreferenceRepository prefs;
    private final JobProfileMatcher jobProfiles;
    private final PositionAccessService positionAccess;
    private final ShiftEligibility eligibility;
    private final MarketplaceBookingRepository bookings;

    public List<Candidate> eligibleFor(MarketplaceShift shift) {
        List<Candidate> out = new ArrayList<>();
        for (WorkerLocationPreference pref : prefs.findAll()) {
            // Stage 1: job profile.
            if (!jobProfiles.allowsPosition(pref.getProfileId(), shift.getPositionId())) {
                continue;
            }
            // Stage 2: position approval (requirements + review), same rule as manual booking.
            if (shift.isRequiresApproval()
                    && (shift.getPositionId() == null
                            || !positionAccess.isEligible(pref.getWorkerId(), shift.getPositionId()))) {
                continue;
            }
            // Stage 3: location and schedule.
            if (eligibility.reason(pref.getWorkerId(), pref, shift).isPresent()) {
                continue;
            }
            Double distance = eligibility.distanceKm(pref, shift);
            List<MarketplaceBooking> done = bookings.findByWorkerIdAndStatus(pref.getWorkerId(), "completed");
            double rating = done.stream()
                    .map(MarketplaceBooking::getEmployerRating)
                    .filter(Objects::nonNull)
                    .mapToInt(Integer::intValue)
                    .average()
                    .orElse(0);
            out.add(new Candidate(pref.getWorkerId(), pref.getProfileId(), done.size(), rating, distance));
        }
        return MatchingRules.rank(out);
    }
}
