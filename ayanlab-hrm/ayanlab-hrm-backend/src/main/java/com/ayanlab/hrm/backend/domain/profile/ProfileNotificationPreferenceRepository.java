package com.ayanlab.hrm.backend.domain.profile;

import java.util.List;
import java.util.Optional;
import java.util.UUID;
import org.springframework.data.jpa.repository.JpaRepository;

public interface ProfileNotificationPreferenceRepository
        extends JpaRepository<ProfileNotificationPreferenceEntity, UUID> {

    List<ProfileNotificationPreferenceEntity> findByProfileIdOrderByEventTypeAsc(UUID profileId);

    Optional<ProfileNotificationPreferenceEntity> findByProfileIdAndEventType(
            UUID profileId, ProfileNotificationEventType eventType);

    void deleteByProfileId(UUID profileId);
}
