package com.ayanlab.core.repository;

import com.ayanlab.core.entity.UserProfile;
import org.springframework.data.jpa.repository.JpaRepository;
import java.util.List;
import java.util.Optional;
import java.util.UUID;

/**
 * Database access for profiles. Lists a user's profiles in an app (active, or by slug), lists an app's
 * or an organisation's active profiles, newest first.
 *
 * @createdDate 2026-11-14
 * @updateDate 2026-11-18
 */
public interface UserProfileRepository extends JpaRepository<UserProfile, UUID> {
    Optional<UserProfile> findByUserIdAndAppId(UUID userId, UUID appId);

    List<UserProfile> findByAppIdAndIsActiveTrueOrderByCreatedAtDesc(UUID appId);

    List<UserProfile> findByUserIdAndIsActiveTrueOrderByCreatedAtDesc(UUID userId);

    List<UserProfile> findByOrganizationIdAndAppIdAndIsActiveTrueOrderByCreatedAtDesc(UUID organizationId, UUID appId);

    Optional<UserProfile> findByUserIdAndAppIdAndProfileSlugAndIsActiveTrue(UUID userId, UUID appId, String profileSlug);

    List<UserProfile> findByUserIdAndAppIdAndIsActiveTrueOrderByCreatedAtDesc(UUID userId, UUID appId);
}

