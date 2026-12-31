package com.ayanlab.security.filter;

import com.ayanlab.core.constant.ApiClientHeaders;
import com.ayanlab.core.session.DeviceSessionPort;
import com.ayanlab.core.subscription.EntitlementClaims;
import org.springframework.beans.factory.annotation.Value;
import java.time.Instant;
import com.ayanlab.security.service.JwtTokenParser;
import com.ayanlab.core.provider.AppSecurityContext;
import com.ayanlab.core.provider.ResourceScopeClaims;
import com.ayanlab.security.authz.AuthzVersionChecker;
import io.jsonwebtoken.Claims;
import jakarta.servlet.*;
import jakarta.servlet.http.*;
import lombok.RequiredArgsConstructor;
import org.springframework.beans.factory.ObjectProvider;
import org.springframework.security.authentication.UsernamePasswordAuthenticationToken;
import org.springframework.security.core.authority.SimpleGrantedAuthority;
import org.springframework.security.core.context.*;
import org.springframework.stereotype.Component;
import org.springframework.web.filter.OncePerRequestFilter;
import java.io.IOException;
import java.util.*;

/**
 * Authenticates each request from its JWT and fills the security context.
 *
 * Steps:
 * 1. Read the token from the Authorization: Bearer header or the X-Client-Token header.
 * 2. Validate its signature and expiry (JwtTokenParser). An invalid token means anonymous, not an error.
 * 3. If its access id (jti or session id) is on the logout blacklist, the caller is treated as anonymous.
 * 4. If its authz version is stale (see AuthzVersionChecker), the caller is treated as anonymous and the
 *    response carries X-Authz-Stale.
 * 5. Build Spring authorities (roles as ROLE_x, permissions as-is) and the AppSecurityContext for the
 *    request, then clear the context in a finally block.
 *
 * shouldNotFilter() skips public auth routes such as /{product}/api/auth/** and the public signup and
 * HRM login routes, which have no token yet.
 *
 * @createdDate 2026-05-14
 * @updateDate 2026-12-12
 */
@Component
@RequiredArgsConstructor
public class JwtAuthenticationFilter extends OncePerRequestFilter {

    private final JwtTokenParser jwtService;
    private final ObjectProvider<AuthzVersionChecker> authzVersionChecker;
    private final ObjectProvider<DeviceSessionPort> deviceSessionPort;

    /**
     * Comma-separated app codes whose backend refuses requests when the organisation has no active
     * subscription (see EntitlementClaims). Empty by default, so nothing is enforced until an app opts in.
     */
    @Value("${ayanlab.subscription.enforced-apps:}")
    private String enforcedAppsRaw;

    @Override
    protected void doFilterInternal(HttpServletRequest request, HttpServletResponse response,
                                     FilterChain chain) throws ServletException, IOException {
        String token = resolveAccessToken(request);
        if (token == null) {
            chain.doFilter(request, response);
            return;
        }
        if (!jwtService.isTokenValid(token)) {
            chain.doFilter(request, response);
            return;
        }

        Claims claims = jwtService.parseToken(token);
        DeviceSessionPort sessions = deviceSessionPort.getIfAvailable();
        if (sessions != null) {
            String jti = claims.getId();
            Object sid = claims.get("sid");
            if ((jti != null && sessions.isAccessBlacklisted(jti))
                    || (sid != null && sessions.isAccessBlacklisted(sid.toString()))) {
                chain.doFilter(request, response);
                return;
            }
        }

        String userId = claims.getSubject();
        String profileId = firstNonBlank(
            claims.get("profileId", String.class),
            claims.get("pid", String.class)
        );
        String appKey = claims.get("appKey", String.class);
        String orgId = firstNonBlank(
            claims.get("orgId", String.class),
            claims.get("oid", String.class)
        );

        AuthzVersionChecker versionChecker = authzVersionChecker.getIfAvailable();
        if (versionChecker != null && profileId != null
                && !versionChecker.isCurrent(appKey, UUID.fromString(profileId), claims.get(AuthzVersionChecker.CLAIM, String.class))) {
            response.setHeader(AuthzVersionChecker.STALE_HEADER, "true");
            chain.doFilter(request, response);
            return;
        }

        if (orgId != null && enforces(appKey) && !isPlatformPath(request.getRequestURI())
                && !subscriptionAllows(claims)) {
            writeSubscriptionRequired(response, claims);
            return;
        }

        List<String> roles = toStringList(claims.get("roles"));
        List<String> permissions = toStringList(claims.get("permissions"));
        List<String> policyGroups = toStringList(claims.get("policyGroups"));

        List<SimpleGrantedAuthority> authorities = new ArrayList<>();
        if (roles != null) roles.forEach(r -> authorities.add(new SimpleGrantedAuthority("ROLE_" + r)));
        if (permissions != null) permissions.forEach(p -> authorities.add(new SimpleGrantedAuthority(p)));

        SecurityContextHolder.getContext().setAuthentication(
            new UsernamePasswordAuthenticationToken(userId, null, authorities));

        AppSecurityContext.set(AppSecurityContext.AppContext.builder()
            .userId(UUID.fromString(userId))
            .profileId(profileId != null ? UUID.fromString(profileId) : null)
            .appKey(appKey)
            .orgId(orgId != null ? UUID.fromString(orgId) : null)
            .roles(new HashSet<>(roles != null ? roles : List.of()))
            .permissions(new HashSet<>(permissions != null ? permissions : List.of()))
            .policyGroups(new HashSet<>(policyGroups != null ? policyGroups : List.of()))
            .authzVersion(claims.get(AuthzVersionChecker.CLAIM, String.class))
            .resourceScopes(ResourceScopeClaims.fromClaim(claims.get(ResourceScopeClaims.CLAIM)))
            .entitlementStatus(claims.get(EntitlementClaims.STATUS, String.class))
            .emailVerified(claims.get("ev", Boolean.class))
            .mobileVerified(claims.get("mv", Boolean.class))
            .build());

        try { chain.doFilter(request, response); }
        finally { AppSecurityContext.clear(); }
    }

