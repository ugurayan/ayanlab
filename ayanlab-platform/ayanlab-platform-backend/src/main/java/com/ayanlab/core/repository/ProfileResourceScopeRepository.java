package com.ayanlab.core.repository;

import com.ayanlab.core.entity.ProfileResourceScope;
import org.springframework.data.jpa.repository.JpaRepository;

import java.util.List;
import java.util.UUID;

/**
 * Database access for the resource scopes of a profile. Lists them and deletes all of them for a profile.
 *
 * @createdDate 2026-11-14
 * @updateDate 2026-12-12
 */
public interface ProfileResourceScopeRepository extends JpaRepository<ProfileResourceScope, UUID> {

    List<ProfileResourceScope> findByProfileIdAndIsActiveTrue(UUID profileId);
    void deleteByProfileId(UUID profileId);
}
