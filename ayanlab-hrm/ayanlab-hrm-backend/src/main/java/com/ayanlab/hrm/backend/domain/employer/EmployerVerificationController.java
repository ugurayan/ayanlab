package com.ayanlab.hrm.backend.domain.employer;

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
@Tag(name = "HRM · Employer verification", description = "B1-13 employer org verification")
public class EmployerVerificationController extends BaseController {

    private final EmployerVerificationService service;

    @PostMapping(
            value = "/hrm/api/employer/verifications",
            consumes = MediaType.APPLICATION_JSON_VALUE,
            produces = MediaType.APPLICATION_JSON_VALUE)
    @RequirePermission("hrm:orgs:create")
    public ResponseEntity<ApiResponse<EmployerVerificationEntity>> submit(
            @RequestBody SubmitBody body, @ClientHeaders ClientHeadersPayload headers) {
        TracedCall call =
                tracedCall(log, "emp-verif-submit", "POST", "/hrm/api/employer/verifications", headers, body, null);
        try {
            return createdBody(
                    service.submit(
                            body.companyName(),
                            body.taxId(),
                            body.contactEmail(),
                            body.documentKey(),
                            call.context()),
                    "Verification submitted",
                    call.context());
        } catch (Exception e) {
            call.trace().error(e);
            throw e;
        }
    }

    @GetMapping(value = "/hrm/api/admin/employer-verifications", produces = MediaType.APPLICATION_JSON_VALUE)
    @RequirePermission("hrm:reviews:read")
    public ResponseEntity<ApiResponse<List<EmployerVerificationEntity>>> list(
            @RequestParam(required = false) String status, @ClientHeaders ClientHeadersPayload headers) {
        TracedCall call = tracedCall(
                log,
                "emp-verif-list",
                "GET",
                "/hrm/api/admin/employer-verifications",
                headers,
                null,
                Map.of("status", status == null ? "all" : status));
        try {
            return ok(service.list(status), call.context());
        } catch (Exception e) {
            call.trace().error(e);
            throw e;
        }
    }

    @PostMapping(
            value = "/hrm/api/admin/employer-verifications/{id}/decision",
            consumes = MediaType.APPLICATION_JSON_VALUE,
            produces = MediaType.APPLICATION_JSON_VALUE)
    @RequirePermission("hrm:reviews:update")
    public ResponseEntity<ApiResponse<EmployerVerificationEntity>> decide(
            @PathVariable UUID id,
            @RequestBody DecisionBody body,
            @ClientHeaders ClientHeadersPayload headers) {
        TracedCall call = tracedCall(
                log,
                "emp-verif-decide",
                "POST",
                "/hrm/api/admin/employer-verifications/{id}/decision",
                headers,
                body,
                Map.of("id", id));
        try {
            return ok(
                    service.decide(id, body.status(), body.reason(), body.note(), call.context()),
                    call.context());
        } catch (Exception e) {
            call.trace().error(e);
            throw e;
        }
    }

    public record SubmitBody(String companyName, String taxId, String contactEmail, String documentKey) {}

    public record DecisionBody(String status, String reason, String note) {}
}
