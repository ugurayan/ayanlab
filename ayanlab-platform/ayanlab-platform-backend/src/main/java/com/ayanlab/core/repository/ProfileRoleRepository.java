package com.ayanlab.core.repository;

import com.ayanlab.core.entity.ProfileRole;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.List;
import java.util.UUID;

/**
 * Database access for roles given to a profile. Lists a profile's active roles, finds the links of a role,
 * checks for a link, and deletes all roles of a profile.
 *
 * @createdDate 2026-05-14
 * @updateDate 2026-12-12
 */
@Repository
public interface ProfileRoleRepository extends JpaRepository<ProfileRole, UUID> {

    List<ProfileRole> findByProfileIdAndIsActiveTrue(UUID profileId);

    List<ProfileRole> findByRoleId(UUID roleId);

    boolean existsByProfileIdAndRoleId(UUID profileId, UUID roleId);
    void deleteByProfileId(UUID profileId);
}

