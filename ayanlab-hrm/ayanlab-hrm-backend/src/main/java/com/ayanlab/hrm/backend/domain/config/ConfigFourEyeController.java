package com.ayanlab.hrm.backend.domain.config;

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
@RequestMapping("/hrm/api/admin/config-changes")
@RequiredArgsConstructor
@Tag(name = "HRM · Config four-eye", description = "B1-15 config_changes SoD")
public class ConfigFourEyeController extends BaseController {

    private static final String BASE = "/hrm/api/admin/config-changes";
    private final ConfigFourEyeService service;

    @PostMapping(consumes = MediaType.APPLICATION_JSON_VALUE, produces = MediaType.APPLICATION_JSON_VALUE)
    @RequirePermission("hrm:settings:update")
    public ResponseEntity<ApiResponse<ConfigChangeEntity>> submit(
            @RequestBody SubmitBody body, @ClientHeaders ClientHeadersPayload headers) {
        TracedCall call = tracedCall(log, "cfg-submit", "POST", BASE, headers, body, null);
        try {
            return createdBody(
                    service.submit(body.snapshotJson(), body.note(), call.context()),
                    "Queued for four-eye",
                    call.context());
        } catch (Exception e) {
            call.trace().error(e);
            throw e;
        }
    }

    @GetMapping(value = "/pending", produces = MediaType.APPLICATION_JSON_VALUE)
    @RequirePermission("hrm:settings:read")
    public ResponseEntity<ApiResponse<List<ConfigChangeEntity>>> pending(
            @ClientHeaders ClientHeadersPayload headers) {
        TracedCall call = tracedCall(log, "cfg-pending", "GET", BASE + "/pending", headers, null, null);
        try {
            return ok(service.pending(), call.context());
        } catch (Exception e) {
            call.trace().error(e);
            throw e;
        }
    }

    @GetMapping(value = "/live", produces = MediaType.APPLICATION_JSON_VALUE)
    @RequirePermission("hrm:settings:read")
    public ResponseEntity<ApiResponse<Map<String, String>>> live(@ClientHeaders ClientHeadersPayload headers) {
        TracedCall call = tracedCall(log, "cfg-live", "GET", BASE + "/live", headers, null, null);
        try {
            return ok(service.liveSnapshot(), call.context());
        } catch (Exception e) {
            call.trace().error(e);
            throw e;
        }
    }

    @PostMapping(
            value = "/{id}/decide",
            consumes = MediaType.APPLICATION_JSON_VALUE,
            produces = MediaType.APPLICATION_JSON_VALUE)
    @RequirePermission("hrm:settings:update")
    public ResponseEntity<ApiResponse<ConfigChangeEntity>> decide(
            @PathVariable UUID id, @RequestBody DecideBody body, @ClientHeaders ClientHeadersPayload headers) {
        TracedCall call =
                tracedCall(log, "cfg-decide", "POST", BASE + "/{id}/decide", headers, body, Map.of("id", id));
        try {
            return ok(service.decide(id, body.approve(), call.context()), call.context());
        } catch (Exception e) {
            call.trace().error(e);
            throw e;
        }
    }

    public record SubmitBody(String snapshotJson, String note) {}

    public record DecideBody(boolean approve) {}
}
