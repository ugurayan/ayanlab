package com.ayanlab.core.repository;

import com.ayanlab.core.entity.PolicyGroup;
import org.springframework.data.jpa.repository.JpaRepository;

import java.util.List;
import java.util.Optional;
import java.util.UUID;

/**
 * Database access for policy groups. Finds a group by app and code, and lists an app's active groups by code.
 *
 * @createdDate 2026-11-14
 * @updateDate 2026-11-18
 */
public interface PolicyGroupRepository extends JpaRepository<PolicyGroup, UUID> {

    Optional<PolicyGroup> findByAppIdAndCode(UUID appId, String code);

    List<PolicyGroup> findByAppIdAndIsActiveTrueOrderByCodeAsc(UUID appId);
}
