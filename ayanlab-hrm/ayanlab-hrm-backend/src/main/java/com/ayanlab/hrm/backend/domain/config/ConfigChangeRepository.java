package com.ayanlab.hrm.backend.domain.config;

import java.util.List;
import java.util.UUID;
import org.springframework.data.jpa.repository.JpaRepository;

public interface ConfigChangeRepository extends JpaRepository<ConfigChangeEntity, UUID> {

    List<ConfigChangeEntity> findByStatusOrderByCreatedAtDesc(String status);
}
