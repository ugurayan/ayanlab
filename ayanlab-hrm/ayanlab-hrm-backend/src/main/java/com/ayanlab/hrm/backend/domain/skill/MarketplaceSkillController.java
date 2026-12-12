package com.ayanlab.hrm.backend.domain.skill;

import com.ayanlab.core.annotation.ClientHeaders;
import com.ayanlab.core.annotation.RequirePermission;
import com.ayanlab.core.controller.BaseController;
import com.ayanlab.core.dto.ClientHeadersPayload;
import com.ayanlab.core.dto.response.ApiResponse;
import io.swagger.v3.oas.annotations.tags.Tag;
import java.time.LocalDate;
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
@Tag(name = "HRM · Skills", description = "B1-06 skills + certificates")
public class MarketplaceSkillController extends BaseController {

    private final SkillAssessmentService service;

    @GetMapping(value = "/hrm/api/skills", produces = MediaType.APPLICATION_JSON_VALUE)
    @RequirePermission("hrm:skill_assessments:read")
    public ResponseEntity<ApiResponse<List<MarketplaceSkill>>> list(
            @RequestParam(required = false) UUID category_id, @ClientHeaders ClientHeadersPayload headers) {
        TracedCall call = tracedCall(log, "skills-list", "GET", "/hrm/api/skills", headers, null, null);
        try {
            return ok(service.list(category_id), call.context());
        } catch (Exception e) {
            call.trace().error(e);
            throw e;
        }
    }

    @PostMapping(
            value = "/hrm/api/skills/{id}/assessments",
            consumes = MediaType.APPLICATION_JSON_VALUE,
            produces = MediaType.APPLICATION_JSON_VALUE)
    @RequirePermission("hrm:skill_assessments:create")
    public ResponseEntity<ApiResponse<SkillAssessmentEntity>> assess(
            @PathVariable UUID id, @RequestBody AssessBody body, @ClientHeaders ClientHeadersPayload headers) {
        TracedCall call = tracedCall(
                log, "skill-assess", "POST", "/hrm/api/skills/{id}/assessments", headers, body, Map.of("id", id));
        try {
            return createdBody(
                    service.assess(id, body.method(), body.media_key(), call.context()),
                    "Assessment submitted",
                    call.context());
        } catch (Exception e) {
            call.trace().error(e);
            throw e;
        }
    }

    @PostMapping(
            value = "/hrm/api/me/certificates",
            consumes = MediaType.APPLICATION_JSON_VALUE,
            produces = MediaType.APPLICATION_JSON_VALUE)
    @RequirePermission("hrm:worker_certificates:create")
    public ResponseEntity<ApiResponse<CertificateSubmissionEntity>> certificate(
            @RequestBody CertBody body, @ClientHeaders ClientHeadersPayload headers) {
        TracedCall call = tracedCall(log, "cert-submit", "POST", "/hrm/api/me/certificates", headers, body, null);
        try {
            return createdBody(
                    service.submitCertificate(
                            body.type(), body.issuer(), body.document_key(), body.expires_on(), call.context()),
                    "Certificate submitted",
                    call.context());
        } catch (Exception e) {
            call.trace().error(e);
            throw e;
        }
    }

    public record AssessBody(String method, String media_key) {}

    public record CertBody(String type, String issuer, String document_key, LocalDate expires_on) {}
}
