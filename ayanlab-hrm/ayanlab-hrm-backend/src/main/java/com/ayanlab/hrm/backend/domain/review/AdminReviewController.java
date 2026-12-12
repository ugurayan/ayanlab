package com.ayanlab.hrm.backend.domain.review;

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
@RequestMapping("/hrm/api/admin/review-items")
@RequiredArgsConstructor
@Tag(name = "HRM · Admin Review", description = "Review queue (B1-05)")
public class AdminReviewController extends BaseController {

    private static final String BASE = "/hrm/api/admin/review-items";
    private final ReviewItemService service;

    @GetMapping(produces = MediaType.APPLICATION_JSON_VALUE)
    @RequirePermission("hrm:reviews:read")
    public ResponseEntity<ApiResponse<List<ReviewItemEntity>>> list(
            @RequestParam(required = false) String status, @ClientHeaders ClientHeadersPayload headers) {
        TracedCall call = tracedCall(
                log, "review-list", "GET", BASE, headers, null, Map.of("status", status == null ? "all" : status));
        try {
            List<ReviewItemEntity> data = service.list(status);
            call.trace().success(Map.of("count", data.size()));
            return ok(data, call.context());
        } catch (Exception e) {
            call.trace().error(e);
            throw e;
        }
    }

    @GetMapping(value = "/{id}", produces = MediaType.APPLICATION_JSON_VALUE)
    @RequirePermission("hrm:reviews:read")
    public ResponseEntity<ApiResponse<ReviewItemEntity>> get(
            @PathVariable UUID id, @ClientHeaders ClientHeadersPayload headers) {
        TracedCall call = tracedCall(log, "review-get", "GET", BASE + "/{id}", headers, null, Map.of("id", id));
        try {
            return ok(service.get(id), call.context());
        } catch (Exception e) {
            call.trace().error(e);
            throw e;
        }
    }

    @PostMapping(value = "/{id}/claim", produces = MediaType.APPLICATION_JSON_VALUE)
    @RequirePermission("hrm:reviews:update")
    public ResponseEntity<ApiResponse<ReviewItemEntity>> claim(
            @PathVariable UUID id, @ClientHeaders ClientHeadersPayload headers) {
        TracedCall call = tracedCall(log, "review-claim", "POST", BASE + "/{id}/claim", headers, null, Map.of("id", id));
        try {
            ReviewItemEntity claimed = service.claim(id, call.context().getUserId());
            call.trace().success(Map.of("id", id));
            return ok(claimed, call.context());
        } catch (Exception e) {
            call.trace().error(e);
            throw e;
        }
    }

    @PostMapping(
            value = "/{id}/decisions",
            consumes = MediaType.APPLICATION_JSON_VALUE,
            produces = MediaType.APPLICATION_JSON_VALUE)
    @RequirePermission("hrm:reviews:update")
    public ResponseEntity<ApiResponse<ReviewItemEntity>> decide(
            @PathVariable UUID id,
            @RequestBody DecisionBody body,
            @ClientHeaders ClientHeadersPayload headers) {
        TracedCall call =
                tracedCall(log, "review-decide", "POST", BASE + "/{id}/decisions", headers, body, Map.of("id", id));
        try {
            ReviewItemEntity updated = service.decide(
                    id, body.decision(), body.reasonCode(), body.note(), call.context().getUserId(), call.context());
            call.trace().success(Map.of("id", id, "decision", body.decision()));
            return ok(updated, call.context());
        } catch (Exception e) {
            call.trace().error(e);
            throw e;
        }
    }

    public record DecisionBody(String decision, String reasonCode, String note) {}
}
