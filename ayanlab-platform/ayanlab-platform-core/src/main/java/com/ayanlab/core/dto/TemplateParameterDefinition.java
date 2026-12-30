package com.ayanlab.core.dto;

import jakarta.validation.constraints.NotBlank;

/**
 * Describes one parameter of an email or SMS template: its name, type, whether it is required, a
 * default value and a description. Used to validate template parameters before sending.
 *
 * @createdDate 2026-11-14
 * @updateDate 2026-11-25
 */
public record TemplateParameterDefinition(
        @NotBlank String name,
        @NotBlank String type,
        boolean required,
        String defaultValue,
        String description
) {
}

