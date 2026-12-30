package com.ayanlab.security.oauth;

import com.ayanlab.core.dto.CoreContext;
import com.ayanlab.core.dto.response.TokenResponse;
import com.ayanlab.core.entity.App;
import com.ayanlab.core.entity.UserOauthIdentity;
import com.ayanlab.core.exception.BadRequestException;
import com.ayanlab.core.exception.CoreException;
import com.ayanlab.core.exception.ResourceNotFoundException;
import com.ayanlab.core.repository.AppRepository;
import com.ayanlab.core.repository.UserOauthIdentityRepository;
import com.ayanlab.core.util.IdGenerator;
import com.ayanlab.security.service.AuthService;
import com.fasterxml.jackson.databind.JsonNode;
import com.fasterxml.jackson.databind.ObjectMapper;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.util.StringUtils;
import org.springframework.web.util.UriComponentsBuilder;

import javax.crypto.Mac;
import javax.crypto.spec.SecretKeySpec;
import java.net.URI;
import java.net.URLEncoder;
import java.net.http.HttpClient;
import java.net.http.HttpRequest;
import java.net.http.HttpResponse;
import java.nio.charset.StandardCharsets;
import java.time.Duration;
import java.time.Instant;
import java.util.*;

/**
 * Implements social sign-in with Google, Facebook, GitHub and LinkedIn (OAuth 2.0 authorization code flow).
 *
 * The flow in four steps:
 * 1. buildAuthorizationUrl(): creates a signed state value (provider, app, return URL, profile type, nonce,
 *    expiry of 15 minutes) and returns the provider's login URL.
 * 2. The provider redirects back with a code and the state.
 * 3. handleCallback(): checks the state signature and expiry, exchanges the code for an access token, loads
 *    the provider's profile (email, name, picture, whether the email is verified), and signs the user in
 *    through AuthService.completeSocialLogin(). It stores the link between the provider account and the user.
 * 4. It redirects the browser to the app's return URL.
 *
 * Security measures: the state is HMAC-signed, so it cannot be forged, and it expires after 15 minutes. It is
 * not single-use, so it can be reused within those 15 minutes. The return URL is checked against an allow-list (localhost, ayanlab.com and the app deep-link
 * schemes). Provider failures and missing data are turned into specific errors.
 *
 * SECURITY NOTES (current behaviour):
 * - The redirect puts the access token and refresh token in the URL query string. URLs are stored in browser
 *   history and in server and proxy logs, so this should be replaced by a one-time code or a secure cookie.
 * - If ayanlabs.jwt.secret is empty, the state is signed with the fixed string "dev-oauth-state-secret". A
 *   deployment with no JWT secret would then accept forged states. In production the secret must be set.
 * - The state is not checked against a server-side record, so it cannot be revoked before it expires.
 *
 * @createdDate 2026-12-12
 * @updateDate 2026-12-12
 */
@Slf4j
@Service
@RequiredArgsConstructor
public class OauthService {

    private static final Set<String> PROVIDERS = Set.of("google", "facebook", "github", "linkedin");
    private static final Duration STATE_TTL = Duration.ofMinutes(15);

    private final OauthProperties properties;
    private final AppRepository appRepository;
    private final UserOauthIdentityRepository identityRepository;
    private final AuthService authService;
    private final ObjectMapper objectMapper;

    @Value("${ayanlabs.jwt.secret:}")
    private String jwtSecret;

    private final HttpClient http = HttpClient.newBuilder().connectTimeout(Duration.ofSeconds(10)).build();

