package com.ayanlab.crm.backend.repository;

import com.ayanlab.crm.backend.domain.FormSubmission;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.List;
import java.util.Optional;
import java.util.UUID;

@Repository
public interface FormSubmissionRepository extends JpaRepository<FormSubmission, UUID> {
    List<FormSubmission> findByOrgIdAndFormIdOrderByCreatedAtDesc(UUID orgId, UUID formId);
}
