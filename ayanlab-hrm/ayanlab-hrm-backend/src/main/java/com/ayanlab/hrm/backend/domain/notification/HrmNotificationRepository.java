package com.ayanlab.hrm.backend.domain.notification;

import java.util.List;
import java.util.UUID;
import org.springframework.data.jpa.repository.JpaRepository;

public interface HrmNotificationRepository extends JpaRepository<HrmNotificationEntity, UUID> {
    List<HrmNotificationEntity> findByUserIdOrderByCreatedAtDesc(UUID userId);
}
