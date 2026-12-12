package com.ayanlab.hrm.backend.domain.profile;

import java.util.List;
import java.util.UUID;
import org.springframework.data.jpa.repository.JpaRepository;

public interface ProfileJobRoleRepository extends JpaRepository<ProfileJobRoleEntity, UUID> {
    List<ProfileJobRoleEntity> findByProfileIdOrderByCreatedAtDesc(UUID profileId);
}
