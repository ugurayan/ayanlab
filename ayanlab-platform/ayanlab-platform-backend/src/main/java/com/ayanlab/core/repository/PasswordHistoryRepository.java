package com.ayanlab.core.repository;

import com.ayanlab.core.entity.PasswordHistory;
import org.springframework.data.jpa.repository.JpaRepository;

import java.util.List;
import java.util.UUID;

/**
 * Database access for password history. Lists a user's previous passwords, newest first.
 *
 * @createdDate 2026-11-16
 * @updateDate 2026-11-18
 */
public interface PasswordHistoryRepository extends JpaRepository<PasswordHistory, UUID> {
    List<PasswordHistory> findByUserIdOrderByChangedAtDesc(UUID userId);
}