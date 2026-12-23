package com.ayanlab.core.controller;

import com.ayanlab.core.annotation.ClientHeaders;
import com.ayanlab.core.condition.CoreBusinessApi;
import com.ayanlab.core.dto.ClientHeadersPayload;
import com.ayanlab.core.dto.response.ApiResponse;
import com.ayanlab.core.entity.Organization;
import com.ayanlab.core.entity.OrganizationMembership;
import com.ayanlab.core.entity.OrganizationVerification;
import com.ayanlab.core.dto.request.OrganizationProfileRequest;
import com.ayanlab.core.enums.OrganizationDocumentRequirement;
import com.ayanlab.core.provider.AppSecurityContext;
import com.ayanlab.core.service.onboarding.OrganizationOnboardingService;
import com.ayanlab.core.service.onboarding.OrganizationOnboardingService.OrgStatusView;
import io.swagger.v3.oas.annotations.tags.Tag;
import jakarta.validation.Valid;
import jakarta.validation.constraints.NotBlank;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.http.MediaType;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.Arrays;
import java.util.List;
import java.util.Map;
import java.util.UUID;

/**
 * Self-service onboarding for a signed-in user: create or find an organisation, request to join it, upload
 * documents (through the regular files API with entityType ORGANIZATION_DOCUMENT), and submit for review.
 * Organisation admins decide join requests here; platform approvers use the admin endpoints.
 *
 * @createdDate 2026-12-21
 */
@Slf4j
@Tag(name = "Core · OnboardingController", description = "Organisation onboarding for the signed-in user")
@RestController
@RequestMapping("/core/api/onboarding")
@RequiredArgsConstructor
@CoreBusinessApi
public class OnboardingController extends BaseController {

    private final OrganizationOnboardingService onboarding;

    public record CreateOrganizationRequest(@NotBlank String name, String code, String description, UUID appId) {}
    public record JoinRequestBody(UUID appId, String message) {}
    public record JoinDecisionBody(boolean approve) {}
    public record AgreementsBody(boolean termsAccepted, boolean privacyAccepted, boolean eSignAccepted,
                                 boolean communicationsAccepted, boolean accuracyCertified) {}

    // Consumers: ayanlab-accounting-ui (src/platform.ts), ayanlab-accounting-mobile (lib/auth/platform_auth.dart). Other apps (HRM, PMS, CRM, comm, booking) do not call /core/api/onboarding.
    @GetMapping(value = "/me", produces = MediaType.APPLICATION_JSON_VALUE)
    public ResponseEntity<ApiResponse<List<OrgStatusView>>> me(@ClientHeaders ClientHeadersPayload headers) {
        var call = tracedCall(log, "onboarding-me", "GET", "/core/api/onboarding/me", headers, null, null);
        try {
            return ok(onboarding.myStatus(AppSecurityContext.currentUserId()), call.context());
        } catch (Exception e) {
            call.trace().error(e);
            throw e;
        }
    }

    // Consumers: ayanlab-accounting-ui (src/platform.ts), ayanlab-accounting-mobile (lib/auth/platform_auth.dart). Other apps (HRM, PMS, CRM, comm, booking) do not call /core/api/onboarding.
    @GetMapping(value = "/organizations/search", produces = MediaType.APPLICATION_JSON_VALUE)
    public ResponseEntity<ApiResponse<List<Organization>>> search(
            @RequestParam(value = "q", required = false) String q,
            @ClientHeaders ClientHeadersPayload headers) {
        var call = tracedCall(log, "onboarding-search-organizations", "GET", "/core/api/onboarding/organizations/search", headers, null, null);
        try {
            return ok(onboarding.searchApproved(q), call.context());
        } catch (Exception e) {
            call.trace().error(e);
            throw e;
        }
    }

