package com.ayanlab.hrm.backend.domain.attire;

import com.ayanlab.core.annotation.ClientHeaders;
import com.ayanlab.core.annotation.RequirePermission;
import com.ayanlab.core.controller.BaseController;
import com.ayanlab.core.dto.ClientHeadersPayload;
import com.ayanlab.core.dto.response.ApiResponse;
import com.ayanlab.core.exception.BadRequestException;
import com.ayanlab.hrm.backend.infra.PlatformFilesClient;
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
    private final PlatformFilesClient files;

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
            UUID workerId = requireWorker(call.context());
            PlatformFilesClient.FileView file = files.complete(body.file_id(), headers);
            if (!workerId.equals(file.entityId()) || !"UPLOADED".equals(file.status())) {
                throw new BadRequestException("attire photo upload is not complete for this user");
            }
            return createdBody(
                    service.submit(body.attire_type_id(), body.file_id().toString(), call.context()),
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
    public ResponseEntity<ApiResponse<PlatformFilesClient.PresignResult>> presign(
            @RequestBody PresignBody body, @ClientHeaders ClientHeadersPayload headers) {
        TracedCall call = tracedCall(log, "uploads-presign", "POST", "/hrm/api/uploads/presign", headers, body, null);
        try {
            UUID workerId = requireWorker(call.context());
            PlatformFilesClient.PresignResult result = files.presign(
                    new PlatformFilesClient.PresignRequest(
                            body.originalFileName(),
                            body.contentType(),
                            body.sizeBytes(),
                            ATTIRE_ENTITY_TYPE,
                            workerId,
                            "IMAGE",
                            true,
                            false),
                    headers);
            return createdBody(result, "Upload URL created", call.context());
        } catch (Exception e) {
            call.trace().error(e);
            throw e;
        }
    }

    /** file_id is the id returned by /hrm/api/uploads/presign after the bytes were uploaded. */
    public record SubmitBody(UUID attire_type_id, UUID file_id) {}

    public record PresignBody(String originalFileName, String contentType, Long sizeBytes) {}

    private static final String ATTIRE_ENTITY_TYPE = "attire_photo";

    private static UUID requireWorker(com.ayanlab.core.dto.CoreContext ctx) {
        if (ctx == null || ctx.getUserId() == null) {
            throw new BadRequestException("authenticated user required");
        }
        return ctx.getUserId();
    }
}
