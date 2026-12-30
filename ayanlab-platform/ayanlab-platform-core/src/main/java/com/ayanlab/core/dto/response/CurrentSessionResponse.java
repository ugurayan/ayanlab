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
    /** The user's mobile number (E.164), for the signed-in user's own profile page. */
    private String mobile;
    /** Name and identity confirmed by a reviewer (or by the seed for demo accounts). */
    private Boolean identityVerified;
    /** The current app profile is approved (registration status Approved). */
    private Boolean profileApproved;
    /** The user record's audit fields. */
    private java.time.Instant createdAt;
    private java.time.Instant updatedAt;

    @Data
    @Builder
    public static class ProfileSummary {
        private UUID id;
        private String profileSlug;
        private UUID organizationId;
        private Boolean isActive;
    }
}
