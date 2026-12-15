package com.ayanlab.hrm.backend.domain.identity;

import com.ayanlab.core.config.CorePlatformProxy;
import com.ayanlab.core.dto.response.ApiResponse;
import com.fasterxml.jackson.databind.JsonNode;
import org.springframework.http.ResponseEntity;
import org.springframework.util.StringUtils;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;
import org.springframework.web.util.UriComponentsBuilder;

/**
 * Social sign-in start for HRM UI and mobile. The browser opens this HRM URL; HRM asks platform Core
 * for the provider authorization URL server-to-server and redirects the browser to it.
 * The provider callback still lands on Core (its redirect URI is registered there).
 */
@RestController
@RequestMapping("/hrm/api/auth/oauth")
public class HrmOauthController {

    private final CorePlatformProxy proxy;

    public HrmOauthController(CorePlatformProxy proxy) {
        this.proxy = proxy;
    }

    @GetMapping("/{provider}/start")
    public ResponseEntity<ApiResponse<JsonNode>> start(
            @PathVariable String provider,
            @RequestParam String appKey,
            @RequestParam String returnUrl,
            @RequestParam(required = false) String profileType) {
        UriComponentsBuilder core = UriComponentsBuilder.fromPath("/core/api/oauth/{provider}/start")
                .queryParam("appKey", appKey)
                .queryParam("returnUrl", returnUrl);
        if (StringUtils.hasText(profileType)) {
            core.queryParam("profileType", profileType);
        }
        String corePath = core.buildAndExpand(provider).encode().toUriString();
        return proxy.redirect(corePath);
    }
}
