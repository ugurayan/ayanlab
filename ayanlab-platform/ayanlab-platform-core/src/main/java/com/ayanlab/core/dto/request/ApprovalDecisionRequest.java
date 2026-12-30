package com.ayanlab.core.dto.request;

import jakarta.validation.constraints.NotBlank;

/**
 * Body of an approve, reject or request-changes action. decisionNote is required, so every
 * decision has a recorded reason.
 *
 * @createdDate 2026-05-14
 * @updateDate 2026-11-25
 */
public record ApprovalDecisionRequest(
        @NotBlank String decisionNote
) {
}
