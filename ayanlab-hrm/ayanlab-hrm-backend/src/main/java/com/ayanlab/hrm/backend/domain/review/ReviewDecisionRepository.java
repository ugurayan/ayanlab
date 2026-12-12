package com.ayanlab.hrm.backend.domain.review;

import java.util.List;
import java.util.UUID;
import org.springframework.data.jpa.repository.JpaRepository;

public interface ReviewDecisionRepository extends JpaRepository<ReviewDecisionEntity, UUID> {
    List<ReviewDecisionEntity> findByReviewItemIdOrderByCreatedAtDesc(UUID reviewItemId);
}
