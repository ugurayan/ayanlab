package com.ayanlab.security.service;

import com.ayanlab.core.config.JwtConfig;
import com.ayanlab.core.dto.CoreContext;
import com.ayanlab.core.enums.ClientTypeEnum;
import com.ayanlab.core.dto.EffectiveAuthorization;
import com.ayanlab.core.entity.*;
import com.ayanlab.core.provider.ResourceScopeClaims;
import com.ayanlab.core.subscription.SubscriptionEntitlementService;
import com.ayanlab.security.authz.AuthzVersionChecker;
import io.jsonwebtoken.*;
import com.ayanlab.security.util.JwtSigningKeys;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import javax.crypto.SecretKey;
import java.time.Duration;
import java.util.*;
import java.util.stream.Collectors;

/**
 * Creates the platform's JWTs: the access token used on every request, and the refresh token used to
 * get a new access token.
 *
 * Access token claims: the app (aid, appKey), user (uid, email, phone, name), profile (pid), organisation
 * (oid), client type (platform), role and permission codes, policy groups, the authorization version (av)
 * and resource scopes. The token id (jti) equals the session id (sid), so logging out can blacklist that
 * session's tokens.
 * Refresh token claims: app, user, profile, organisation, type = refresh, and the session id. It carries no
 * permissions, so a refreshed access token gets fresh rights from the authorization data.
 * Lifetimes come from JwtConfig (values in seconds, converted to milliseconds for the token dates). The
 * defaults documented there are 1 day for web, 15 days for mobile and 60 days for refresh tokens; the
 * configuration can override them.
 *
 * @createdDate 2026-05-14
 * @updateDate 2026-12-12
 */
@Service
@RequiredArgsConstructor
public class JwtService {

    private final JwtConfig jwtConfig;
    private final com.ayanlab.security.service.JwtTokenParser jwtTokenParser;
    private final SubscriptionEntitlementService entitlements;

    public String generateAccessToken(User user, CoreContext context,
                                      Set<Role> roles, Set<Permission> permissions) {
        Set<String> roleCodes = roles != null
            ? roles.stream().map(Role::getCode).filter(Objects::nonNull).collect(Collectors.toCollection(LinkedHashSet::new))
            : Set.of();
        Set<String> permissionCodes = permissions != null
            ? permissions.stream().map(Permission::getCode).filter(Objects::nonNull).collect(Collectors.toCollection(LinkedHashSet::new))
            : Set.of();
        return generateAccessToken(user, context, roleCodes, permissionCodes, Set.of());
    }

    /**
     * Creates an access token from an EffectiveAuthorization (the normal path). A null authorization gives a
     * token with no roles or permissions. The authorization version and resource scopes are stored in the token,
     * so a later change can be detected (see AuthzVersionChecker).
     *
     * @createdDate 2026-05-14
     * @updateDate 2026-12-12
     */
    public String generateAccessToken(User user, CoreContext context, EffectiveAuthorization authorization) {
        if (authorization == null) {
            return generateAccessToken(user, context, Set.<Role>of(), Set.<Permission>of());
        }
        Map<String, Object> extraClaims = new HashMap<>();
        extraClaims.put("appKey", authorization.getAppCode());
        extraClaims.put(ResourceScopeClaims.CLAIM, ResourceScopeClaims.toClaim(authorization.getResourceScopes()));
        if (authorization.getAuthzVersion() != null) {
            extraClaims.put(AuthzVersionChecker.CLAIM, authorization.getAuthzVersion());
        }
        return buildAccessToken(
            user,
            context,
            authorization.getRoleCodes() != null ? authorization.getRoleCodes() : Set.of(),
            authorization.getPermissionCodes() != null ? authorization.getPermissionCodes() : Set.of(),
            authorization.getPolicyGroupCodes() != null ? authorization.getPolicyGroupCodes() : Set.of(),
            extraClaims
        );
    }

    public String generateAccessToken(User user, CoreContext context,
                                      Set<String> roleCodes, Set<String> permissionCodes, Set<String> policyGroupCodes) {
        return buildAccessToken(user, context, roleCodes, permissionCodes, policyGroupCodes, Map.of());
    }

