package com.ayanlab.hrm.backend.domain.shift;

import java.time.Instant;
import java.util.List;
import java.util.Optional;
import java.util.UUID;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;

public interface MarketplaceBookingRepository extends JpaRepository<MarketplaceBooking, UUID> {

    long countByShiftIdAndStatusIn(UUID shiftId, List<String> statuses);

    Optional<MarketplaceBooking> findByShiftIdAndWorkerId(UUID shiftId, UUID workerId);

    List<MarketplaceBooking> findByWorkerIdAndStatusIn(UUID workerId, List<String> statuses);

    List<MarketplaceBooking> findByShiftIdAndStatus(UUID shiftId, String status);

    List<MarketplaceBooking> findByShiftIdAndStatusIn(UUID shiftId, List<String> statuses);

    @Query(
            """
            SELECT b FROM MarketplaceBooking b, MarketplaceShift s
            WHERE b.shiftId = s.id AND b.workerId = :workerId
              AND b.status IN ('booked', 'pending_employer', 'checked_in')
              AND s.startsAt < :endsAt AND s.endsAt > :startsAt
            """)
    List<MarketplaceBooking> findOverlapping(
            @Param("workerId") UUID workerId,
            @Param("startsAt") Instant startsAt,
            @Param("endsAt") Instant endsAt);

    List<MarketplaceBooking> findByWorkerIdAndStatus(UUID workerId, String status);
}
