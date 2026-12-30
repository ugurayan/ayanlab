package com.ayanlab.core.repository;

import com.ayanlab.core.entity.Menu;
import org.springframework.data.jpa.repository.JpaRepository;

import java.util.Collection;
import java.util.List;
import java.util.Optional;
import java.util.UUID;

/**
 * Database access for menu items. Finds a menu by app and code, and lists an app's active menus by sort
 * order and code, optionally only some codes.
 *
 * @createdDate 2026-11-14
 * @updateDate 2026-11-18
 */
public interface MenuRepository extends JpaRepository<Menu, UUID> {
    Optional<Menu> findByAppIdAndCode(UUID appId, String code);

    List<Menu> findByAppIdAndIsActiveTrueOrderBySortOrderAscCodeAsc(UUID appId);

    List<Menu> findByAppIdAndCodeInAndIsActiveTrueOrderBySortOrderAscCodeAsc(UUID appId, Collection<String> codes);
}
