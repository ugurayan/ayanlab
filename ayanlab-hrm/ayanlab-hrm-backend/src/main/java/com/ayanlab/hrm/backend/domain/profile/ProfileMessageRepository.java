package com.ayanlab.hrm.backend.domain.profile;

import java.util.List;
import java.util.UUID;
import org.springframework.data.jpa.repository.JpaRepository;

public interface ProfileMessageRepository extends JpaRepository<ProfileMessageEntity, UUID> {
    List<ProfileMessageEntity> findByProfileIdOrderByCreatedAtDesc(UUID profileId);
}
