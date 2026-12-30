package com.ayanlab.security.oauth;

import com.ayanlab.core.constant.ApiPathPrefixes;
import com.ayanlab.core.controller.BaseController;
import com.ayanlab.core.dto.CoreContext;
import com.ayanlab.core.enums.ClientTypeEnum;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.tags.Tag;
import jakarta.servlet.http.HttpServletRequest;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.http.HttpHeaders;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.util.StringUtils;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.servlet.view.RedirectView;

import java.net.URI;
import java.util.Locale;
import java.util.UUID;

/**
 * Public endpoints for social sign-in with the OAuth authorization code flow.
 *
 * Flow: start/ redirects the browser to the provider's login page. The provider redirects back to
 * callback/, which exchanges the code for a token, signs the user in, and redirects the browser to the
 * app's return URL.
 * Why no client headers: browser redirects do not carry the X-Client-* headers, so these endpoints do not
 * use @ClientHeaders. The client type is inferred from the User-Agent instead.
 *
 * @createdDate 2026-12-12
 * @updateDate 2026-12-12
 */
@Slf4j
@RestController
@RequestMapping(ApiPathPrefixes.CORE + "/oauth")
@Tag(name = "OAuth", description = "Social login Authorization Code (Google, Facebook, GitHub, LinkedIn)")
@RequiredArgsConstructor
public class OauthController extends BaseController {

    private final OauthService oauthService;

    /**
     * Builds the provider's authorization URL for the app and sends the browser there (HTTP 302).
     * Logs the provider, app and user agent, but not the return URL or any tokens.
     *
     * @createdDate 2026-12-12
     * @updateDate 2026-12-12
     */
    @GetMapping("/{provider}/start")
    @Operation(summary = "Redirect browser to IdP authorization URL")
    public RedirectView start(
            @PathVariable String provider,
            @RequestParam String appKey,
            @RequestParam String returnUrl,
            @RequestParam(required = false) String profileType,
            HttpServletRequest request
    ) {
        String url = oauthService.buildAuthorizationUrl(provider, appKey, returnUrl, profileType);
        log.info("[oauth] start provider={} appKey={} client={}",
                provider, appKey, request.getHeader("User-Agent"));
        RedirectView view = new RedirectView(url);
        view.setStatusCode(HttpStatus.FOUND);
        return view;
    }

    /**
     * Handles the provider's redirect back. A provider error or a missing code or state gives HTTP 400.
     * Otherwise it finishes the sign-in and redirects to the app with Cache-Control: no-store, so the redirect
     * is not cached. The response has an empty body; it is a redirect only.
     *
     * @createdDate 2026-12-12
     * @updateDate 2026-12-12
     */
    @GetMapping("/{provider}/callback")
    @Operation(summary = "IdP callback — exchange code, issue JWT, redirect to returnUrl")
    public ResponseEntity<Void> callback(
            @PathVariable String provider,
            @RequestParam(required = false) String code,
            @RequestParam(required = false) String state,
            @RequestParam(required = false) String error,
            @RequestParam(value = "error_description", required = false) String errorDescription,
            HttpServletRequest request
    ) {
        if (StringUtils.hasText(error)) {
            log.warn("[oauth] provider error provider={} error={} desc={}", provider, error, errorDescription);
            return ResponseEntity.status(HttpStatus.BAD_REQUEST).build();
        }
        if (!StringUtils.hasText(code) || !StringUtils.hasText(state)) {
            return ResponseEntity.status(HttpStatus.BAD_REQUEST).build();
        }

        CoreContext context = CoreContext.builder()
                .correlationId(UUID.randomUUID())
                .clientType(inferClientType(request))
                .build();

        String redirect = oauthService.handleCallback(provider, code, state, context);
        return ResponseEntity.status(HttpStatus.FOUND)
                .location(URI.create(redirect))
                .header(HttpHeaders.CACHE_CONTROL, "no-store")
                .build();
    }

    /**
     * Guesses Web or Mobile from the User-Agent (Android, iPhone, iPad or mobile in the string). Defaults to Web.
     *
     * @createdDate 2026-12-12
     * @updateDate 2026-12-12
     */
    private static ClientTypeEnum inferClientType(HttpServletRequest request) {
        String ua = request.getHeader("User-Agent");
        if (ua == null) return ClientTypeEnum.Web;
        String lower = ua.toLowerCase(Locale.ROOT);
        if (lower.contains("android") || lower.contains("iphone") || lower.contains("ipad")
                || lower.contains("mobile")) {
            return ClientTypeEnum.Mobile;
        }
        return ClientTypeEnum.Web;
    }
}