    // Consumers: ayanlab-accounting-ui (src/platform.ts), ayanlab-accounting-mobile (lib/auth/platform_auth.dart). Other apps (HRM, PMS, CRM, comm, booking) do not call /core/api/onboarding.
    @GetMapping(value = "/organizations/document-requirements", produces = MediaType.APPLICATION_JSON_VALUE)
    public ResponseEntity<ApiResponse<List<Map<String, Object>>>> requirements(@ClientHeaders ClientHeadersPayload headers) {
        var call = tracedCall(log, "onboarding-document-requirements", "GET", "/core/api/onboarding/organizations/document-requirements", headers, null, null);
        try {
            List<Map<String, Object>> list = Arrays.stream(OrganizationDocumentRequirement.values())
                    .map(r -> Map.<String, Object>of("key", r.name(), "label", r.getLabel(),
                            "required", r.isRequired(), "documentType", r.getDocumentType().name()))
                    .toList();
            return ok(list, call.context());
        } catch (Exception e) {
            call.trace().error(e);
            throw e;
        }
    }

    // Consumers: ayanlab-accounting-ui (src/platform.ts), ayanlab-accounting-mobile (lib/auth/platform_auth.dart). Other apps (HRM, PMS, CRM, comm, booking) do not call /core/api/onboarding.
    @PostMapping(value = "/agreements", consumes = MediaType.APPLICATION_JSON_VALUE, produces = MediaType.APPLICATION_JSON_VALUE)
    public ResponseEntity<ApiResponse<Map<String, Object>>> acceptAgreements(
            @RequestBody AgreementsBody body,
            @ClientHeaders ClientHeadersPayload headers) {
        var call = tracedCall(log, "onboarding-accept-agreements", "POST", "/core/api/onboarding/agreements", headers, body, null);
        try {
            var at = onboarding.acceptAgreements(AppSecurityContext.currentUserId(), body.termsAccepted(),
                    body.privacyAccepted(), body.eSignAccepted(), body.communicationsAccepted(), body.accuracyCertified());
            return ok(Map.of("agreementsAcceptedAt", at), call.context());
        } catch (Exception e) {
            call.trace().error(e);
            throw e;
        }
    }

    // Consumers: ayanlab-accounting-ui (src/platform.ts), ayanlab-accounting-mobile (lib/auth/platform_auth.dart). Other apps (HRM, PMS, CRM, comm, booking) do not call /core/api/onboarding.
    @PostMapping(value = "/organizations", consumes = MediaType.APPLICATION_JSON_VALUE, produces = MediaType.APPLICATION_JSON_VALUE)
    public ResponseEntity<ApiResponse<Organization>> create(
            @Valid @RequestBody CreateOrganizationRequest body,
            @ClientHeaders ClientHeadersPayload headers) {
        var call = tracedCall(log, "onboarding-create-organization", "POST", "/core/api/onboarding/organizations", headers, body, null);
        try {
            var org = onboarding.createOrganization(AppSecurityContext.currentUserId(), body.appId(),
                    body.name(), body.code(), body.description());
            return createdBody(org, "Organisation created and sent for approval", call.context());
        } catch (Exception e) {
            call.trace().error(e);
            throw e;
        }
    }

    // Consumers: ayanlab-accounting-ui (src/platform.ts), ayanlab-accounting-mobile (lib/auth/platform_auth.dart). Other apps (HRM, PMS, CRM, comm, booking) do not call /core/api/onboarding.
    @PostMapping(value = "/organizations/{orgId}/join-requests", consumes = MediaType.APPLICATION_JSON_VALUE, produces = MediaType.APPLICATION_JSON_VALUE)
    public ResponseEntity<ApiResponse<OrganizationMembership>> requestJoin(
            @PathVariable UUID orgId,
            @RequestBody(required = false) JoinRequestBody body,
            @ClientHeaders ClientHeadersPayload headers) {
        var call = tracedCall(log, "onboarding-request-join", "POST", "/core/api/onboarding/organizations/" + orgId + "/join-requests", headers, body, null);
        try {
            var m = onboarding.requestJoin(AppSecurityContext.currentUserId(), orgId,
                    body == null ? null : body.appId(), body == null ? null : body.message());
            return createdBody(m, "Join request sent", call.context());
        } catch (Exception e) {
            call.trace().error(e);
            throw e;
        }
    }

    @GetMapping(value = "/organizations/{orgId}/join-requests", produces = MediaType.APPLICATION_JSON_VALUE)
    public ResponseEntity<ApiResponse<List<OrganizationMembership>>> joinRequests(
            @PathVariable UUID orgId,
            @ClientHeaders ClientHeadersPayload headers) {
        var call = tracedCall(log, "onboarding-list-join-requests", "GET", "/core/api/onboarding/organizations/" + orgId + "/join-requests", headers, null, null);
        try {
            return ok(onboarding.listJoinRequests(orgId, AppSecurityContext.currentUserId(), isPlatformAdmin()), call.context());
        } catch (Exception e) {
            call.trace().error(e);
            throw e;
        }
    }

