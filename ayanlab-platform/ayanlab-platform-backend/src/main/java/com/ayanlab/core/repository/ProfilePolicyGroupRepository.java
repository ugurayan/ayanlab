package com.ayanlab.core.repository;

import com.ayanlab.core.entity.ProfilePolicyGroup;
import org.springframework.data.jpa.repository.JpaRepository;

import java.util.List;
import java.util.UUID;

/**
 * Database access for policy groups given to a profile. Lists a profile's active groups, checks for a link,
 * and deletes all links of a profile.
 *
 * @createdDate 2026-11-14
 * @updateDate 2026-12-12
 */
public interface ProfilePolicyGroupRepository extends JpaRepository<ProfilePolicyGroup, UUID> {

    List<ProfilePolicyGroup> findByProfileIdAndIsActiveTrue(UUID profileId);

    boolean existsByProfileIdAndPolicyGroupId(UUID profileId, UUID policyGroupId);
    void deleteByProfileId(UUID profileId);
}