    private String buildAccessToken(User user, CoreContext context,
                                    Set<String> roleCodes, Set<String> permissionCodes, Set<String> policyGroupCodes,
                                    Map<String, Object> extraClaims) {
        Map<String, Object> claims = new HashMap<>(extraClaims);
        // Subscription access for this org and app (entStatus, entEndsAt). Apps read it from the token.
        claims.putAll(entitlements.tokenClaims(context.getOrgId(), context.getAppId()));
        claims.put("aid", context.getAppId() != null ? context.getAppId().toString() : null);
        claims.put("uid", user.getId().toString());
        claims.put("pid", context.getProfileId() != null ? context.getProfileId().toString() : null);
        claims.put("oid", context.getOrgId() != null ? context.getOrgId().toString() : null);
        claims.put("profileId", context.getProfileId() != null ? context.getProfileId().toString() : null);
        claims.put("orgId", context.getOrgId() != null ? context.getOrgId().toString() : null);
        claims.put("ev", Boolean.TRUE.equals(user.getIsEmailVerified()));
        claims.put("mv", Boolean.TRUE.equals(user.getIsMobileVerified()));
        claims.put("email", user.getEmail());
        claims.put("phone", user.getMobile());
        claims.put("firstName", user.getFirstName());
        claims.put("lastName", user.getLastName());
        claims.put("platform", context.getClientType() != null ? context.getClientType().name() : ClientTypeEnum.Web.name());
        claims.put("roles", roleCodes != null ? new ArrayList<>(roleCodes) : List.of());
        claims.put("permissions", permissionCodes != null ? new ArrayList<>(permissionCodes) : List.of());
        claims.put("policyGroups", policyGroupCodes != null ? new ArrayList<>(policyGroupCodes) : List.of());
        Object sid = claims.get("sid");
        String jti = sid != null && !sid.toString().isBlank()
                ? sid.toString()
                : UUID.randomUUID().toString();
        claims.putIfAbsent("sid", jti);

        return Jwts.builder()
            .setClaims(claims)
            .setId(jti)
            .setSubject(user.getId().toString())
            .setIssuedAt(new Date())
            .setExpiration(new Date(System.currentTimeMillis() + accessTokenExpiryMillis(context)))
            .signWith(getSigningKey())
            .compact();
    }

    public String generateAccessToken(
            User user,
            CoreContext context,
            EffectiveAuthorization authorization,
            String sessionId
    ) {
        if (authorization == null) {
            Map<String, Object> extra = new HashMap<>();
            if (sessionId != null) {
                extra.put("sid", sessionId);
            }
            return buildAccessToken(user, context, Set.of(), Set.of(), Set.of(), extra);
        }
        Map<String, Object> extraClaims = new HashMap<>();
        extraClaims.put("appKey", authorization.getAppCode());
        extraClaims.put(ResourceScopeClaims.CLAIM, ResourceScopeClaims.toClaim(authorization.getResourceScopes()));
        if (authorization.getAuthzVersion() != null) {
            extraClaims.put(AuthzVersionChecker.CLAIM, authorization.getAuthzVersion());
        }
        if (sessionId != null && !sessionId.isBlank()) {
            extraClaims.put("sid", sessionId);
        }
        return buildAccessToken(
            user,
            context,
            authorization.getRoleCodes() != null ? authorization.getRoleCodes() : Set.of(),
            authorization.getPermissionCodes() != null ? authorization.getPermissionCodes() : Set.of(),
            authorization.getPolicyGroupCodes() != null ? authorization.getPolicyGroupCodes() : Set.of(),
            extraClaims
        );
    }

    /**
     * Old token format kept for compatibility. It is deprecated.
     * Difference: it stores role and permission IDs, not codes, and it sets no token id or session id. Checks
     * that use codes (for example @RequirePermission) will not match tokens created this way. Use
     * generateAccessToken for new code.
     *
     * @createdDate 2026-05-14
     * @updateDate 2026-12-12
     */
    @Deprecated
    public String generateAccessTokenLegacy(User user, CoreContext context,
                                       Set<Role> roles, Set<Permission> permissions) {
        Map<String, Object> claims = new HashMap<>();
        claims.put("aid", context.getAppId() != null ? context.getAppId().toString() : null);
        claims.put("uid", user.getId().toString());
        claims.put("pid", context.getProfileId() != null ? context.getProfileId().toString() : null);
        claims.put("oid", context.getOrgId() != null ? context.getOrgId() .toString() : null);
        claims.put("email", user.getEmail());
        claims.put("phone", user.getMobile());
        claims.put("firstName", user.getFirstName());
        claims.put("lastName", user.getLastName());
        claims.put("platform", context.getClientType() != null ? context.getClientType().name() : ClientTypeEnum.Web.name());
        claims.put("roles", roles != null? roles.stream().map(Role::getId).collect(Collectors.toList()):null);
        claims.put("permissions", permissions != null? permissions.stream().map(Permission::getId).collect(Collectors.toList()):null);

        return Jwts.builder()
            .setClaims(claims)
            .setSubject(user.getId().toString())
            .setIssuedAt(new Date())
            .setExpiration(new Date(System.currentTimeMillis() + accessTokenExpiryMillis(context)))
            .signWith(getSigningKey())
            .compact();
    }

    public String generateRefreshToken(User user, CoreContext context) {
        return generateRefreshToken(user, context, UUID.randomUUID().toString());
    }

