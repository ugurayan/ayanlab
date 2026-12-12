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
 * Public OAuth Authorization Code endpoints. Browser redirects have no X-Client-* headers,
 * so these methods intentionally skip {@code @ClientHeaders}.
 */
@Slf4j
@RestController
@RequestMapping(ApiPathPrefixes.CORE + "/oauth")
@Tag(name = "OAuth", description = "Social login Authorization Code (Google, Facebook, GitHub, LinkedIn)")
@RequiredArgsConstructor
public class OauthController extends BaseController {

    private final OauthService oauthService;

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
