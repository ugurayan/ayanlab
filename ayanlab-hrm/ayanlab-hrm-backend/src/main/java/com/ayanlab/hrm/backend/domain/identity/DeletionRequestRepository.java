package com.ayanlab.hrm.backend.domain.identity;

import java.util.UUID;
import org.springframework.data.jpa.repository.JpaRepository;

public interface DeletionRequestRepository extends JpaRepository<DeletionRequestEntity, UUID> {}
