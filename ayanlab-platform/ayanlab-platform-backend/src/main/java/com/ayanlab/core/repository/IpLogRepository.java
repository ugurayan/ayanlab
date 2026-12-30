package com.ayanlab.core.repository;

import com.ayanlab.core.entity.IpLog;
import org.springframework.data.jpa.repository.JpaRepository;

import java.util.List;
import java.util.UUID;

/**
 * Database access for the IP log. Lists entries by IP address or by user, newest first.
 *
 * @createdDate 2026-11-16
 * @updateDate 2026-11-18
 */
public interface IpLogRepository extends JpaRepository<IpLog, UUID> {
    List<IpLog> findByIpAddressOrderByLoggedAtDesc(String ipAddress);

    List<IpLog> findByUserIdOrderByLoggedAtDesc(UUID userId);
}