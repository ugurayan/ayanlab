package com.ayanlab.hrm.backend.domain.attire;

import java.util.Optional;
import java.util.UUID;
import org.springframework.data.jpa.repository.JpaRepository;

public interface AttireSubmissionRepository extends JpaRepository<AttireSubmissionEntity, UUID> {
    Optional<AttireSubmissionEntity> findFirstByWorkerIdAndAttireTypeIdAndStatus(
            UUID workerId, UUID attireTypeId, String status);
}
