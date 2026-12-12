package com.ayanlab.hrm.backend.domain.skill;

import java.util.List;
import java.util.UUID;
import org.springframework.data.jpa.repository.JpaRepository;

public interface CertificateSubmissionRepository extends JpaRepository<CertificateSubmissionEntity, UUID> {
    List<CertificateSubmissionEntity> findByWorkerIdAndStatus(UUID workerId, String status);
}
