package com.ayanlab.core.repository;

import com.ayanlab.core.entity.App;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.repository.JpaRepository;
import java.util.*;

/**
 * Database access for applications (products). Adds lookup by code (used in sign-in requests and tokens) and
 * case-insensitive searches by code and name.
 *
 * @createdDate 2026-05-14
 * @updateDate 2026-11-18
 */
public interface AppRepository extends JpaRepository<App, UUID> {
    Optional<App> findByCode(String code);

    Page<App> findByCodeContainingIgnoreCaseAndNameContainingIgnoreCase(String code, String name, Pageable pageable);

    Page<App> findByCodeContainingIgnoreCase(String code, Pageable pageable);

    Page<App> findByNameContainingIgnoreCase(String name, Pageable pageable);
}
