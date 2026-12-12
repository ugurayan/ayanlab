package com.ayanlab.hrm.backend.domain.matching;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertThrows;
import static org.junit.jupiter.api.Assertions.assertTrue;

import com.ayanlab.hrm.backend.domain.matching.MatchingRules.Candidate;
import java.util.List;
import java.util.UUID;
import org.junit.jupiter.api.Test;

class MatchingRulesTest {

    @Test
    void cascadeDoublesEachRound() {
        assertEquals(1, MatchingRules.roundSize(1));
        assertEquals(2, MatchingRules.roundSize(2));
        assertEquals(4, MatchingRules.roundSize(3));
        assertEquals(8, MatchingRules.roundSize(4));
        assertThrows(IllegalArgumentException.class, () -> MatchingRules.roundSize(0));
    }

    @Test
    void haversineMatchesKnownDistance() {
        // Paris → London is about 344 km great-circle.
        double km = MatchingRules.haversineKm(48.8566, 2.3522, 51.5074, -0.1278);
        assertTrue(km > 340 && km < 347, "was " + km);
        assertEquals(0, MatchingRules.haversineKm(40.0, -74.0, 40.0, -74.0), 1e-9);
    }

    @Test
    void rankPutsNoJobsFirstThenRatingThenDistance() {
        Candidate noJobsLowRating = new Candidate(UUID.randomUUID(), null, 0, 0, 5);
        Candidate experienced = new Candidate(UUID.randomUUID(), null, 3, 4.8, 1);
        Candidate noJobsHighRating = new Candidate(UUID.randomUUID(), null, 0, 4.5, 9);

        List<Candidate> ranked =
                MatchingRules.rank(List.of(noJobsLowRating, experienced, noJobsHighRating));

        assertEquals(List.of(noJobsHighRating, noJobsLowRating, experienced), ranked);
    }
}
