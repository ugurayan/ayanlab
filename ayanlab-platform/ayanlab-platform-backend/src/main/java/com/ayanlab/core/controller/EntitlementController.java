package com.ayanlab.core.controller;

import com.ayanlab.core.annotation.ClientHeaders;
import com.ayanlab.core.condition.CoreBusinessApi;
import com.ayanlab.core.dto.ClientHeadersPayload;
import com.ayanlab.core.dto.response.ApiResponse;
import com.ayanlab.core.provider.AppSecurityContext;
import com.ayanlab.core.subscription.SubscriptionEntitlementService;
import com.ayanlab.core.subscription.SubscriptionEntitlementService.Entitlement;
import io.swagger.v3.oas.annotations.tags.Tag;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.http.MediaType;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;

import java.util.LinkedHashMap;
import java.util.Map;
import java.util.UUID;

/**
 * GET /core/api/entitlements?appId=... — the signed-in user's organisation: is access to the app allowed,
 * and until when. The web and mobile apps use it to show the trial banner or redirect to the subscription page.
 *
 * Platform paths are never blocked by the subscription check, so an expired user can still reach this endpoint.
 *
 * @createdDate 2026-12-31
 */
@Slf4j
@CoreBusinessApi
@RestController
@RequestMapping("/core/api/entitlements")
@Tag(name = "Core · EntitlementController", description = "Subscription access for the signed-in organisation")
@RequiredArgsConstructor
public class EntitlementController extends BaseController {

    private static final String BASE_PATH = "/core/api/entitlements";

    private final SubscriptionEntitlementService entitlements;

    @GetMapping(produces = MediaType.APPLICATION_JSON_VALUE)
    public ResponseEntity<ApiResponse<Map<String, Object>>> get(
            @RequestParam("appId") UUID appId,
            @ClientHeaders ClientHeadersPayload headers
    ) {
        Map<String, Object> params = new LinkedHashMap<>();
        params.put("appId", appId);
        TracedCall call = tracedCall(log, "get-entitlement", "GET", BASE_PATH, headers, null, params);
        try {
            UUID orgId = AppSecurityContext.get() != null ? AppSecurityContext.get().getOrgId() : null;
            Entitlement e = entitlements.resolve(orgId, appId);
            Map<String, Object> body = new LinkedHashMap<>();
            body.put("appId", appId);
            body.put("status", e.status());
            body.put("canAccess", e.canAccess());
            body.put("trialEndsAt", e.endsAt() != null ? e.endsAt().toString() : null);
            body.put("daysLeft", e.daysLeft());
            ResponseEntity<ApiResponse<Map<String, Object>>> response = ok(body, call.context());
            call.trace().success(Map.of("status", e.status(), "success", true));
            return response;
        } catch (Exception ex) {
            call.trace().error(ex);
            throw ex;
        }
    }
}
