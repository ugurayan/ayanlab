package com.ayanlab.core.repository;

import com.ayanlab.core.entity.OrganizationUser;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.UUID;

/**
 * Database access for organisation memberships. Checks whether a user is already a member of an organisation.
 *
 * @createdDate 2026-05-14
 * @updateDate 2026-11-18
 */
@Repository
public interface OrganizationUserRepository extends JpaRepository<OrganizationUser, UUID> {
    boolean existsByUserIdAndOrgId(UUID userId, UUID orgId);
}
