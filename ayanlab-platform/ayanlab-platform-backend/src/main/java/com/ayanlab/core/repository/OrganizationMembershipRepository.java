package com.ayanlab.core.repository;

import com.ayanlab.core.entity.OrganizationMembership;
import com.ayanlab.core.enums.MembershipStatus;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.List;
import java.util.Optional;
import java.util.UUID;

/**
 * Database access for user-to-organisation memberships and join requests.
 *
 * @createdDate 2026-12-21
 */
@Repository
public interface OrganizationMembershipRepository extends JpaRepository<OrganizationMembership, UUID> {
    Optional<OrganizationMembership> findByUserIdAndOrgId(UUID userId, UUID orgId);
    List<OrganizationMembership> findByOrgIdAndStatus(UUID orgId, MembershipStatus status);
    List<OrganizationMembership> findByUserIdAndStatus(UUID userId, MembershipStatus status);
    List<OrganizationMembership> findByUserId(UUID userId);
    boolean existsByUserIdAndAgreementsAcceptedAtIsNotNull(UUID userId);
}
