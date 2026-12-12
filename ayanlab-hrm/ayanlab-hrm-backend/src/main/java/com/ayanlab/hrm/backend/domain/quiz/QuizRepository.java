package com.ayanlab.hrm.backend.domain.quiz;

import java.util.List;
import java.util.UUID;
import org.springframework.data.jpa.repository.JpaRepository;

public interface QuizRepository extends JpaRepository<QuizEntity, UUID> {
    List<QuizEntity> findByPositionId(UUID positionId);
}
