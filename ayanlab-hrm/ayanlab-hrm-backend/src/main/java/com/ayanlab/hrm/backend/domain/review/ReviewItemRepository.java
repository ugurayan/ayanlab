package com.ayanlab.hrm.backend.domain.review;

import java.util.List;
import java.util.UUID;
import org.springframework.data.jpa.repository.JpaRepository;

public interface ReviewItemRepository extends JpaRepository<ReviewItemEntity, UUID> {
    List<ReviewItemEntity> findByStatusOrderByPriorityDescCreatedAtAsc(String status);

    List<ReviewItemEntity> findByStatusAndItemTypeOrderByCreatedAtAsc(String status, String itemType);
}
