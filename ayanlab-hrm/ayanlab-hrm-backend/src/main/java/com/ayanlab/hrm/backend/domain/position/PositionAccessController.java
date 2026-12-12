package com.ayanlab.hrm.backend.domain.position;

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
@Tag(name = "HRM · Position Access", description = "B1-04 worker position access")
public class PositionAccessController extends BaseController {

    private final PositionAccessService service;

    @PostMapping(value = "/hrm/api/positions/{id}/apply", produces = MediaType.APPLICATION_JSON_VALUE)
    @RequirePermission("hrm:position_access:create")
    public ResponseEntity<ApiResponse<WorkerPositionAccess>> apply(
            @PathVariable UUID id, @ClientHeaders ClientHeadersPayload headers) {
        TracedCall call = tracedCall(
                log, "position-apply", "POST", "/hrm/api/positions/{id}/apply", headers, null, Map.of("id", id));
        try {
            WorkerPositionAccess data = service.apply(id, call.context());
            call.trace().success(Map.of("state", data.getState()));
            return createdBody(data, "Application recorded", call.context());
        } catch (Exception e) {
            call.trace().error(e);
            throw e;
        }
    }

    @GetMapping(value = "/hrm/api/me/position-access", produces = MediaType.APPLICATION_JSON_VALUE)
    @RequirePermission("hrm:position_access:read")
    public ResponseEntity<ApiResponse<Map<String, Object>>> myAccess(@ClientHeaders ClientHeadersPayload headers) {
        TracedCall call =
                tracedCall(log, "position-access-me", "GET", "/hrm/api/me/position-access", headers, null, null);
        try {
            return ok(service.myAccess(call.context()), call.context());
        } catch (Exception e) {
            call.trace().error(e);
            throw e;
        }
    }

    @GetMapping(value = "/hrm/api/positions/{id}/requirements", produces = MediaType.APPLICATION_JSON_VALUE)
    @RequirePermission("hrm:position_access:read")
    public ResponseEntity<ApiResponse<List<Map<String, Object>>>> requirements(
            @PathVariable UUID id, @ClientHeaders ClientHeadersPayload headers) {
        TracedCall call = tracedCall(
                log,
                "position-requirements",
                "GET",
                "/hrm/api/positions/{id}/requirements",
                headers,
                null,
                Map.of("id", id));
        try {
            return ok(service.requirementsFor(id, call.context()), call.context());
        } catch (Exception e) {
            call.trace().error(e);
            throw e;
        }
    }
}