    /**
     * Creates a refresh token for one session. The session id becomes both the token id and the sid claim.
     * A new random session id is used when none is given.
     *
     * @createdDate 2026-05-14
     * @updateDate 2026-12-12
     */
    public String generateRefreshToken(User user, CoreContext context, String sessionId) {
        String sid = sessionId != null && !sessionId.isBlank() ? sessionId : UUID.randomUUID().toString();
        return Jwts.builder()
                .setId(sid)
                .setSubject(user.getId().toString())
                .claim("aid", context.getAppId() != null ? context.getAppId().toString() : null)
                .claim("uid", user.getId().toString())
                .claim("pid", context.getProfileId() != null ? context.getProfileId().toString() : null)
                .claim("oid", context.getOrgId() != null ? context.getOrgId().toString() : null)
                .claim("type", "refresh")
                .claim("sid", sid)
                .claim("platform", context.getClientType() != null ? context.getClientType().name() : ClientTypeEnum.Web.name())
                .setIssuedAt(new Date())
                .setExpiration(new Date(System.currentTimeMillis() + secondsToMillis(jwtConfig.getRefreshTokenExpiry())))
                .signWith(getSigningKey())
                .compact();
    }

    /**
     * Returns the session id of a token: the sid claim when present, otherwise the token id.
     *
     * @createdDate 2026-05-14
     * @updateDate 2026-12-12
     */
    public String sessionIdFromToken(String token) {
        Claims claims = parseToken(token);
        Object sid = claims.get("sid");
        if (sid != null && !sid.toString().isBlank()) {
            return sid.toString();
        }
        return claims.getId();
    }

    /**
     * Returns how long the token is still valid, for example to keep a blacklist entry only as long as the
     * token could be used. Falls back to one hour when the token has no expiry.
     *
     * @createdDate 2026-05-14
     * @updateDate 2026-12-12
     */
    public Duration remainingTtl(String token) {
        Claims claims = parseToken(token);
        Date exp = claims.getExpiration();
        if (exp == null) {
            return Duration.ofHours(1);
        }
        long ms = exp.getTime() - System.currentTimeMillis();
        return ms > 0 ? Duration.ofMillis(ms) : Duration.ofSeconds(1);
    }

    public Duration refreshTokenTtl() {
        return Duration.ofSeconds(jwtConfig.getRefreshTokenExpiry());
    }

    /**
     * Returns the access-token lifetime for the request's client: mobile clients get the longer mobile
     * lifetime, everyone else the web lifetime.
     *
     * @createdDate 2026-05-14
     * @updateDate 2026-12-12
     */
    private long accessTokenExpiryMillis(CoreContext context) {
        long seconds = context.getClientType() != null && context.getClientType().equals(ClientTypeEnum.Mobile)
                ? jwtConfig.getAccessTokenExpiryForMobile()
                : jwtConfig.getAccessTokenExpiryForWeb();
        return secondsToMillis(seconds);
    }

    private static long secondsToMillis(long seconds) {
        return seconds * 1000L;
    }

    public Claims parseToken(String token) {
        return jwtTokenParser.parseToken(token);
    }

    public boolean isTokenValid(String token) {
        return jwtTokenParser.isTokenValid(token);
    }

    private SecretKey getSigningKey() {
        return JwtSigningKeys.hmacShaKeyFromSecret(jwtConfig.getSecret());
    }

    /**
     * Build a CoreContext object from a JWT (access or refresh). Extracts known claims and maps platform to ClientTypeEnum.
     */
    public CoreContext buildCoreContextFromToken(String token) {
        return jwtTokenParser.buildCoreContextFromToken(token);
    }

    /**
     * Validates a refresh token against the user and context, then returns a new access and refresh token
     * pair for the same session.
     *
     * Checks, in order: the token parses and is signed correctly; its type is refresh; its subject is this user;
     * and, when the token has an app id, that it matches the request's app. Any failure throws JwtException.
     * The session id is kept, so the session stays the same across refreshes.
     *
     * @createdDate 2026-05-14
     * @updateDate 2026-12-12
     */
    public Map<String, String> refreshTokensIfValid(String refreshToken, User user, CoreContext context, Set<Role> roles, Set<Permission> permissions) {
        // Validate and parse
        Claims claims = parseToken(refreshToken);
        // Ensure it's a refresh token
        String type = (claims.get("type") != null) ? claims.get("type").toString() : "";
        if (!"refresh".equalsIgnoreCase(type)) throw new JwtException("Provided token is not a refresh token");
        // Ensure subject matches user
        String subj = claims.getSubject();
        if (subj == null || !subj.equals(user.getId().toString())) throw new JwtException("Refresh token subject does not match user");
        // Optionally ensure app id matches
        Object aid = claims.get("aid");
        if (aid != null && context.getAppId() != null && !aid.toString().equals(context.getAppId().toString())) {
            throw new JwtException("Refresh token app id does not match context");
        }

        String sessionId = sessionIdFromToken(refreshToken);
        String newAccess = generateAccessToken(user, context, roles, permissions);
        // Re-bind access jti/sid via refresh path in AuthService; keep map for compatibility.
        String newRefresh = generateRefreshToken(user, context, sessionId);
        Map<String, String> out = new HashMap<>();
        out.put("accessToken", newAccess);
        out.put("refreshToken", newRefresh);
        out.put("sessionId", sessionId);
        return out;
    }
}
