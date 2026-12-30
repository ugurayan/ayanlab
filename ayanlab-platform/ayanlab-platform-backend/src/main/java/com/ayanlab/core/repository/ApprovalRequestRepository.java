package com.ayanlab.core.repository;

import com.ayanlab.core.enums.ApprovalStatusEnum;
import com.ayanlab.core.enums.ApprovalSubjectTypeEnum;
import com.ayanlab.core.entity.ApprovalRequest;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.List;
import java.util.UUID;

/**
 * Database access for approval requests. Adds lookups by subject, organisation and status, newest first.
 *
 * @createdDate 2026-11-14
 * @updateDate 2026-11-25
 */
@Repository
public interface ApprovalRequestRepository extends JpaRepository<ApprovalRequest, UUID> {

    List<ApprovalRequest> findBySubjectTypeAndSubjectIdAndIsActiveTrueOrderByUpdatedAtDesc(
            ApprovalSubjectTypeEnum subjectType, UUID subjectId);

    List<ApprovalRequest> findByOrganizationIdAndIsActiveTrueOrderByUpdatedAtDesc(UUID organizationId);

    List<ApprovalRequest> findByStatusAndIsActiveTrueOrderByUpdatedAtDesc(ApprovalStatusEnum status);

    List<ApprovalRequest> findBySubjectTypeAndSubjectIdAndStatusAndIsActiveTrueOrderByUpdatedAtDesc(
            ApprovalSubjectTypeEnum subjectType, UUID subjectId, ApprovalStatusEnum status);

    List<ApprovalRequest> findByOrganizationIdAndStatusAndIsActiveTrueOrderByUpdatedAtDesc(
            UUID organizationId, ApprovalStatusEnum status);
}
