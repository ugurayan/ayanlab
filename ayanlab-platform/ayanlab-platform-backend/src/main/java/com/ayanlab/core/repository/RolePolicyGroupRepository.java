package com.ayanlab.core.repository;

import com.ayanlab.core.entity.RolePolicyGroup;
import org.springframework.data.jpa.repository.JpaRepository;

import java.util.Collection;
import java.util.List;
import java.util.UUID;

/**
 * Database access for role-to-policy-group links. Lists a role's active links, checks whether a link exists,
 * and lists links for several roles.
 *
 * @createdDate 2026-11-14
 * @updateDate 2026-11-18
 */
public interface RolePolicyGroupRepository extends JpaRepository<RolePolicyGroup, UUID> {

    List<RolePolicyGroup> findByRoleIdAndIsActiveTrue(UUID roleId);

    List<RolePolicyGroup> findByRoleIdInAndIsActiveTrue(Collection<UUID> roleIds);

    List<RolePolicyGroup> findByRoleId(UUID roleId);

    boolean existsByRoleIdAndPolicyGroupId(UUID roleId, UUID policyGroupId);
}
