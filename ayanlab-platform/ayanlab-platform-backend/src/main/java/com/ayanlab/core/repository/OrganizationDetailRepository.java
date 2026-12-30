package com.ayanlab.core.repository;

import com.ayanlab.core.entity.OrganizationDetail;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.UUID;

/**
 * Database access for organisation detail values. Checks whether a detail key exists for an organisation.
 *
 * @createdDate 2026-05-14
 * @updateDate 2026-11-18
 */
@Repository
public interface OrganizationDetailRepository extends JpaRepository<OrganizationDetail, UUID> {
    boolean existsByOrganizationIdAndDetailKey(UUID organizationId, String detailKey);
}
