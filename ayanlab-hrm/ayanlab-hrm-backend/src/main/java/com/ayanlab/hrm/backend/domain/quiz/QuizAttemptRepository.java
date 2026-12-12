package com.ayanlab.hrm.backend.domain.quiz;

import java.util.List;
import java.util.Optional;
import java.util.UUID;
import org.springframework.data.jpa.repository.JpaRepository;

public interface QuizAttemptRepository extends JpaRepository<QuizAttemptEntity, UUID> {
    List<QuizAttemptEntity> findByWorkerIdAndQuizIdOrderByCreatedAtDesc(UUID workerId, UUID quizId);

    Optional<QuizAttemptEntity> findFirstByWorkerIdAndQuizIdAndPassedTrue(UUID workerId, UUID quizId);
}
