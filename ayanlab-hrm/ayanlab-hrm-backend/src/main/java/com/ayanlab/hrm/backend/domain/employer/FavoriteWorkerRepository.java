package com.ayanlab.hrm.backend.domain.employer;

import java.util.List;
import java.util.Optional;
import java.util.UUID;
import org.springframework.data.jpa.repository.JpaRepository;

public interface FavoriteWorkerRepository extends JpaRepository<FavoriteWorkerEntity, UUID> {

    List<FavoriteWorkerEntity> findByEmployerIdAndEligibleTrue(UUID employerId);

    Optional<FavoriteWorkerEntity> findByEmployerIdAndWorkerId(UUID employerId, UUID workerId);
}
