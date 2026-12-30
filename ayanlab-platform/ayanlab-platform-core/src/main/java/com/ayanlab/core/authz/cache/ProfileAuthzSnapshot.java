package com.ayanlab.core.authz.cache;

import com.fasterxml.jackson.annotation.JsonIgnoreProperties;

import java.time.Instant;
import java.util.List;
import java.util.UUID;

/**
 * Immutable, JSON-serialisable copy of a profile's grants as stored in the cache.
 *
 * Fields: profileId, sorted permission codes, roles, policy groups, the authz version used for
 * invalidation, and expiresAt. Unknown JSON fields are ignored so older and newer cache
 * entries can coexist during a deployment.
 *
 * @createdDate 2026-11-26
 * @updateDate 2026-11-26
 */
@JsonIgnoreProperties(ignoreUnknown = true)
public record ProfileAuthzSnapshot(
        UUID profileId,
        List<String> permissions,
        List<String> roles,
        List<String> policyGroups,
        String authzVersion,
        Instant expiresAt) {
}
