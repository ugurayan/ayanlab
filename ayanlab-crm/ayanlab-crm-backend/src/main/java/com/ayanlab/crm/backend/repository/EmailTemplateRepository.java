package com.ayanlab.crm.backend.repository;

import com.ayanlab.crm.backend.domain.EmailTemplate;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.List;
import java.util.UUID;

@Repository
public interface EmailTemplateRepository extends JpaRepository<EmailTemplate, UUID> {
    List<EmailTemplate> findByOrgIdOrderByUpdatedAtDesc(UUID orgId);
}
