package com.ayanlab.core.repository;

import com.ayanlab.core.entity.OrganizationVerificationEvent;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.List;
import java.util.UUID;

/**
 * Database access for the organisation approval history.
 *
 * @createdDate 2026-12-21
 */
@Repository
public interface OrganizationVerificationEventRepository extends JpaRepository<OrganizationVerificationEvent, UUID> {
    List<OrganizationVerificationEvent> findByOrgIdOrderByCreatedAtAsc(UUID orgId);
}