    /**
     * Builds the provider's login URL for the app. Requires the provider to be enabled and configured,
     * the app to exist, and a return URL on the allow-list. The signed state carries everything the callback needs.
     *
     * @createdDate 2026-12-12
     * @updateDate 2026-12-12
     */
    public String buildAuthorizationUrl(String provider, String appKey, String returnUrl, String profileType) {
        String p = normalizeProvider(provider);
        OauthProperties.ProviderConfig cfg = requireEnabled(p);
        App app = appRepository.findByCode(appKey)
                .orElseThrow(() -> new ResourceNotFoundException("App", "code", appKey));
        if (!StringUtils.hasText(returnUrl)) {
            throw new BadRequestException("returnUrl is required");
        }
        assertSafeReturnUrl(returnUrl);

        String state = signState(Map.of(
                "p", p,
                "appId", app.getId().toString(),
                "appKey", app.getCode(),
                "returnUrl", returnUrl,
                "profileType", profileType == null ? "" : profileType,
                "nonce", UUID.randomUUID().toString(),
                "exp", String.valueOf(Instant.now().plus(STATE_TTL).getEpochSecond())
        ));

        return UriComponentsBuilder.fromUriString(cfg.getAuthorizationUri())
                .queryParam("client_id", cfg.getClientId())
                .queryParam("redirect_uri", callbackUri(p))
                .queryParam("response_type", "code")
                .queryParam("scope", cfg.getScope())
                .queryParam("state", state)
                .queryParam("access_type", "online")
                .build()
                .toUriString();
    }

    /**
     * Completes the sign-in after the provider redirects back. Verifies the state (provider and signature),
     * exchanges the code, loads the profile, signs the user in, saves the provider link, and returns the return
     * URL with the tokens and identifiers appended as query parameters (see the class note on tokens in URLs).
     *
     * @createdDate 2026-12-12
     * @updateDate 2026-12-12
     */
    @Transactional
    public String handleCallback(String provider, String code, String state, CoreContext context) {
        String p = normalizeProvider(provider);
        OauthProperties.ProviderConfig cfg = requireEnabled(p);
        Map<String, String> claims = verifyState(state);
        if (!p.equals(claims.get("p"))) {
            throw new BadRequestException("OAuth state provider mismatch");
        }
        UUID appId = UUID.fromString(claims.get("appId"));
        String returnUrl = claims.get("returnUrl");
        String profileType = claims.get("profileType");

        JsonNode tokenJson = exchangeCode(p, cfg, code);
        String accessToken = text(tokenJson, "access_token");
        if (!StringUtils.hasText(accessToken)) {
            throw new CoreException("OAUTH_TOKEN_ERROR", "Provider did not return access_token");
        }

        IdpProfile profile = fetchProfile(p, cfg, accessToken, tokenJson);
        TokenResponse tokens = authService.completeSocialLogin(
                appId,
                profile.email(),
                profile.firstName(),
                profile.lastName(),
                profile.avatarUrl(),
                profile.emailVerified(),
                StringUtils.hasText(profileType) ? profileType : null,
                context
        );

        upsertIdentity(appId, tokens.getUserId(), p, profile);

        UriComponentsBuilder redirect = UriComponentsBuilder.fromUriString(returnUrl)
                .queryParam("accessToken", tokens.getAccessToken())
                .queryParam("refreshToken", tokens.getRefreshToken())
                .queryParam("userId", tokens.getUserId())
                .queryParam("profileId", tokens.getProfileId())
                .queryParam("appId", tokens.getAppId())
                .queryParam("provider", p);
        if (tokens.getUser() != null && StringUtils.hasText(tokens.getUser().getEmail())) {
            redirect.queryParam("email", tokens.getUser().getEmail());
        }
        return redirect.build().toUriString();
    }

    /**
     * Creates or updates the link between the user and the provider account (provider plus the provider's
     * user id), with the latest email, name and picture.
     *
     * @createdDate 2026-12-12
     * @updateDate 2026-12-12
     */
    private void upsertIdentity(UUID appId, UUID userId, String provider, IdpProfile profile) {
        UserOauthIdentity identity = identityRepository
                .findByAppIdAndProviderAndProviderUserId(appId, provider, profile.providerUserId())
                .orElseGet(UserOauthIdentity::new);
        if (identity.getId() == null) {
            IdGenerator.assignIfAbsent(identity);
        }
        identity.setAppId(appId);
        identity.setUserId(userId);
        identity.setProvider(provider);
        identity.setProviderUserId(profile.providerUserId());
        identity.setEmail(profile.email());
        identity.setDisplayName(profile.displayName());
        identity.setAvatarUrl(profile.avatarUrl());
        identity.setIsActive(true);
        identityRepository.save(identity);
    }

