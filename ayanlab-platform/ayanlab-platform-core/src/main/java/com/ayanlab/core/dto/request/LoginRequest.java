package com.ayanlab.core.dto.request;

import jakarta.validation.constraints.*;
import lombok.Data;
import java.util.UUID;

/**
 * Body for sign-in: email or phone, app key, and optional organisation and profile selection.
 *
 * @createdDate 2026-05-14
 * @updateDate 2026-11-25
 */
@Data
public class LoginRequest {
    private String email;
    private String phone;
    @NotBlank private String password;
    /** Optional when X-App-Id header is present */
    private String appKey;
    private UUID orgId;
    /** Pick profile when user has multiple in the same app. */
    private UUID profileId;
    private String profileSlug;
}
