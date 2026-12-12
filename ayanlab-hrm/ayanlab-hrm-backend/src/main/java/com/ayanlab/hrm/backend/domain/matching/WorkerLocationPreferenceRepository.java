package com.ayanlab.hrm.backend.domain.matching;

import java.util.Optional;
import java.util.UUID;
import org.springframework.data.jpa.repository.JpaRepository;

public interface WorkerLocationPreferenceRepository extends JpaRepository<WorkerLocationPreference, UUID> {
    Optional<WorkerLocationPreference> findByProfileId(UUID profileId);
}
