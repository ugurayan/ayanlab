package com.ayanlab.core.controller;

import com.ayanlab.core.annotation.ClientHeaders;
import com.ayanlab.core.config.CorePlatformProxy;
import com.ayanlab.core.dto.ClientHeadersPayload;
import com.ayanlab.core.dto.response.ApiResponse;
import com.fasterxml.jackson.databind.JsonNode;
import org.springframework.http.HttpMethod;
import org.springframework.http.MediaType;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;

/**
 * Base class for the identity endpoints that each product backend exposes to its own UI and
 * mobile app (login, register, refresh, password reset, me, logout...).
 *
 * How it is used: a concrete controller extends this class and is mapped under its product prefix
 * (for example /crm/api/auth). Each handler forwards the request to the platform's /core/api
 * endpoint through CorePlatformProxy, so the product never stores or checks passwords itself.
 * Endpoints that do not need a token are marked requireTokens = false.
 *
 * @createdDate 2026-12-15
 * @updateDate 2026-12-15
 */
public abstract class CoreIdentityProxyController {

    private static final String CORE = "/core/api";

    private final CorePlatformProxy proxy;

    protected CoreIdentityProxyController(CorePlatformProxy proxy) {
        this.proxy = proxy;
    }

    /**
     * Signs a user in. Forwards the credentials to the platform and returns the platform's envelope
     * unchanged (normally containing the access and refresh tokens).
     *
     * @createdDate 2026-12-15
     * @updateDate 2026-12-15
     */
    @PostMapping(value = "/login", consumes = MediaType.APPLICATION_JSON_VALUE)
    public ResponseEntity<ApiResponse<JsonNode>> login(
            @ClientHeaders(requireTokens = false) ClientHeadersPayload headers,
            @RequestBody JsonNode body) {
        return proxy.forward(HttpMethod.POST, CORE + "/login", headers, body);
    }

    @PostMapping(value = {"/register", "/user/register"}, consumes = MediaType.APPLICATION_JSON_VALUE)
    public ResponseEntity<ApiResponse<JsonNode>> register(
            @ClientHeaders(requireTokens = false) ClientHeadersPayload headers,
            @RequestBody JsonNode body) {
        return proxy.forward(HttpMethod.POST, CORE + "/register", headers, body);
    }

    /**
     * Exchanges a refresh token for a new access token, without requiring a valid access token.
     *
     * @createdDate 2026-12-15
     * @updateDate 2026-12-15
     */
    @PostMapping(value = "/refresh", consumes = MediaType.APPLICATION_JSON_VALUE)
    public ResponseEntity<ApiResponse<JsonNode>> refresh(
            @ClientHeaders(requireTokens = false) ClientHeadersPayload headers,
            @RequestBody JsonNode body) {
        return proxy.forward(HttpMethod.POST, CORE + "/refresh", headers, body);
    }

    @PostMapping(value = "/confirm-email", consumes = MediaType.APPLICATION_JSON_VALUE)
    public ResponseEntity<ApiResponse<JsonNode>> confirmEmail(
            @ClientHeaders(requireTokens = false) ClientHeadersPayload headers,
            @RequestBody JsonNode body) {
        return proxy.forward(HttpMethod.POST, CORE + "/confirm-email", headers, body);
    }

    @PostMapping(value = "/confirm-sms", consumes = MediaType.APPLICATION_JSON_VALUE)
    public ResponseEntity<ApiResponse<JsonNode>> confirmSms(
            @ClientHeaders(requireTokens = false) ClientHeadersPayload headers,
            @RequestBody JsonNode body) {
        return proxy.forward(HttpMethod.POST, CORE + "/confirm-sms", headers, body);
    }

    @PostMapping(value = "/forgot-password", consumes = MediaType.APPLICATION_JSON_VALUE)
    public ResponseEntity<ApiResponse<JsonNode>> forgotPassword(
            @ClientHeaders(requireTokens = false) ClientHeadersPayload headers,
            @RequestBody JsonNode body) {
        return proxy.forward(HttpMethod.POST, CORE + "/forgot-password", headers, body);
    }

    @PostMapping(value = "/reset-password", consumes = MediaType.APPLICATION_JSON_VALUE)
    public ResponseEntity<ApiResponse<JsonNode>> resetPassword(
            @ClientHeaders(requireTokens = false) ClientHeadersPayload headers,
            @RequestBody JsonNode body) {
        return proxy.forward(HttpMethod.POST, CORE + "/reset-password", headers, body);
    }

    @PostMapping(value = "/forgot-username", consumes = MediaType.APPLICATION_JSON_VALUE)
    public ResponseEntity<ApiResponse<JsonNode>> forgotUsername(
            @ClientHeaders(requireTokens = false) ClientHeadersPayload headers,
            @RequestBody JsonNode body) {
        return proxy.forward(HttpMethod.POST, CORE + "/forgot-username", headers, body);
    }

    @PostMapping(value = "/change-password", consumes = MediaType.APPLICATION_JSON_VALUE)
    public ResponseEntity<ApiResponse<JsonNode>> changePassword(
            @ClientHeaders ClientHeadersPayload headers,
            @RequestBody JsonNode body) {
        return proxy.forward(HttpMethod.POST, CORE + "/change-password", headers, body);
    }

    @GetMapping("/me")
    public ResponseEntity<ApiResponse<JsonNode>> me(@ClientHeaders ClientHeadersPayload headers) {
        return proxy.forward(HttpMethod.GET, CORE + "/me", headers, null);
    }

    @PostMapping(value = "/logout", consumes = MediaType.APPLICATION_JSON_VALUE)
    public ResponseEntity<ApiResponse<JsonNode>> logout(
            @ClientHeaders ClientHeadersPayload headers,
            @RequestBody(required = false) JsonNode body) {
        return proxy.forward(HttpMethod.POST, CORE + "/logout", headers, body);
    }
}
