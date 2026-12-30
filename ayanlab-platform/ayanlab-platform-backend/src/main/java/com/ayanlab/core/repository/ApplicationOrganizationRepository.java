package com.ayanlab.core.repository;

import com.ayanlab.core.entity.ApplicationOrganization;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.List;
import java.util.UUID;

/**
 * Database access for the organisations that use an application. Adds lookups by app and active flag,
 * an existence check for an app and organisation pair, and a count of active organisations for an app.
 *
 * @createdDate 2026-05-14
 * @updateDate 2026-11-18
 */
@Repository
public interface ApplicationOrganizationRepository extends JpaRepository<ApplicationOrganization, UUID> {
    boolean existsByAppIdAndOrgId(UUID appId, UUID orgId);

    long countByAppIdAndIsActiveTrue(UUID appId);

    List<ApplicationOrganization> findByIsActiveTrue();

    List<ApplicationOrganization> findByAppId(UUID appId);

    List<ApplicationOrganization> findByAppIdAndIsActiveTrue(UUID appId);
}
