package com.ayanlab.core.dto.request;

import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.NotNull;
import java.util.UUID;

/**
 * Body for changing a password while signed in: the user id, the old password and the new one.
 *
 * @createdDate 2026-05-14
 * @updateDate 2026-11-25
 */
public record ChangePasswordRequest(
    @NotNull UUID userId,
    @NotBlank String oldPassword,
    @NotBlank String newPassword
) {}

