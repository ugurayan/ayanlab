package com.ayanlab.hrm.backend.domain.job;

import com.ayanlab.core.annotation.ClientHeaders;
import com.ayanlab.core.annotation.RequirePermission;
import com.ayanlab.core.controller.BaseController;
import com.ayanlab.core.dto.ClientHeadersPayload;
import com.ayanlab.core.dto.response.ApiResponse;
import io.swagger.v3.oas.annotations.tags.Tag;
import java.util.List;
import java.util.Map;
import java.util.UUID;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.http.MediaType;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

@Slf4j
@RestController
@RequiredArgsConstructor
@Tag(name = "HRM · Marketplace Jobs", description = "B1-17 open/applied + easy apply")
public class MarketplaceJobController extends BaseController {

    private final MarketplaceJobService service;

    @GetMapping(value = "/hrm/api/marketplace/jobs", produces = MediaType.APPLICATION_JSON_VALUE)
    @RequirePermission("hrm:jobs:read")
    public ResponseEntity<ApiResponse<List<MarketplaceJobPosting>>> list(
            @RequestParam(defaultValue = "false") boolean interviewsOnly,
            @RequestParam(defaultValue = "false") boolean easyApplyOnly,
            @ClientHeaders ClientHeadersPayload headers) {
        TracedCall call =
                tracedCall(log, "mkt-jobs-list", "GET", "/hrm/api/marketplace/jobs", headers, null, null);
        try {
            return ok(service.listOpen(interviewsOnly, easyApplyOnly), call.context());
        } catch (Exception e) {
            call.trace().error(e);
            throw e;
        }
    }

    @PostMapping(
            value = "/hrm/api/marketplace/jobs/{id}/applications",
            produces = MediaType.APPLICATION_JSON_VALUE)
    @RequirePermission("hrm:applications:create")
    public ResponseEntity<ApiResponse<MarketplaceJobApplication>> apply(
            @PathVariable UUID id,
            @RequestParam(defaultValue = "false") boolean easyApply,
            @ClientHeaders ClientHeadersPayload headers) {
        TracedCall call = tracedCall(
                log,
                "mkt-jobs-apply",
                "POST",
                "/hrm/api/marketplace/jobs/{id}/applications",
                headers,
                null,
                Map.of("id", id));
        try {
            return createdBody(service.apply(id, easyApply, call.context()), "Applied", call.context());
        } catch (Exception e) {
            call.trace().error(e);
            throw e;
        }
    }

    @GetMapping(value = "/hrm/api/me/job-applications", produces = MediaType.APPLICATION_JSON_VALUE)
    @RequirePermission("hrm:applications:read")
    public ResponseEntity<ApiResponse<List<MarketplaceJobApplication>>> mine(
            @ClientHeaders ClientHeadersPayload headers) {
        TracedCall call =
                tracedCall(log, "mkt-jobs-mine", "GET", "/hrm/api/me/job-applications", headers, null, null);
        try {
            return ok(service.myApplications(call.context()), call.context());
        } catch (Exception e) {
            call.trace().error(e);
            throw e;
        }
    }

    @PostMapping(
            value = "/hrm/api/marketplace/jobs",
            consumes = MediaType.APPLICATION_JSON_VALUE,
            produces = MediaType.APPLICATION_JSON_VALUE)
    @RequirePermission("hrm:jobs:create")
    public ResponseEntity<ApiResponse<MarketplaceJobPosting>> create(
            @RequestBody MarketplaceJobPosting body, @ClientHeaders ClientHeadersPayload headers) {
        TracedCall call = tracedCall(log, "mkt-jobs-create", "POST", "/hrm/api/marketplace/jobs", headers, body, null);
        try {
            return createdBody(service.create(body, call.context()), "Job created", call.context());
        } catch (Exception e) {
            call.trace().error(e);
            throw e;
        }
    }
}
