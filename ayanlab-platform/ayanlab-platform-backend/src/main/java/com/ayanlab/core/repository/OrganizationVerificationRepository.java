package com.ayanlab.core.repository;

import com.ayanlab.core.entity.OrganizationVerification;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import com.ayanlab.core.enums.OrganizationVerificationStatus;

import java.util.List;
import java.util.Optional;
import java.util.UUID;

/**
 * Database access for organisation approval state.
 *
 * @createdDate 2026-12-21
 */
@Repository
public interface OrganizationVerificationRepository extends JpaRepository<OrganizationVerification, UUID> {
    Optional<OrganizationVerification> findByOrgId(UUID orgId);
    List<OrganizationVerification> findByStatusIn(java.util.Collection<OrganizationVerificationStatus> statuses);
}
