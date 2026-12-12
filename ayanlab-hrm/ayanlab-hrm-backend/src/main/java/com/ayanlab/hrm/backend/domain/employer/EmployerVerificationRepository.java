package com.ayanlab.hrm.backend.domain.employer;

import java.util.List;
import java.util.UUID;
import org.springframework.data.jpa.repository.JpaRepository;

public interface EmployerVerificationRepository extends JpaRepository<EmployerVerificationEntity, UUID> {

    List<EmployerVerificationEntity> findByStatusOrderByCreatedAtDesc(String status);

    List<EmployerVerificationEntity> findAllByOrderByCreatedAtDesc();
}
