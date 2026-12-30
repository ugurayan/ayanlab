package com.ayanlab.security.authz;

import java.util.UUID;

/**
 * Checks whether an access token's authorization data is still current.
 *
 * Why: when a role or permission changes, tokens issued earlier still carry the old rights. The token
 * carries a version claim (av = appVersion.profileVersion). If the current version is different, the
 * token is treated as stale, so the change takes effect without waiting for the token to expire.
 * How: isCurrent() compares the token's version with currentVersion(). If the version is unknown, the
 * token is accepted. A stale token is marked with the X-Authz-Stale response header, so the client knows
 * to refresh.
 *
 * @createdDate 2026-11-18
 * @updateDate 2026-11-18
 */
public interface AuthzVersionChecker {

    String CLAIM = "av";

    /** Response header set when a token was rejected as stale; clients should refresh their token. */
    String STALE_HEADER = "X-Authz-Stale";

    /** @return the current version for the app/profile pair, or {@code null} when unknown (treated as current). */
    String currentVersion(String appCode, UUID profileId);

    default boolean isCurrent(String appCode, UUID profileId, String tokenVersion) {
        if (tokenVersion == null || appCode == null || profileId == null) {
            return true;
        }
        String current = currentVersion(appCode, profileId);
        return current == null || current.equals(tokenVersion);
    }

    static String format(Long appVersion, Long profileVersion) {
        return (appVersion != null ? appVersion : 0L) + "." + (profileVersion != null ? profileVersion : 0L);
    }
}
