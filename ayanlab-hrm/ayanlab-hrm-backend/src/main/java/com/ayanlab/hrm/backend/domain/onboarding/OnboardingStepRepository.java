package com.ayanlab.hrm.backend.domain.onboarding;

import java.util.List;
import java.util.Optional;
import java.util.UUID;
import org.springframework.data.jpa.repository.JpaRepository;

public interface OnboardingStepRepository extends JpaRepository<OnboardingStepEntity, UUID> {

    List<OnboardingStepEntity> findByWorkerIdOrderByCreatedAtAsc(UUID workerId);

    Optional<OnboardingStepEntity> findByWorkerIdAndCode(UUID workerId, String code);
}
