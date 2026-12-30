package com.ayanlab.core.dto.request;

import jakarta.validation.constraints.*;
import lombok.Data;

/**
 * Body for exchanging a refresh token for a new access token, with the app key the token belongs to.
 *
 * @createdDate 2026-05-14
 * @updateDate 2026-11-25
 */
@Data
public class RefreshTokenRequest {
    @NotBlank private String refreshToken;
    /** Optional when X-App-Id header is present */
    private String appKey;
}
