package com.ayanlab.core.dto.response;

import com.ayanlab.core.dto.EffectiveAuthorization;
import lombok.Builder;
import lombok.Data;

import java.util.List;
import java.util.UUID;

/**
 * Reply of the "who am I" endpoint: the user's basic details, the current app, profile and organisation,
 * the profiles the user can switch to, and their effective authorization.
 *
 * @createdDate 2026-11-16
 * @updateDate 2026-11-25
 */
@Data
@Builder
public class CurrentSessionResponse {
    private UUID userId;
    private String email;
    private String firstName;
    private String lastName;
    private String avatarUrl;
    private UUID appId;
    private UUID profileId;
    private UUID orgId;
    private List<ProfileSummary> profiles;
    private EffectiveAuthorization authorization;
    private Boolean emailVerified;
    private Boolean mobileVerified;
    private Boolean agreementsAccepted;

    @Data
    @Builder
    public static class ProfileSummary {
        private UUID id;
        private String profileSlug;
        private UUID organizationId;
        private Boolean isActive;
    }
}