    @PutMapping(value = "/organizations/{orgId}/join-requests/{userId}", consumes = MediaType.APPLICATION_JSON_VALUE, produces = MediaType.APPLICATION_JSON_VALUE)
    public ResponseEntity<ApiResponse<OrganizationMembership>> decideJoin(
            @PathVariable UUID orgId,
            @PathVariable UUID userId,
            @RequestBody JoinDecisionBody body,
            @ClientHeaders ClientHeadersPayload headers) {
        var call = tracedCall(log, "onboarding-decide-join", "PUT", "/core/api/onboarding/organizations/" + orgId + "/join-requests/" + userId, headers, body, null);
        try {
            var m = onboarding.decideJoin(orgId, userId, body.approve(), AppSecurityContext.currentUserId(), isPlatformAdmin());
            return ok(m, call.context());
        } catch (Exception e) {
            call.trace().error(e);
            throw e;
        }
    }

    // Consumers: ayanlab-accounting-ui (src/platform.ts), ayanlab-accounting-mobile (lib/auth/platform_auth.dart). Other apps (HRM, PMS, CRM, comm, booking) do not call /core/api/onboarding.
    @GetMapping(value = "/organizations/{orgId}/profile", produces = MediaType.APPLICATION_JSON_VALUE)
    public ResponseEntity<ApiResponse<Organization>> profile(
            @PathVariable UUID orgId,
            @ClientHeaders ClientHeadersPayload headers) {
        var call = tracedCall(log, "onboarding-get-profile", "GET", "/core/api/onboarding/organizations/" + orgId + "/profile", headers, null, null);
        try {
            return ok(onboarding.getProfile(orgId, AppSecurityContext.currentUserId(), isPlatformAdmin()), call.context());
        } catch (Exception e) {
            call.trace().error(e);
            throw e;
        }
    }

    // Consumers: ayanlab-accounting-ui (src/platform.ts), ayanlab-accounting-mobile (lib/auth/platform_auth.dart). Other apps (HRM, PMS, CRM, comm, booking) do not call /core/api/onboarding.
    @PutMapping(value = "/organizations/{orgId}/profile", consumes = MediaType.APPLICATION_JSON_VALUE, produces = MediaType.APPLICATION_JSON_VALUE)
    public ResponseEntity<ApiResponse<Organization>> saveProfile(
            @PathVariable UUID orgId,
            @RequestBody OrganizationProfileRequest body,
            @ClientHeaders ClientHeadersPayload headers) {
        var call = tracedCall(log, "onboarding-save-profile", "PUT", "/core/api/onboarding/organizations/" + orgId + "/profile", headers, body, null);
        try {
            return ok(onboarding.updateProfile(orgId, AppSecurityContext.currentUserId(), isPlatformAdmin(), body), call.context());
        } catch (Exception e) {
            call.trace().error(e);
            throw e;
        }
    }

    // Consumers: ayanlab-accounting-ui (src/platform.ts), ayanlab-accounting-mobile (lib/auth/platform_auth.dart). Other apps (HRM, PMS, CRM, comm, booking) do not call /core/api/onboarding.
    @PostMapping(value = "/organizations/{orgId}/submit", produces = MediaType.APPLICATION_JSON_VALUE)
    public ResponseEntity<ApiResponse<OrganizationVerification>> submit(
            @PathVariable UUID orgId,
            @ClientHeaders ClientHeadersPayload headers) {
        var call = tracedCall(log, "onboarding-submit", "POST", "/core/api/onboarding/organizations/" + orgId + "/submit", headers, null, null);
        try {
            return ok(onboarding.submit(orgId, AppSecurityContext.currentUserId(), isPlatformAdmin()), call.context());
        } catch (Exception e) {
            call.trace().error(e);
            throw e;
        }
    }

    static boolean isPlatformAdmin() {
        var ctx = AppSecurityContext.get();
        return ctx != null && (ctx.isSuperAdmin() || ctx.hasPermission("core:organizations:manage"));
    }
}
