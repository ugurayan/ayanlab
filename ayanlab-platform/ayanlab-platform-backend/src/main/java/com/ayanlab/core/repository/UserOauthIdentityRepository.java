package com.ayanlab.core.repository;

import com.ayanlab.core.entity.UserOauthIdentity;
import org.springframework.data.jpa.repository.JpaRepository;

import java.util.List;
import java.util.Optional;
import java.util.UUID;

/**
 * Database access for social-login links. Finds a link by app, provider and the provider's user id, and
 * lists a user's links in an app.
 *
 * @createdDate 2026-12-12
 * @updateDate 2026-12-12
 */
public interface UserOauthIdentityRepository extends JpaRepository<UserOauthIdentity, UUID> {

    Optional<UserOauthIdentity> findByAppIdAndProviderAndProviderUserId(
            UUID appId, String provider, String providerUserId);

    List<UserOauthIdentity> findByUserIdAndAppId(UUID userId, UUID appId);
}
