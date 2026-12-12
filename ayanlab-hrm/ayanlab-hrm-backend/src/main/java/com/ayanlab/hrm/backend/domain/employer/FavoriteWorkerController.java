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
@RequestMapping("/hrm/api/employer/favorites")
@RequiredArgsConstructor
@Tag(name = "HRM · Favorites", description = "B1-18 favorite workers / re-invite")
public class FavoriteWorkerController extends BaseController {

    private static final String BASE = "/hrm/api/employer/favorites";
    private final FavoriteWorkerService service;

    @GetMapping(produces = MediaType.APPLICATION_JSON_VALUE)
    @RequirePermission("hrm:workers:read")
    public ResponseEntity<ApiResponse<List<FavoriteWorkerEntity>>> list(
            @ClientHeaders ClientHeadersPayload headers) {
        TracedCall call = tracedCall(log, "fav-list", "GET", BASE, headers, null, null);
        try {
            return ok(service.listEligible(call.context()), call.context());
        } catch (Exception e) {
            call.trace().error(e);
            throw e;
        }
    }

    @PostMapping(consumes = MediaType.APPLICATION_JSON_VALUE, produces = MediaType.APPLICATION_JSON_VALUE)
    @RequirePermission("hrm:workers:update")
    public ResponseEntity<ApiResponse<FavoriteWorkerEntity>> upsert(
            @RequestBody UpsertBody body, @ClientHeaders ClientHeadersPayload headers) {
        TracedCall call = tracedCall(log, "fav-upsert", "POST", BASE, headers, body, null);
        try {
            return ok(
                    service.upsert(body.workerId(), body.role(), body.rating(), body.eligible(), call.context()),
                    call.context());
        } catch (Exception e) {
            call.trace().error(e);
            throw e;
        }
    }

    @PostMapping(value = "/{workerId}/invite", produces = MediaType.APPLICATION_JSON_VALUE)
    @RequirePermission("hrm:workers:update")
    public ResponseEntity<ApiResponse<FavoriteWorkerEntity>> invite(
            @PathVariable UUID workerId, @ClientHeaders ClientHeadersPayload headers) {
        TracedCall call = tracedCall(
                log, "fav-invite", "POST", BASE + "/{workerId}/invite", headers, null, Map.of("workerId", workerId));
        try {
            return ok(service.invite(workerId, call.context()), call.context());
        } catch (Exception e) {
            call.trace().error(e);
            throw e;
        }
    }

    public record UpsertBody(UUID workerId, String role, Double rating, boolean eligible) {}
}
