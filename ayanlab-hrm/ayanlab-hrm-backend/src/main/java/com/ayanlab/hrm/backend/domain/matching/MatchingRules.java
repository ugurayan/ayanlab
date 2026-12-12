package com.ayanlab.hrm.backend.domain.matching;

import java.time.Duration;
import java.util.Comparator;
import java.util.List;
import java.util.UUID;

/** Pure matching rules (no I/O) so they can be unit-tested directly. */
public final class MatchingRules {

    /** How long a worker has to answer one offer. */
    public static final Duration OFFER_TTL = Duration.ofMinutes(10);

    private static final double EARTH_RADIUS_KM = 6371.0088;

    private MatchingRules() {}

    /**
     * Offers sent in cascade round {@code round} (1-based): 1, 2, 4, 8 … people.
     */
    public static int roundSize(int round) {
        if (round < 1) {
            throw new IllegalArgumentException("round must be >= 1");
        }
        return 1 << Math.min(round - 1, 20);
    }

    /** Great-circle distance in kilometres (haversine). */
    public static double haversineKm(double lat1, double lon1, double lat2, double lon2) {
        double dLat = Math.toRadians(lat2 - lat1);
        double dLon = Math.toRadians(lon2 - lon1);
        double a = Math.sin(dLat / 2) * Math.sin(dLat / 2)
                + Math.cos(Math.toRadians(lat1)) * Math.cos(Math.toRadians(lat2))
                        * Math.sin(dLon / 2) * Math.sin(dLon / 2);
        return 2 * EARTH_RADIUS_KM * Math.asin(Math.min(1, Math.sqrt(a)));
    }

    /**
     * Order of candidates for offers:
     * 1. workers with no completed job yet first,
     * 2. higher average employer rating,
     * 3. nearer to the shift.
     * The first priority is an assumption; confirm before production use.
     */
    public static List<Candidate> rank(List<Candidate> candidates) {
        Comparator<Candidate> order = Comparator.comparingInt((Candidate c) -> c.jobsCompleted() == 0 ? 0 : 1)
                .thenComparing(Comparator.comparingDouble((Candidate c) -> c.rating()).reversed())
                .thenComparingDouble(Candidate::distanceKm);
        return candidates.stream().sorted(order).toList();
    }

    public record Candidate(UUID workerId, UUID profileId, int jobsCompleted, double rating, double distanceKm) {}
}
