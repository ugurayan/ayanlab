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

/** Admin catalogue of positions (job definitions) and their requirements. */
@Slf4j
@RestController
@RequestMapping("/hrm/api/admin/positions")
@RequiredArgsConstructor
@Tag(name = "HRM · Admin positions", description = "Position catalogue, job definition and requirements")
public class MarketplacePositionAdminController extends BaseController {

    private static final String BASE = "/hrm/api/admin/positions";

    private final MarketplacePositionService service;

    @GetMapping(produces = MediaType.APPLICATION_JSON_VALUE)
    @RequirePermission("hrm:positions:read")
    public ResponseEntity<ApiResponse<List<MarketplacePosition>>> list(@ClientHeaders ClientHeadersPayload headers) {
        TracedCall call = tracedCall(log, "positions-list", "GET", BASE, headers, null, null);
        try {
            List<MarketplacePosition> data = service.list();
            call.trace().success(Map.of("count", data.size()));
            return ok(data, call.context());
        } catch (Exception e) {
            call.trace().error(e);
            throw e;
        }
    }

    @PostMapping(produces = MediaType.APPLICATION_JSON_VALUE)
    @RequirePermission("hrm:positions:create")
    public ResponseEntity<ApiResponse<MarketplacePosition>> create(
            @RequestBody MarketplacePositionService.PositionUpsert body,
            @ClientHeaders ClientHeadersPayload headers) {
        TracedCall call = tracedCall(log, "positions-create", "POST", BASE, headers, null, null);
        try {
            MarketplacePosition data = service.create(body);
            call.trace().success(Map.of("id", data.getId()));
            return ok(data, call.context());
        } catch (Exception e) {
            call.trace().error(e);
            throw e;
        }
    }

    @PatchMapping(value = "/{id}", produces = MediaType.APPLICATION_JSON_VALUE)
    @RequirePermission("hrm:positions:update")
    public ResponseEntity<ApiResponse<MarketplacePosition>> update(
            @PathVariable UUID id,
            @RequestBody MarketplacePositionService.PositionUpsert body,
            @ClientHeaders ClientHeadersPayload headers) {
        TracedCall call = tracedCall(log, "positions-update", "PATCH", BASE + "/{id}", headers, null, Map.of("id", id));
        try {
            MarketplacePosition data = service.update(id, body);
            call.trace().success(Map.of("id", id));
            return ok(data, call.context());
        } catch (Exception e) {
            call.trace().error(e);
            throw e;
        }
    }

    @GetMapping(value = "/{id}/requirements", produces = MediaType.APPLICATION_JSON_VALUE)
    @RequirePermission("hrm:positions:read")
    public ResponseEntity<ApiResponse<List<PositionRequirement>>> requirements(
            @PathVariable UUID id, @ClientHeaders ClientHeadersPayload headers) {
        TracedCall call = tracedCall(
                log, "positions-reqs", "GET", BASE + "/{id}/requirements", headers, null, Map.of("id", id));
        try {
            List<PositionRequirement> data = service.requirementsOf(id);
            call.trace().success(Map.of("count", data.size()));
            return ok(data, call.context());
        } catch (Exception e) {
            call.trace().error(e);
            throw e;
        }
    }

    @PostMapping(value = "/{id}/requirements", produces = MediaType.APPLICATION_JSON_VALUE)
    @RequirePermission("hrm:positions:update")
    public ResponseEntity<ApiResponse<PositionRequirement>> addRequirement(
            @PathVariable UUID id,
            @RequestBody MarketplacePositionService.RequirementUpsert body,
            @ClientHeaders ClientHeadersPayload headers) {
        TracedCall call = tracedCall(
                log, "positions-req-add", "POST", BASE + "/{id}/requirements", headers, null, Map.of("id", id));
        try {
            PositionRequirement data = service.addRequirement(id, body);
            call.trace().success(Map.of("id", data.getId()));
            return ok(data, call.context());
        } catch (Exception e) {
            call.trace().error(e);
            throw e;
        }
    }
}
