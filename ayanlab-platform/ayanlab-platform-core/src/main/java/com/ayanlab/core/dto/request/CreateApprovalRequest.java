package com.ayanlab.core.dto.request;

import com.ayanlab.core.enums.ApprovalSubjectTypeEnum;
import com.ayanlab.core.enums.ApprovalTypeEnum;
import jakarta.validation.constraints.NotNull;

import java.util.UUID;

/**
 * Body for opening an approval request for an organisation, with an optional note explaining it.
 *
 * @createdDate 2026-11-14
 * @updateDate 2026-11-25
 */
public record CreateApprovalRequest(
        @NotNull ApprovalSubjectTypeEnum subjectType,
        @NotNull UUID subjectId,
        UUID organizationId,
        @NotNull ApprovalTypeEnum approvalType,
        String decisionNote
) {
}
