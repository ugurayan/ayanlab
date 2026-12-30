package com.ayanlab.core.dto.request;

import jakarta.validation.constraints.NotBlank;

/**
 * Body for setting a new password with the token from the "forgot password" email.
 *
 * @createdDate 2026-05-14
 * @updateDate 2026-11-25
 */
public record ResetPasswordRequest(
    @NotBlank String token,
    @NotBlank String newPassword
) {}

