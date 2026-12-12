package com.ayanlab.hrm.backend.domain.matching;

import java.time.Instant;
import java.util.List;
import java.util.UUID;
import org.springframework.data.jpa.repository.JpaRepository;

public interface ShiftOfferRepository extends JpaRepository<ShiftOffer, UUID> {

    List<ShiftOffer> findByShiftId(UUID shiftId);

    List<ShiftOffer> findByShiftIdAndStatus(UUID shiftId, String status);

    List<ShiftOffer> findByStatusAndExpiresAtBefore(String status, Instant before);

    List<ShiftOffer> findByWorkerIdOrderByOfferedAtDesc(UUID workerId);
}
