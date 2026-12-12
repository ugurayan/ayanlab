package com.ayanlab.hrm.backend.domain.profile;

import java.util.List;
import java.util.UUID;
import org.springframework.data.jpa.repository.JpaRepository;

public interface ProfileExperienceRepository extends JpaRepository<ProfileExperienceEntity, UUID> {
    List<ProfileExperienceEntity> findByProfileIdOrderByCreatedAtDesc(UUID profileId);
}
