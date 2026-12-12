package com.ayanlab.hrm.backend.domain.matching;

import com.ayanlab.hrm.backend.domain.shift.MarketplaceBookingRepository;
import com.ayanlab.hrm.backend.domain.shift.MarketplaceShift;
import com.ayanlab.hrm.backend.entity.Location;
import com.ayanlab.hrm.backend.repository.LocationRepository;
import java.util.List;
import java.util.Optional;
import java.util.UUID;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Component;

/**
 * Stage 3 of matching: is the shift within the worker's radius and free of schedule conflicts?
 * Fails closed: no location preference, or shift without coordinates, means not eligible.
 */
@Component
@RequiredArgsConstructor
public class ShiftEligibility {

    private final LocationRepository locations;
    private final MarketplaceBookingRepository bookings;

    /** Distance to the shift in km, or null when the shift location has no coordinates. */
    public Double distanceKm(WorkerLocationPreference pref, MarketplaceShift shift) {
        if (pref == null || shift.getLocationId() == null) {
            return null;
        }
        Location loc = locations.findById(shift.getLocationId()).orElse(null);
        if (loc == null || loc.getLatitude() == null || loc.getLongitude() == null) {
            return null;
        }
        return MatchingRules.haversineKm(pref.getLatitude(), pref.getLongitude(), loc.getLatitude(), loc.getLongitude());
    }

    /** Empty when eligible; otherwise a machine-readable reason code. */
    public Optional<String> reason(UUID workerId, WorkerLocationPreference pref, MarketplaceShift shift) {
        if (pref == null) {
            return Optional.of("LOCATION_PREFERENCE_MISSING");
        }
        Double distance = distanceKm(pref, shift);
        if (distance == null) {
            return Optional.of("SHIFT_LOCATION_UNKNOWN");
        }
        if (distance > pref.getRadiusKm()) {
            return Optional.of("OUT_OF_RADIUS");
        }
        if (shift.getStartsAt() != null
                && shift.getEndsAt() != null
                && !bookings.findOverlapping(workerId, shift.getStartsAt(), shift.getEndsAt()).isEmpty()) {
            return Optional.of("SCHEDULE_CONFLICT");
        }
        return Optional.empty();
    }

    /** Keeps only shifts the worker can reach and fit into their schedule. */
    public List<MarketplaceShift> filterVisible(UUID workerId, WorkerLocationPreference pref, List<MarketplaceShift> shifts) {
        return shifts.stream().filter(s -> reason(workerId, pref, s).isEmpty()).toList();
    }
}
