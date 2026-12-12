package com.ayanlab.hrm.backend.domain.profile;

import java.util.List;
import java.util.UUID;
import org.springframework.data.jpa.repository.JpaRepository;

public interface ProfileNotificationRepository extends JpaRepository<ProfileNotificationEntity, UUID> {
    List<ProfileNotificationEntity> findByProfileIdOrderByCreatedAtDesc(UUID profileId);
}
