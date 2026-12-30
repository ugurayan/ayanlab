package com.ayanlab.core.repository;

import com.ayanlab.core.entity.ApplicationUserType;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.UUID;

/**
 * Database access for the user types an application supports. Adds an existence check for an app and user type pair.
 *
 * @createdDate 2026-05-14
 * @updateDate 2026-11-18
 */
@Repository
public interface ApplicationUserTypeRepository extends JpaRepository<ApplicationUserType, UUID> {
    boolean existsByAppIdAndUserTypeId(UUID appId, UUID userTypeId);
}