    /**
     * Exchanges the authorization code for tokens at the provider's token endpoint (form POST, 15 s timeout).
     * A failure is logged with the provider's response and reported as OAUTH_TOKEN_ERROR. Some providers
     * (Facebook) answer in form encoding, so the body is parsed either way.
     *
     * @createdDate 2026-12-12
     * @updateDate 2026-12-12
     */
    private JsonNode exchangeCode(String provider, OauthProperties.ProviderConfig cfg, String code) {
        try {
            String body = "grant_type=authorization_code"
                    + "&code=" + url(code)
                    + "&redirect_uri=" + url(callbackUri(provider))
                    + "&client_id=" + url(cfg.getClientId())
                    + "&client_secret=" + url(cfg.getClientSecret());
            HttpRequest.Builder req = HttpRequest.newBuilder()
                    .uri(URI.create(cfg.getTokenUri()))
                    .timeout(Duration.ofSeconds(15))
                    .header("Accept", "application/json")
                    .header("Content-Type", "application/x-www-form-urlencoded")
                    .POST(HttpRequest.BodyPublishers.ofString(body));
            if ("github".equals(provider)) {
                req.header("Accept", "application/json");
            }
            HttpResponse<String> res = http.send(req.build(), HttpResponse.BodyHandlers.ofString());
            if (res.statusCode() >= 400) {
                log.warn("[oauth] token exchange failed provider={} status={} body={}", provider, res.statusCode(), res.body());
                throw new CoreException("OAUTH_TOKEN_ERROR", "Token exchange failed");
            }
            return parseTokenBody(res.body());
        } catch (CoreException e) {
            throw e;
        } catch (Exception e) {
            throw new CoreException("OAUTH_TOKEN_ERROR", "Token exchange error: " + e.getMessage());
        }
    }

    private JsonNode parseTokenBody(String body) throws Exception {
        String trimmed = body == null ? "" : body.trim();
        if (trimmed.startsWith("{")) {
            return objectMapper.readTree(trimmed);
        }
        // Facebook (and some others) may return form-urlencoded
        var node = objectMapper.createObjectNode();
        for (String pair : trimmed.split("&")) {
            String[] kv = pair.split("=", 2);
            if (kv.length == 2) {
                node.put(kv[0], java.net.URLDecoder.decode(kv[1], StandardCharsets.UTF_8));
            }
        }
        return node;
    }

    /**
     * Loads the user's profile from the provider with the access token, using the parser for that provider.
     * Facebook requests extra fields (name, email, first and last name, large picture).
     *
     * @createdDate 2026-12-12
     * @updateDate 2026-12-12
     */
    private IdpProfile fetchProfile(
            String provider,
            OauthProperties.ProviderConfig cfg,
            String accessToken,
            JsonNode tokenJson
    ) {
        try {
            return switch (provider) {
                case "google" -> parseGoogle(getJson(cfg.getUserInfoUri(), accessToken, false));
                case "facebook" -> parseFacebook(getJson(
                        cfg.getUserInfoUri() + (cfg.getUserInfoUri().contains("?") ? "&" : "?")
                                + "fields=id,name,email,first_name,last_name,picture.type(large)",
                        accessToken, false));
                case "github" -> parseGithub(getJson(cfg.getUserInfoUri(), accessToken, true), accessToken);
                case "linkedin" -> parseLinkedIn(getJson(cfg.getUserInfoUri(), accessToken, false), tokenJson);
                default -> throw new BadRequestException("Unsupported provider");
            };
        } catch (CoreException | BadRequestException e) {
            throw e;
        } catch (Exception e) {
            throw new CoreException("OAUTH_PROFILE_ERROR", "Failed to load provider profile: " + e.getMessage());
        }
    }

    private JsonNode getJson(String uri, String accessToken, boolean github) throws Exception {
        HttpRequest.Builder req = HttpRequest.newBuilder()
                .uri(URI.create(uri))
                .timeout(Duration.ofSeconds(15))
                .header("Authorization", "Bearer " + accessToken)
                .GET();
        if (github) {
            req.header("Accept", "application/vnd.github+json")
                    .header("X-GitHub-Api-Version", "2022-11-28");
        }
        HttpResponse<String> res = http.send(req.build(), HttpResponse.BodyHandlers.ofString());
        if (res.statusCode() >= 400) {
            throw new CoreException("OAUTH_PROFILE_ERROR", "userInfo failed: " + res.statusCode());
        }
        return objectMapper.readTree(res.body());
    }

