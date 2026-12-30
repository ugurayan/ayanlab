package com.ayanlab.core.repository;

import com.ayanlab.core.entity.ApplicationPermission;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.List;
import java.util.UUID;

/**
 * Database access for the permissions an application declares. Adds lookups by app, by permission, and an
 * existence check.
 *
 * @createdDate 2026-05-14
 * @updateDate 2026-11-18
 */
@Repository
public interface ApplicationPermissionRepository extends JpaRepository<ApplicationPermission, UUID> {

    List<ApplicationPermission> findByIsActiveTrue();

    List<ApplicationPermission> findByAppId(UUID appId);

    List<ApplicationPermission> findByAppIdAndIsActiveTrue(UUID appId);

    boolean existsByAppIdAndPermissionId(UUID appId, UUID permissionId);

    List<ApplicationPermission> findByPermissionId(UUID permissionId);
}

