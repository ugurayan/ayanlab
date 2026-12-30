package com.ayanlab.core.repository;

import com.ayanlab.core.entity.LogError;
import org.springframework.data.jpa.repository.JpaRepository;

import java.util.List;
import java.util.UUID;

/**
 * Database access for the error log. Lists entries by status, newest first.
 *
 * @createdDate 2026-11-16
 * @updateDate 2026-11-18
 */
public interface LogErrorRepository extends JpaRepository<LogError, UUID> {
    List<LogError> findByStatusOrderByCreatedAtDesc(String status);
}