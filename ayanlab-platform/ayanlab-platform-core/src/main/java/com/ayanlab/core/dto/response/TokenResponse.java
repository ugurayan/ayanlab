package com.ayanlab.core.dto.response;

import lombok.*;
import java.util.List;
import java.util.Map;
import java.util.UUID;
import com.fasterxml.jackson.annotation.JsonInclude;
import com.fasterxml.jackson.annotation.JsonIgnoreProperties;
import com.fasterxml.jackson.annotation.JsonProperty;


/**
 * Reply of sign-in and refresh: the access and refresh tokens with their expiry times, the user and
 * the selected app, profile and organisation, roles and permissions, and an access summary for the UI.
 *
 * @createdDate 2026-05-14
 * @updateDate 2026-11-25
 */
@Data @Builder
@SuppressWarnings("unused")
@JsonInclude(JsonInclude.Include.NON_NULL)
@JsonIgnoreProperties(ignoreUnknown = true)
public class TokenResponse {
    @JsonProperty("accessToken")
    private String accessToken;

    @JsonProperty("expiresTokenAt")
    private Long expiresTokenAt;

    @JsonProperty("refreshToken")
    private String refreshToken;

    @JsonProperty("expiresRefreshTokenAt")
    private Long expiresRefreshTokenAt;

    @JsonProperty("user")
    private UserDetails user;

    @JsonProperty("userId")
    private UUID userId;

    @JsonProperty("appId")
    private UUID appId;

    @JsonProperty("profileId")
    private UUID profileId;

    @JsonProperty("orgId")
    private UUID orgId;

    @JsonProperty("roles")
    private List<UUID> roles;

    @JsonProperty("permissions")
    private List<UUID> permissions;

    @JsonProperty("additionalInfo")
    private Map<String, Object> additionalInfo;

    @JsonProperty("access")
    private AccessSummary access;
}
