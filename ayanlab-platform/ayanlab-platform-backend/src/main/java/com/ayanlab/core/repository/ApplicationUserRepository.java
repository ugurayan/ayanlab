package com.ayanlab.core.repository;

import com.ayanlab.core.entity.ApplicationUser;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.List;
import java.util.UUID;

/**
 * Database access for users registered in an application. Adds lookups by app, an existence check, and a
 * delete by app and user.
 *
 * @createdDate 2026-11-16
 * @updateDate 2026-12-12
 */
@Repository
public interface ApplicationUserRepository extends JpaRepository<ApplicationUser, UUID> {

    boolean existsByAppIdAndUserId(UUID appId, UUID userId);
    void deleteByAppIdAndUserId(UUID appId, UUID userId);

    List<ApplicationUser> findByIsActiveTrue();

    List<ApplicationUser> findByAppId(UUID appId);

    List<ApplicationUser> findByAppIdAndIsActiveTrue(UUID appId);
}
