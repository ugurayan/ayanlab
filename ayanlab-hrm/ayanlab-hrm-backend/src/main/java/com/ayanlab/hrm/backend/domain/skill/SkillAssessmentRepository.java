package com.ayanlab.hrm.backend.domain.skill;

import java.util.Optional;
import java.util.UUID;
import org.springframework.data.jpa.repository.JpaRepository;

public interface SkillAssessmentRepository extends JpaRepository<SkillAssessmentEntity, UUID> {
    Optional<SkillAssessmentEntity> findFirstByWorkerIdAndSkillIdAndStatus(
            UUID workerId, UUID skillId, String status);
}
