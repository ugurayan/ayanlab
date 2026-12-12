package com.ayanlab.hrm.backend.domain.attire;

import com.ayanlab.core.annotation.ClientHeaders;
import com.ayanlab.core.annotation.RequirePermission;
import com.ayanlab.core.controller.BaseController;
import com.ayanlab.core.dto.ClientHeadersPayload;
import com.ayanlab.core.dto.response.ApiResponse;
import com.ayanlab.core.upload.PresignedUploadPort;
import com.ayanlab.hrm.backend.infra.PlatformInfraClient;
import io.swagger.v3.oas.annotations.tags.Tag;
import java.util.List;
import java.util.UUID;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.http.MediaType;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

@Slf4j
@RestController
@RequiredArgsConstructor
@Tag(name = "HRM · Attire", description = "B1-06 attire + uploads presign")
public class AttireController extends BaseController {

    private final AttireService service;
    private final PlatformInfraClient platform;

    @GetMapping(value = "/hrm/api/attire-types", produces = MediaType.APPLICATION_JSON_VALUE)
    @RequirePermission("hrm:attire_verifications:read")
    public ResponseEntity<ApiResponse<List<AttireTypeEntity>>> types(@ClientHeaders ClientHeadersPayload headers) {
        TracedCall call = tracedCall(log, "attire-types", "GET", "/hrm/api/attire-types", headers, null, null);
        try {
            return ok(service.listTypes(), call.context());
        } catch (Exception e) {
            call.trace().error(e);
            throw e;
        }
    }

    @PostMapping(
            value = "/hrm/api/attire-submissions",
            consumes = MediaType.APPLICATION_JSON_VALUE,
            produces = MediaType.APPLICATION_JSON_VALUE)
    @RequirePermission("hrm:attire_verifications:create")
    public ResponseEntity<ApiResponse<AttireSubmissionEntity>> submit(
            @RequestBody SubmitBody body, @ClientHeaders ClientHeadersPayload headers) {
        TracedCall call =
                tracedCall(log, "attire-submit", "POST", "/hrm/api/attire-submissions", headers, body, null);
        try {
            return createdBody(
                    service.submit(body.attire_type_id(), body.photo_key(), call.context()),
                    "Submitted",
                    call.context());
        } catch (Exception e) {
            call.trace().error(e);
            throw e;
        }
    }

    @PostMapping(
            value = "/hrm/api/uploads/presign",
            consumes = MediaType.APPLICATION_JSON_VALUE,
            produces = MediaType.APPLICATION_JSON_VALUE)
    @RequirePermission("hrm:attire_verifications:create")
    public ResponseEntity<ApiResponse<PresignedUploadPort.PresignResult>> presign(
            @RequestBody PresignBody body, @ClientHeaders ClientHeadersPayload headers) {
        TracedCall call = tracedCall(log, "uploads-presign", "POST", "/hrm/api/uploads/presign", headers, body, null);
        try {
            PresignedUploadPort.PresignResult result =
                    platform.presign(body.objectKey(), body.contentType(), body.ttlSeconds());
            return ok(result, call.context());
        } catch (Exception e) {
            call.trace().error(e);
            throw e;
        }
    }

    public record SubmitBody(UUID attire_type_id, String photo_key) {}

    public record PresignBody(String objectKey, String contentType, Long ttlSeconds) {}
}