    private IdpProfile parseGoogle(JsonNode n) {
        String email = text(n, "email");
        return new IdpProfile(
                text(n, "sub"),
                email,
                text(n, "given_name"),
                text(n, "family_name"),
                text(n, "name"),
                text(n, "picture"),
                n.path("email_verified").asBoolean(false)
        );
    }

    private IdpProfile parseFacebook(JsonNode n) {
        String email = text(n, "email");
        String picture = n.path("picture").path("data").path("url").asText(null);
        return new IdpProfile(
                text(n, "id"),
                email,
                text(n, "first_name"),
                text(n, "last_name"),
                text(n, "name"),
                picture,
                StringUtils.hasText(email)
        );
    }

    /**
     * Reads the GitHub profile. GitHub does not always return a public email, so the address is taken from the
     * emails endpoint: the verified primary address if there is one, otherwise any verified address. The name is split into first and last name for the profile.
     *
     * @createdDate 2026-12-12
     * @updateDate 2026-12-12
     */
    private IdpProfile parseGithub(JsonNode n, String accessToken) throws Exception {
        String email = text(n, "email");
        boolean verified = false;
        if (!StringUtils.hasText(email)) {
            JsonNode emails = getJson("https://api.github.com/user/emails", accessToken, true);
            if (emails.isArray()) {
                for (JsonNode e : emails) {
                    if (e.path("primary").asBoolean(false) && e.path("verified").asBoolean(false)) {
                        email = text(e, "email");
                        verified = true;
                        break;
                    }
                }
                if (!StringUtils.hasText(email)) {
                    for (JsonNode e : emails) {
                        if (e.path("verified").asBoolean(false)) {
                            email = text(e, "email");
                            verified = true;
                            break;
                        }
                    }
                }
            }
        } else {
            verified = true;
        }
        String name = text(n, "name");
        String[] parts = splitName(name);
        return new IdpProfile(
                String.valueOf(n.path("id").asLong()),
                email,
                parts[0],
                parts[1],
                name,
                text(n, "avatar_url"),
                verified
        );
    }

    private IdpProfile parseLinkedIn(JsonNode n, JsonNode tokenJson) {
        // OpenID userinfo
        String email = text(n, "email");
        if (!StringUtils.hasText(email)) {
            email = text(tokenJson, "email");
        }
        return new IdpProfile(
                text(n, "sub"),
                email,
                text(n, "given_name"),
                text(n, "family_name"),
                text(n, "name"),
                text(n, "picture"),
                n.path("email_verified").asBoolean(StringUtils.hasText(email))
        );
    }

    private static String[] splitName(String name) {
        if (!StringUtils.hasText(name)) return new String[]{"User", "Social"};
        String[] parts = name.trim().split("\\s+", 2);
        if (parts.length == 1) return new String[]{parts[0], "Social"};
        return parts;
    }

    private String callbackUri(String provider) {
        String base = properties.getPublicBaseUrl();
        if (base.endsWith("/")) base = base.substring(0, base.length() - 1);
        return base + "/core/api/oauth/" + provider + "/callback";
    }

    private OauthProperties.ProviderConfig requireEnabled(String provider) {
        OauthProperties.ProviderConfig cfg = properties.getProviders().get(provider);
        if (cfg == null || !cfg.isEnabled() || !StringUtils.hasText(cfg.getClientId())) {
            throw new CoreException("OAUTH_NOT_CONFIGURED", "OAuth provider is not configured: " + provider);
        }
        return cfg;
    }

    private static String normalizeProvider(String provider) {
        if (provider == null) throw new BadRequestException("provider required");
        String p = provider.trim().toLowerCase(Locale.ROOT);
        if (!PROVIDERS.contains(p)) {
            throw new BadRequestException("Unsupported provider: " + provider);
        }
        return p;
    }

