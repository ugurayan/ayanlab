package com.ayanlab.core.repository;

import com.ayanlab.core.entity.LoginHistory;
import org.springframework.data.jpa.repository.JpaRepository;

import java.util.List;
import java.util.UUID;

/**
 * Database access for the login history. Lists a user's sign-in attempts, newest first.
 *
 * @createdDate 2026-11-16
 * @updateDate 2026-11-18
 */
public interface LoginHistoryRepository extends JpaRepository<LoginHistory, UUID> {
    List<LoginHistory> findByUserIdOrderByLoginAtDesc(UUID userId);
}