    /**
     * Returns the access token from the Authorization header (Bearer) or, if that is absent, from
     * X-Client-Token. Null when neither is present.
     *
     * @createdDate 2026-05-14
     * @updateDate 2026-12-12
     */
    private static String resolveAccessToken(HttpServletRequest request) {
        String authHeader = request.getHeader("Authorization");
        if (authHeader != null && authHeader.startsWith("Bearer ")) {
            String bearer = authHeader.substring(7).trim();
            if (!bearer.isEmpty()) {
                return bearer;
            }
        }
        String clientToken = request.getHeader(ApiClientHeaders.CLIENT_TOKEN);
        if (clientToken != null && !clientToken.isBlank()) {
            return clientToken.trim();
        }
        return null;
    }

    @Override
    protected boolean shouldNotFilter(HttpServletRequest request) {
        String path = request.getRequestURI();
        // skip central auth and per-product auth under /{product}/api/auth/**
        if (path != null) {
            // Public auth routes are permitAll in SecurityConfig; JWT is optional there.
            if (path.startsWith("/swagger-ui")
                || path.startsWith("/v3/api-docs") || path.startsWith("/webjars/")
                || path.startsWith("/actuator")) return true;
            // module-specific auth (e.g. /vault/api/auth/...)
            if (path.matches("^/[^/]+/api/auth(/.*)?$")) return true;
            // IPMS public endpoints
            if ("/pms/api/health".equals(path)) return true;
            if ("/pms/api/subscriptions/plans".equals(path)) return true;
            if ("/pms/api/signup/step-1/register".equals(path)
                    && "POST".equalsIgnoreCase(request.getMethod())) return true;
            if ("/pms/api/signup/step-1/check-email".equals(path)
                    && "GET".equalsIgnoreCase(request.getMethod())) return true;
            if ("/pms/api/signup/step-1/check-phone".equals(path)
                    && "GET".equalsIgnoreCase(request.getMethod())) return true;
            // HRM identity (product UI/mobile → HRM, no JWT yet)
            if ("/hrm/api/user/register".equals(path) && "POST".equalsIgnoreCase(request.getMethod())) {
                return true;
            }
            if ("/hrm/api/login".equals(path) && "POST".equalsIgnoreCase(request.getMethod())) {
                return true;
            }
            if ("/hrm/api/refresh".equals(path) && "POST".equalsIgnoreCase(request.getMethod())) {
                return true;
            }
            if ("/hrm/api/places/autocomplete".equals(path) && "GET".equalsIgnoreCase(request.getMethod())) {
                return true;
            }
        }
        return false;
    }

    /** True when this app's backend enforces subscriptions (ayanlab.subscription.enforced-apps). */
    private boolean enforces(String appKey) {
        if (appKey == null || enforcedAppsRaw == null || enforcedAppsRaw.isBlank()) {
            return false;
        }
        for (String code : enforcedAppsRaw.split(",")) {
            if (appKey.equalsIgnoreCase(code.trim())) {
                return true;
            }
        }
        return false;
    }

    /** Platform endpoints (billing, profile, subscription pages) stay open so an expired user can still pay. */
    private static boolean isPlatformPath(String path) {
        return path != null && path.startsWith("/core/");
    }

    /**
     * Old tokens have no entitlement claims. They are let through until they expire, and a refresh issues
     * claims. A token that has claims is checked against its status and end time.
     */
    private static boolean subscriptionAllows(Claims claims) {
        String status = claims.get(EntitlementClaims.STATUS, String.class);
        if (status == null) {
            return true;
        }
        Instant endsAt = EntitlementClaims.parseEndsAt(claims.get(EntitlementClaims.ENDS_AT));
        return EntitlementClaims.allows(status, endsAt, Instant.now());
    }

    private static void writeSubscriptionRequired(HttpServletResponse response, Claims claims) throws IOException {
        String status = claims.get(EntitlementClaims.STATUS, String.class);
        // Only organisation admins and billing admins are sent to the subscription page. Others see a notice.
        List<String> roles = toStringList(claims.get("roles"));
        boolean canManage = roles != null && roles.stream().anyMatch(SUBSCRIPTION_MANAGER_ROLES::contains);
        response.setStatus(HttpServletResponse.SC_PAYMENT_REQUIRED);
        response.setContentType("application/json");
        response.setCharacterEncoding("UTF-8");
        response.getWriter().write("{\"success\":false,\"code\":\"" + EntitlementClaims.REQUIRED_CODE
                + "\",\"message\":\"Subscription required\",\"data\":{\"status\":\""
                + (status == null ? "NONE" : status) + "\",\"canManageSubscription\":" + canManage + "}}");
    }

    private static final java.util.Set<String> SUBSCRIPTION_MANAGER_ROLES = java.util.Set.of(
            "ORG_ADMIN", "ORGANIZATION_ADMINISTRATOR", "ORG_BILLING_ADMIN");

    private static String firstNonBlank(String... values) {
        if (values == null) {
            return null;
        }
        for (String value : values) {
            if (value != null && !value.isBlank()) {
                return value;
            }
        }
        return null;
    }

    @SuppressWarnings("unchecked")
    private static List<String> toStringList(Object raw) {
        if (raw == null) {
            return List.of();
        }
        if (raw instanceof List<?> list) {
            return list.stream().map(String::valueOf).toList();
        }
        return List.of(String.valueOf(raw));
    }
}
