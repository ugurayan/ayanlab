package com.ayanlab.core.controller;

import com.ayanlab.core.annotation.ClientHeaders;
import com.ayanlab.core.annotation.RequirePermission;
import com.ayanlab.core.condition.CoreBusinessApi;
import com.ayanlab.core.dto.ClientHeadersPayload;
import com.ayanlab.core.dto.response.ApiResponse;
import com.ayanlab.core.entity.CloudFile;
import com.ayanlab.core.entity.OrganizationVerification;
import com.ayanlab.core.enums.OrganizationDecision;
import com.ayanlab.core.enums.OrganizationVerificationStatus;
import com.ayanlab.core.provider.AppSecurityContext;
import com.ayanlab.core.service.ICloudFileService;
import com.ayanlab.core.service.onboarding.OrganizationOnboardingService;
import com.ayanlab.core.service.onboarding.OrganizationOnboardingService.AdminOrgDetail;
import com.ayanlab.core.service.onboarding.OrganizationOnboardingService.AdminQueueItem;
import io.swagger.v3.oas.annotations.tags.Tag;
import jakarta.validation.Valid;
import jakarta.validation.constraints.NotNull;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.http.MediaType;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.List;
import java.util.Map;
import java.util.UUID;

/**
 * Platform approvals for organisations and their documents. Used by application administrators (SUPER_ADMIN or
 * any holder of core:organizations:manage). Every action is recorded in the organisation's event history.
 *
 * @createdDate 2026-12-21
 */
@Slf4j
@Tag(name = "Core · AdminOnboardingController", description = "Platform approval queue for organisations and documents")
@RestController
@RequestMapping("/core/api/admin/onboarding")
@RequiredArgsConstructor
@CoreBusinessApi
@RequirePermission("core:organizations:manage")
public class AdminOnboardingController extends BaseController {

    private static final String BASE = "/core/api/admin/onboarding";

    private final OrganizationOnboardingService onboarding;
    private final ICloudFileService cloudFiles;

    public record DecisionBody(@NotNull OrganizationDecision decision, String note) {}
    public record DocumentReviewBody(boolean approve, String reason) {}

    public record DocumentView(UUID fileId, String requirement, String originalFileName, String status,
                               Boolean approved, String reviewNote) {}

    @GetMapping(value = "/organizations", produces = MediaType.APPLICATION_JSON_VALUE)
    public ResponseEntity<ApiResponse<List<AdminQueueItem>>> queue(
            @RequestParam(value = "status", required = false) List<OrganizationVerificationStatus> status,
            @ClientHeaders ClientHeadersPayload headers) {
        var call = tracedCall(log, "admin-onboarding-queue", "GET", BASE + "/organizations", headers, null, null);
        try {
            var statuses = (status == null || status.isEmpty())
                    ? List.of(OrganizationVerificationStatus.SUBMITTED, OrganizationVerificationStatus.IN_REVIEW,
                              OrganizationVerificationStatus.NEEDS_DOCUMENTS)
                    : status;
            return ok(onboarding.adminQueue(statuses), call.context());
        } catch (Exception e) {
            call.trace().error(e);
            throw e;
        }
    }

    @GetMapping(value = "/organizations/{orgId}", produces = MediaType.APPLICATION_JSON_VALUE)
    public ResponseEntity<ApiResponse<Map<String, Object>>> detail(
            @PathVariable UUID orgId,
            @ClientHeaders ClientHeadersPayload headers) {
        var call = tracedCall(log, "admin-onboarding-detail", "GET", BASE + "/organizations/" + orgId, headers, null, null);
        try {
            AdminOrgDetail d = onboarding.adminDetail(orgId);
            var body = new java.util.LinkedHashMap<String, Object>();
            body.put("organization", d.organization());
            body.put("verification", d.verification());
            body.put("events", d.events());
            body.put("documents", d.documents().stream().map(AdminOnboardingController::toDocumentView).toList());
            body.put("joinRequests", d.joinRequests());
            body.put("unapprovedRequiredDocuments", d.unapprovedRequiredDocuments());
            return ok(body, call.context());
        } catch (Exception e) {
            call.trace().error(e);
            throw e;
        }
    }

    @PostMapping(value = "/organizations/{orgId}/start-review", produces = MediaType.APPLICATION_JSON_VALUE)
    public ResponseEntity<ApiResponse<OrganizationVerification>> startReview(
            @PathVariable UUID orgId,
            @ClientHeaders ClientHeadersPayload headers) {
        var call = tracedCall(log, "admin-onboarding-start-review", "POST", BASE + "/organizations/" + orgId + "/start-review", headers, null, null);
        try {
            return ok(onboarding.startReview(orgId, AppSecurityContext.currentUserId()), call.context());
        } catch (Exception e) {
            call.trace().error(e);
            throw e;
        }
    }

    @PostMapping(value = "/organizations/{orgId}/decision", consumes = MediaType.APPLICATION_JSON_VALUE, produces = MediaType.APPLICATION_JSON_VALUE)
    public ResponseEntity<ApiResponse<OrganizationVerification>> decide(
            @PathVariable UUID orgId,
            @Valid @RequestBody DecisionBody body,
            @ClientHeaders ClientHeadersPayload headers) {
        var call = tracedCall(log, "admin-onboarding-decision", "POST", BASE + "/organizations/" + orgId + "/decision", headers, body, null);
        try {
            return ok(onboarding.decide(orgId, body.decision(), body.note(), AppSecurityContext.currentUserId()), call.context());
        } catch (Exception e) {
            call.trace().error(e);
            throw e;
        }
    }

    @PostMapping(value = "/documents/{fileId}/review", consumes = MediaType.APPLICATION_JSON_VALUE, produces = MediaType.APPLICATION_JSON_VALUE)
    public ResponseEntity<ApiResponse<CloudFile>> reviewDocument(
            @PathVariable UUID fileId,
            @RequestBody DocumentReviewBody body,
            @ClientHeaders ClientHeadersPayload headers) {
        var call = tracedCall(log, "admin-onboarding-review-document", "POST", BASE + "/documents/" + fileId + "/review", headers, body, null);
        try {
            CloudFile file = body.approve()
                    ? cloudFiles.approve(fileId, null, call.context())
                    : cloudFiles.reject(fileId, body.reason(), call.context());
            return ok(file, call.context());
        } catch (Exception e) {
            call.trace().error(e);
            throw e;
        }
    }

    static DocumentView toDocumentView(CloudFile f) {
        return new DocumentView(f.getId(), f.getEntityName(), f.getOriginalFileName(),
                f.getStatus() == null ? null : f.getStatus().name(), f.getIsApproved(), f.getApprovalDescription());
    }
}
