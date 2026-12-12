package com.ayanlab.hrm.backend.domain.job;

import java.util.List;
import java.util.Optional;
import java.util.UUID;
import org.springframework.data.jpa.repository.JpaRepository;

public interface MarketplaceJobApplicationRepository extends JpaRepository<MarketplaceJobApplication, UUID> {

    Optional<MarketplaceJobApplication> findByJobIdAndWorkerId(UUID jobId, UUID workerId);

    List<MarketplaceJobApplication> findByWorkerIdOrderByCreatedAtDesc(UUID workerId);
}
