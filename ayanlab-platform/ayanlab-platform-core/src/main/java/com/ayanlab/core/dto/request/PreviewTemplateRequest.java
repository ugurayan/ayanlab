package com.ayanlab.core.dto.request;

import jakarta.validation.constraints.NotBlank;

import java.util.Map;
import java.util.UUID;

/**
 * Body for rendering a template without sending it: app, language, parameter values, and
 * strictValidation (turns on strict checking of the parameters).
 *
 * @createdDate 2026-11-14
 * @updateDate 2026-11-25
 */
public record PreviewTemplateRequest(
        UUID appId,
        @NotBlank String templateCode,
        String language,
        Map<String, Object> params,
        Boolean strictValidation
) {
}

