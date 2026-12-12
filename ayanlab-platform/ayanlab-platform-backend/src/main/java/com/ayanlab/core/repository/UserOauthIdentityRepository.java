package com.ayanlab.core.repository;

import com.ayanlab.core.entity.UserOauthIdentity;
import org.springframework.data.jpa.repository.JpaRepository;

import java.util.List;
import java.util.Optional;
import java.util.UUID;

public interface UserOauthIdentityRepository extends JpaRepository<UserOauthIdentity, UUID> {

    Optional<UserOauthIdentity> findByAppIdAndProviderAndProviderUserId(
            UUID appId, String provider, String providerUserId);

    List<UserOauthIdentity> findByUserIdAndAppId(UUID userId, UUID appId);
}
