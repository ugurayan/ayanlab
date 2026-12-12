package com.ayanlab.hrm.backend.domain.referral;

import java.util.List;
import java.util.UUID;
import org.springframework.data.jpa.repository.JpaRepository;

public interface BusinessSuggestionRepository extends JpaRepository<BusinessSuggestionEntity, UUID> {

    List<BusinessSuggestionEntity> findByWorkerIdOrderByCreatedAtDesc(UUID workerId);
}
