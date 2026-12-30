package com.ayanlab.core.dto.request;

import jakarta.validation.constraints.NotBlank;

/**
 * Body for "forgot password or username": a single emailOrMobile field, so the user can use either.
 *
 * @createdDate 2026-05-14
 * @updateDate 2026-11-25
 */
public record ForgotRequest(
    @NotBlank String emailOrMobile
) {}

