package com.ayanlab.core.dto.request;

import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.NotNull;
import java.util.UUID;

/**
 * Body for confirming a one-time code (email or SMS) for a user.
 *
 * @createdDate 2026-05-14
 * @updateDate 2026-11-25
 */
public record ConfirmCodeRequest(
    @NotNull UUID userId,
    @NotBlank String code
) {}

