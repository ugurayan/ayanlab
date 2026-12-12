package com.ayanlab.hrm.backend.domain.shift;

import java.time.Instant;
import jakarta.persistence.LockModeType;
import java.util.List;
import java.util.Optional;
import java.util.UUID;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Lock;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;

public interface MarketplaceShiftRepository extends JpaRepository<MarketplaceShift, UUID> {

    /** Avoid null Instant/UUID bind params — Postgres cannot infer types for `? IS NULL`. */
    @Query(
            """
            SELECT s FROM MarketplaceShift s
            WHERE s.status = 'published'
            ORDER BY s.startsAt ASC
            """)
    List<MarketplaceShift> findAllPublished();

    List<MarketplaceShift> findByEmployerIdOrderByStartsAtDesc(UUID employerId);

    List<MarketplaceShift> findByStatusAndStartsAtGreaterThanEqualOrderByStartsAtAsc(
            String status, Instant from);

    /** Row lock so concurrent accepts/advances on one shift serialise (first accept wins). */
    @Lock(LockModeType.PESSIMISTIC_WRITE)
    @Query("SELECT s FROM MarketplaceShift s WHERE s.id = :id")
    Optional<MarketplaceShift> findByIdForUpdate(@Param("id") UUID id);
}
