package com.ayanlab.hrm.backend.domain.position;

import java.util.List;
import java.util.UUID;
import org.springframework.data.jpa.repository.JpaRepository;

public interface PositionRequirementRepository extends JpaRepository<PositionRequirement, UUID> {
    List<PositionRequirement> findByPositionId(UUID positionId);
}