    /**
     * Allows only http/https URLs for localhost, 127.0.0.1, [::1], *.localhost, ayanlab.com and its
     * subdomains, and the app deep-link schemes ayanlab and ayanlabhrm. Anything else is rejected, which stops
     * the callback from redirecting to an arbitrary site.
     *
     * @createdDate 2026-12-12
     * @updateDate 2026-12-12
     */
    private static void assertSafeReturnUrl(String returnUrl) {
        try {
            URI uri = URI.create(returnUrl);
            String scheme = uri.getScheme() == null ? "" : uri.getScheme().toLowerCase(Locale.ROOT);
            if ("ayanlabhrm".equals(scheme) || "ayanlab".equals(scheme)) {
                return;
            }
            if (!"http".equals(scheme) && !"https".equals(scheme)) {
                throw new BadRequestException("Unsupported returnUrl scheme");
            }
            String host = uri.getHost() == null ? "" : uri.getHost().toLowerCase(Locale.ROOT);
            if (host.equals("localhost")
                    || host.equals("127.0.0.1")
                    || host.equals("[::1]")
                    || host.endsWith(".localhost")
                    || host.endsWith(".ayanlab.com")
                    || host.equals("ayanlab.com")) {
                return;
            }
            throw new BadRequestException("returnUrl host is not allowed");
        } catch (BadRequestException e) {
            throw e;
        } catch (Exception e) {
            throw new BadRequestException("Invalid returnUrl");
        }
    }

    /**
     * Encodes the state payload as Base64 JSON and appends an HMAC-SHA256 signature.
     *
     * @createdDate 2026-12-12
     * @updateDate 2026-12-12
     */
    private String signState(Map<String, String> payload) {
        try {
            String json = objectMapper.writeValueAsString(payload);
            String body = Base64.getUrlEncoder().withoutPadding()
                    .encodeToString(json.getBytes(StandardCharsets.UTF_8));
            String sig = hmac(body);
            return body + "." + sig;
        } catch (Exception e) {
            throw new CoreException("OAUTH_STATE_ERROR", e.getMessage());
        }
    }

    /**
     * Checks the state signature first, then decodes it and checks the expiry. Any problem gives
     * BadRequestException, so a tampered or expired state is never used.
     *
     * @createdDate 2026-12-12
     * @updateDate 2026-12-12
     */
    @SuppressWarnings("unchecked")
    private Map<String, String> verifyState(String state) {
        try {
            if (!StringUtils.hasText(state) || !state.contains(".")) {
                throw new BadRequestException("Invalid OAuth state");
            }
            String[] parts = state.split("\\.", 2);
            if (!hmac(parts[0]).equals(parts[1])) {
                throw new BadRequestException("Invalid OAuth state signature");
            }
            byte[] raw = Base64.getUrlDecoder().decode(parts[0]);
            Map<String, String> map = objectMapper.readValue(raw, Map.class);
            long exp = Long.parseLong(map.getOrDefault("exp", "0"));
            if (Instant.now().getEpochSecond() > exp) {
                throw new BadRequestException("OAuth state expired");
            }
            return map;
        } catch (BadRequestException e) {
            throw e;
        } catch (Exception e) {
            throw new BadRequestException("Invalid OAuth state");
        }
    }

    /**
     * Computes the HMAC-SHA256 signature of the state body. The key is ayanlabs.jwt.secret, or the fixed
     * development string when it is empty (see the class note).
     *
     * @createdDate 2026-12-12
     * @updateDate 2026-12-12
     */
    private String hmac(String body) throws Exception {
        String secret = StringUtils.hasText(jwtSecret) ? jwtSecret : "dev-oauth-state-secret";
        Mac mac = Mac.getInstance("HmacSHA256");
        mac.init(new SecretKeySpec(secret.getBytes(StandardCharsets.UTF_8), "HmacSHA256"));
        return Base64.getUrlEncoder().withoutPadding()
                .encodeToString(mac.doFinal(body.getBytes(StandardCharsets.UTF_8)));
    }

    private static String text(JsonNode n, String field) {
        if (n == null || n.path(field).isMissingNode() || n.path(field).isNull()) return null;
        String v = n.path(field).asText(null);
        return StringUtils.hasText(v) ? v : null;
    }

    private static String url(String v) {
        return URLEncoder.encode(v, StandardCharsets.UTF_8);
    }

    private record IdpProfile(
            String providerUserId,
            String email,
            String firstName,
            String lastName,
            String displayName,
            String avatarUrl,
            boolean emailVerified
    ) {}
}
