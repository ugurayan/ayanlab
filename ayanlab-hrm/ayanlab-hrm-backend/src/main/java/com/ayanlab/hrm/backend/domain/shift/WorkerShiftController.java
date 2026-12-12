package com.ayanlab.hrm.backend.domain.shift;

import com.ayanlab.core.annotation.ClientHeaders;
import com.ayanlab.core.annotation.RequirePermission;
import com.ayanlab.core.controller.BaseController;
import com.ayanlab.core.dto.ClientHeadersPayload;
import com.ayanlab.core.dto.response.ApiResponse;
import io.swagger.v3.oas.annotations.tags.Tag;
import java.time.Instant;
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
@Tag(name = "HRM · Marketplace Shifts", description = "B1-03 worker shift list/book/cancel")
public class WorkerShiftController extends BaseController {

    private final MarketplaceShiftService service;

    @GetMapping(value = "/hrm/api/shifts", produces = MediaType.APPLICATION_JSON_VALUE)
    @RequirePermission("hrm:shifts:read")
    public ResponseEntity<ApiResponse<List<MarketplaceShift>>> list(
            @RequestParam(required = false) Instant from,
            @RequestParam(required = false) Instant to,
            @RequestParam(required = false) UUID position_ids,
            @ClientHeaders ClientHeadersPayload headers) {
        TracedCall call = tracedCall(log, "mkt-shifts-list", "GET", "/hrm/api/shifts", headers, null, null);
        try {
            List<MarketplaceShift> data = service.listPublished(from, to, position_ids, call.context());
            call.trace().success(Map.of("count", data.size()));
            return ok(data, call.context());
        } catch (Exception e) {
            call.trace().error(e);
            throw e;
        }
    }

    @GetMapping(value = "/hrm/api/shifts/{id}", produces = MediaType.APPLICATION_JSON_VALUE)
    @RequirePermission("hrm:shifts:read")
    public ResponseEntity<ApiResponse<MarketplaceShift>> get(
            @PathVariable UUID id, @ClientHeaders ClientHeadersPayload headers) {
        TracedCall call =
                tracedCall(log, "mkt-shifts-get", "GET", "/hrm/api/shifts/{id}", headers, null, Map.of("id", id));
        try {
            return ok(service.get(id), call.context());
        } catch (Exception e) {
            call.trace().error(e);
            throw e;
        }
    }

    @PostMapping(value = "/hrm/api/shifts/{id}/bookings", produces = MediaType.APPLICATION_JSON_VALUE)
    @RequirePermission("hrm:shifts:create")
    public ResponseEntity<ApiResponse<MarketplaceBooking>> book(
            @PathVariable UUID id, @ClientHeaders ClientHeadersPayload headers) {
        TracedCall call = tracedCall(
                log, "mkt-book", "POST", "/hrm/api/shifts/{id}/bookings", headers, null, Map.of("id", id));
        try {
            MarketplaceBooking booking = service.book(id, call.context());
            call.trace().success(Map.of("bookingId", booking.getId()));
            return createdBody(booking, "Booked", call.context());
        } catch (Exception e) {
            call.trace().error(e);
            throw e;
        }
    }

    @DeleteMapping(value = "/hrm/api/bookings/{id}", produces = MediaType.APPLICATION_JSON_VALUE)
    @RequirePermission("hrm:shifts:update")
    public ResponseEntity<ApiResponse<MarketplaceBooking>> cancel(
            @PathVariable UUID id, @ClientHeaders ClientHeadersPayload headers) {
        TracedCall call =
                tracedCall(log, "mkt-cancel", "DELETE", "/hrm/api/bookings/{id}", headers, null, Map.of("id", id));
        try {
            return ok(service.cancelBooking(id, call.context()), call.context());
        } catch (Exception e) {
            call.trace().error(e);
            throw e;
        }
    }

    @GetMapping(value = "/hrm/api/me/bookings", produces = MediaType.APPLICATION_JSON_VALUE)
    @RequirePermission("hrm:shifts:read")
    public ResponseEntity<ApiResponse<List<MarketplaceBooking>>> myBookings(
            @RequestParam(required = false) String status, @ClientHeaders ClientHeadersPayload headers) {
        TracedCall call = tracedCall(log, "mkt-my-bookings", "GET", "/hrm/api/me/bookings", headers, null, null);
        try {
            return ok(service.myBookings(status, call.context()), call.context());
        } catch (Exception e) {
            call.trace().error(e);
            throw e;
        }
    }
}
