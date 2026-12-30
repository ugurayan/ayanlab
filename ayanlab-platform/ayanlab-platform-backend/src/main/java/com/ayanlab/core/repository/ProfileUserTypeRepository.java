package com.ayanlab.core.repository;

import com.ayanlab.core.entity.ProfileUserType;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.UUID;

/**
 * Database access for user types given to a profile. Checks for a link and deletes all of a profile's links.
 *
 * @createdDate 2026-05-14
 * @updateDate 2026-12-12
 */
@Repository
public interface ProfileUserTypeRepository extends JpaRepository<ProfileUserType, UUID> {
    boolean existsByProfileIdAndUserTypeId(UUID profileId, UUID userTypeId);
    void deleteByProfileId(UUID profileId);
}
