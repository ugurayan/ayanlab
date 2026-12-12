package com.ayanlab.hrm.backend.domain.matching;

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
@Tag(name = "HRM · Shift offers", description = "Auto-acceptance offers (10 min, 1→2→4 cascade)")
public class OfferController extends BaseController {

    private final OfferService offers;

    @GetMapping(value = "/hrm/api/me/offers", produces = MediaType.APPLICATION_JSON_VALUE)
    @RequirePermission("hrm:shifts:read")
    public ResponseEntity<ApiResponse<List<ShiftOffer>>> mine(@ClientHeaders ClientHeadersPayload headers) {
        TracedCall call = tracedCall(log, "offers-mine", "GET", "/hrm/api/me/offers", headers, null, null);
        try {
            List<ShiftOffer> data = offers.mine(call.context().getUserId());
            call.trace().success(Map.of("count", data.size()));
            return ok(data, call.context());
        } catch (Exception e) {
            call.trace().error(e);
            throw e;
        }
    }

    @PostMapping(value = "/hrm/api/offers/{id}/accept", produces = MediaType.APPLICATION_JSON_VALUE)
    @RequirePermission("hrm:shifts:create")
    public ResponseEntity<ApiResponse<ShiftOffer>> accept(
            @PathVariable UUID id, @ClientHeaders ClientHeadersPayload headers) {
        TracedCall call = tracedCall(
                log, "offer-accept", "POST", "/hrm/api/offers/{id}/accept", headers, null, Map.of("id", id));
        try {
            ShiftOffer data = offers.accept(id, call.context().getUserId());
            call.trace().success(Map.of("id", id));
            return ok(data, call.context());
        } catch (Exception e) {
            call.trace().error(e);
            throw e;
        }
    }

    @PostMapping(value = "/hrm/api/offers/{id}/decline", produces = MediaType.APPLICATION_JSON_VALUE)
    @RequirePermission("hrm:shifts:create")
    public ResponseEntity<ApiResponse<ShiftOffer>> decline(
            @PathVariable UUID id, @ClientHeaders ClientHeadersPayload headers) {
        TracedCall call = tracedCall(
                log, "offer-decline", "POST", "/hrm/api/offers/{id}/decline", headers, null, Map.of("id", id));
        try {
            ShiftOffer data = offers.decline(id, call.context().getUserId());
            call.trace().success(Map.of("id", id));
            return ok(data, call.context());
        } catch (Exception e) {
            call.trace().error(e);
            throw e;
        }
    }
}
