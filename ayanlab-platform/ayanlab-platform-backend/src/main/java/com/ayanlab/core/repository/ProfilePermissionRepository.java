package com.ayanlab.core.repository;

import com.ayanlab.core.entity.ProfilePermission;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.List;
import java.util.UUID;

/**
 * Database access for per-profile permission overrides. Checks for an existing override, lists a profile's
 * active overrides, and deletes all overrides of a profile.
 *
 * @createdDate 2026-05-14
 * @updateDate 2026-12-12
 */
@Repository
public interface ProfilePermissionRepository extends JpaRepository<ProfilePermission, UUID> {
    boolean existsByProfileIdAndPermissionId(UUID profileId, UUID permissionId);
    void deleteByProfileId(UUID profileId);

    List<ProfilePermission> findByProfileIdAndIsActiveTrue(UUID profileId);

    List<ProfilePermission> findByPermissionId(UUID permissionId);
}

