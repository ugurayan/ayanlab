package com.ayanlab.core.repository;

import com.ayanlab.core.entity.ProfilePolicyGroup;
import org.springframework.data.jpa.repository.JpaRepository;

import java.util.List;
import java.util.UUID;

public interface ProfilePolicyGroupRepository extends JpaRepository<ProfilePolicyGroup, UUID> {

    List<ProfilePolicyGroup> findByProfileIdAndIsActiveTrue(UUID profileId);

    boolean existsByProfileIdAndPolicyGroupId(UUID profileId, UUID policyGroupId);
    void deleteByProfileId(UUID profileId);
}
