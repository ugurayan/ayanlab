package com.ayanlab.core.repository;

import com.ayanlab.core.entity.UserDetail;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.UUID;

/**
 * Database access for profile detail values. Checks whether a detail key exists for a profile, and deletes a
 * profile's details.
 *
 * @createdDate 2026-05-14
 * @updateDate 2026-12-12
 */
@Repository
public interface UserDetailRepository extends JpaRepository<UserDetail, UUID> {
    boolean existsByProfileIdAndDetailKey(UUID profileId, String detailKey);
    void deleteByProfileId(UUID profileId);
}
