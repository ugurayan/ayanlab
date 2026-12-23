package com.ayanlab.core.repository;

import com.ayanlab.core.entity.Role;
import org.springframework.data.jpa.repository.JpaRepository;
import java.util.List;
import java.util.*;

/**
 * Database access for roles. Finds a role by code, by app and code for the whole app (organisation id null),
 * and lists roles in several ways, including the platform-wide roles of no app.
 *
 * @createdDate 2026-05-14
 * @updateDate 2026-11-18
 */
public interface RoleRepository extends JpaRepository<Role, UUID> {
    Optional<Role> findFirstByCode(String code);

    Optional<Role> findFirstByAppIdAndCodeAndOrganizationIdIsNull(UUID appId, String code);

    List<Role> findByAppIdIsNull();

    List<Role> findByAppIdOrderByCodeAsc(UUID appId);

    List<Role> findByIsActiveTrueOrderByCodeAsc();

    java.util.Optional<Role> findByCode(String code);

    List<Role> findAllByOrderByCodeAsc();

    List<Role> findByIdInAndIsActiveTrueOrderByCodeAsc(Collection<UUID> ids);

    List<Role> findByIdInOrderByCodeAsc(Collection<UUID> ids);
}
