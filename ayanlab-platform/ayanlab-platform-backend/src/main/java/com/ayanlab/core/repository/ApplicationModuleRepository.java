package com.ayanlab.core.repository;

import com.ayanlab.core.entity.ApplicationModule;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.List;
import java.util.UUID;

/**
 * Database access for the modules an application uses. Standard CRUD comes from JpaRepository. Adds
 * lookups by app, by active flag, and an existence check for an app and module pair.
 *
 * @createdDate 2026-05-14
 * @updateDate 2026-11-18
 */
@Repository
public interface ApplicationModuleRepository extends JpaRepository<ApplicationModule, UUID> {
    boolean existsByAppIdAndModuleId(UUID appId, UUID moduleId);

    List<ApplicationModule> findByIsActiveTrue();

    List<ApplicationModule> findByAppId(UUID appId);

    List<ApplicationModule> findByAppIdAndIsActiveTrue(UUID appId);
}
