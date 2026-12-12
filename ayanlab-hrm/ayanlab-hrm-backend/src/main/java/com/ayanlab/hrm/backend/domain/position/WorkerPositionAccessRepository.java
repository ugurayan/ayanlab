package com.ayanlab.hrm.backend.domain.position;

import java.util.List;
import java.util.Optional;
import java.util.UUID;
import org.springframework.data.jpa.repository.JpaRepository;

public interface WorkerPositionAccessRepository extends JpaRepository<WorkerPositionAccess, UUID> {
    List<WorkerPositionAccess> findByWorkerId(UUID workerId);

    Optional<WorkerPositionAccess> findByWorkerIdAndPositionId(UUID workerId, UUID positionId);

    long countByWorkerIdAndState(UUID workerId, String state);
}
