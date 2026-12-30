package com.ayanlab.core.dto;

import lombok.*;

import java.util.*;

/**
 * What one profile may do in one app: its roles, permission codes, policy groups, resource scopes
 * and the authorization version.
 *
 * Produced by the platform (for example by the effective-authorization endpoint) and stored in the
 * authorization cache as a ProfileAuthzSnapshot. Sets keep insertion order for stable output.
 *
 * @createdDate 2026-11-14
 * @updateDate 2026-11-25
 */
@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class EffectiveAuthorization {

    private UUID profileId;
    private UUID appId;
    private String appCode;
    private UUID organizationId;

    /** {@code "{appVersion}.{profileVersion}"}; see {@code AuthzVersionChecker}. */
    private String authzVersion;

    @Builder.Default
    private Set<String> roleCodes = new LinkedHashSet<>();

    @Builder.Default
    private Set<String> permissionCodes = new LinkedHashSet<>();

    @Builder.Default
    private Set<String> policyGroupCodes = new LinkedHashSet<>();

    @Builder.Default
    private List<ResourceScopeDto> resourceScopes = new ArrayList<>();
}
