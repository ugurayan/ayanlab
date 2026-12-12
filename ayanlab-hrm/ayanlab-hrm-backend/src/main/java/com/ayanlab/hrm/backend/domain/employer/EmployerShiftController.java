package com.ayanlab.hrm.backend.domain.employer;

import com.ayanlab.core.annotation.ClientHeaders;
import com.ayanlab.core.annotation.RequirePermission;
import com.ayanlab.core.controller.BaseController;
import com.ayanlab.core.dto.ClientHeadersPayload;
import com.ayanlab.core.dto.response.ApiResponse;
import com.ayanlab.hrm.backend.domain.shift.MarketplaceBooking;
import com.ayanlab.hrm.backend.domain.shift.MarketplaceShift;
import com.ayanlab.hrm.backend.domain.shift.MarketplaceShiftService;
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
@RequestMapping("/hrm/api/employer")
@RequiredArgsConstructor
@Tag(name = "HRM · Employer Shifts", description = "B1-08 employer shift CRUD + hire/decline")
public class EmployerShiftController extends BaseController {

    private static final String BASE = "/hrm/api/employer";
    private final MarketplaceShiftService service;

    @GetMapping(value = "/shifts", produces = MediaType.APPLICATION_JSON_VALUE)
    @RequirePermission("hrm:shifts:read")
    public ResponseEntity<ApiResponse<List<MarketplaceShift>>> listShifts(
            @ClientHeaders ClientHeadersPayload headers) {
        TracedCall call = tracedCall(log, "emp-shift-list", "GET", BASE + "/shifts", headers, null, null);
        try {
            return ok(service.listForEmployer(call.context()), call.context());
        } catch (Exception e) {
            call.trace().error(e);
            throw e;
        }
    }

    @GetMapping(value = "/bookings", produces = MediaType.APPLICATION_JSON_VALUE)
    @RequirePermission("hrm:shifts:read")
    public ResponseEntity<ApiResponse<List<Map<String, Object>>>> listBookings(
            @ClientHeaders ClientHeadersPayload headers) {
        TracedCall call = tracedCall(log, "emp-booking-list", "GET", BASE + "/bookings", headers, null, null);
        try {
            return ok(service.listOpsBookings(call.context()), call.context());
        } catch (Exception e) {
            call.trace().error(e);
            throw e;
        }
    }

    @PostMapping(value = "/shifts", consumes = MediaType.APPLICATION_JSON_VALUE, produces = MediaType.APPLICATION_JSON_VALUE)
    @RequirePermission("hrm:shifts:create")
    public ResponseEntity<ApiResponse<MarketplaceShift>> create(
            @RequestBody MarketplaceShift body, @ClientHeaders ClientHeadersPayload headers) {
        TracedCall call = tracedCall(log, "emp-shift-create", "POST", BASE + "/shifts", headers, body, null);
        try {
            MarketplaceShift created = service.createDraft(body, call.context());
            return createdBody(created, "Draft created", call.context());
        } catch (Exception e) {
            call.trace().error(e);
            throw e;
        }
    }

    @PostMapping(value = "/shifts/{id}/submit", produces = MediaType.APPLICATION_JSON_VALUE)
    @RequirePermission("hrm:shifts:update")
    public ResponseEntity<ApiResponse<MarketplaceShift>> submit(
            @PathVariable UUID id, @ClientHeaders ClientHeadersPayload headers) {
        TracedCall call =
                tracedCall(log, "emp-shift-submit", "POST", BASE + "/shifts/{id}/submit", headers, null, Map.of("id", id));
        try {
            return ok(service.submitForReview(id, call.context()), call.context());
        } catch (Exception e) {
            call.trace().error(e);
            throw e;
        }
    }

    @GetMapping(value = "/shifts/{id}/candidates", produces = MediaType.APPLICATION_JSON_VALUE)
    @RequirePermission("hrm:shifts:read")
    public ResponseEntity<ApiResponse<List<MarketplaceBooking>>> candidates(
            @PathVariable UUID id, @ClientHeaders ClientHeadersPayload headers) {
        TracedCall call = tracedCall(
                log, "emp-candidates", "GET", BASE + "/shifts/{id}/candidates", headers, null, Map.of("id", id));
        try {
            return ok(service.candidates(id), call.context());
        } catch (Exception e) {
            call.trace().error(e);
            throw e;
        }
    }

    @PostMapping(
            value = "/bookings/{id}/decision",
            consumes = MediaType.APPLICATION_JSON_VALUE,
            produces = MediaType.APPLICATION_JSON_VALUE)
    @RequirePermission("hrm:shifts:update")
    public ResponseEntity<ApiResponse<MarketplaceBooking>> decision(
            @PathVariable UUID id, @RequestBody DecisionBody body, @ClientHeaders ClientHeadersPayload headers) {
        TracedCall call = tracedCall(
                log, "emp-decision", "POST", BASE + "/bookings/{id}/decision", headers, body, Map.of("id", id));
        try {
            return ok(
                    service.employerDecision(id, body.decision(), body.reasonCode(), body.note(), call.context()),
                    call.context());
        } catch (Exception e) {
            call.trace().error(e);
            throw e;
        }
    }

    @PatchMapping(
            value = "/shifts/{id}/hiring",
            consumes = MediaType.APPLICATION_JSON_VALUE,
            produces = MediaType.APPLICATION_JSON_VALUE)
    @RequirePermission("hrm:shifts:update")
    public ResponseEntity<ApiResponse<MarketplaceShift>> hiring(
            @PathVariable UUID id, @RequestBody HiringBody body, @ClientHeaders ClientHeadersPayload headers) {
        TracedCall call =
                tracedCall(log, "emp-hiring", "PATCH", BASE + "/shifts/{id}/hiring", headers, body, Map.of("id", id));
        try {
            return ok(service.updateHiring(id, body.hiringMode(), body.stopHiring(), call.context()), call.context());
        } catch (Exception e) {
            call.trace().error(e);
            throw e;
        }
    }

    @PostMapping(value = "/bookings/{id}/check-in", produces = MediaType.APPLICATION_JSON_VALUE)
    @RequirePermission("hrm:shifts:update")
    public ResponseEntity<ApiResponse<MarketplaceBooking>> checkIn(
            @PathVariable UUID id, @ClientHeaders ClientHeadersPayload headers) {
        TracedCall call = tracedCall(
                log, "emp-checkin", "POST", BASE + "/bookings/{id}/check-in", headers, null, Map.of("id", id));
        try {
            return ok(service.checkIn(id, call.context()), call.context());
        } catch (Exception e) {
            call.trace().error(e);
            throw e;
        }
    }

    @PostMapping(value = "/bookings/{id}/complete", produces = MediaType.APPLICATION_JSON_VALUE)
    @RequirePermission("hrm:shifts:update")
    public ResponseEntity<ApiResponse<MarketplaceBooking>> complete(
            @PathVariable UUID id, @ClientHeaders ClientHeadersPayload headers) {
        TracedCall call = tracedCall(
                log, "emp-complete", "POST", BASE + "/bookings/{id}/complete", headers, null, Map.of("id", id));
        try {
            return ok(service.complete(id, call.context()), call.context());
        } catch (Exception e) {
            call.trace().error(e);
            throw e;
        }
    }

    @PostMapping(value = "/bookings/{id}/no-show", produces = MediaType.APPLICATION_JSON_VALUE)
    @RequirePermission("hrm:shifts:update")
    public ResponseEntity<ApiResponse<MarketplaceBooking>> noShow(
            @PathVariable UUID id, @ClientHeaders ClientHeadersPayload headers) {
        TracedCall call = tracedCall(
                log, "emp-noshow", "POST", BASE + "/bookings/{id}/no-show", headers, null, Map.of("id", id));
        try {
            return ok(service.markNoShow(id, call.context()), call.context());
        } catch (Exception e) {
            call.trace().error(e);
            throw e;
        }
    }

    @PostMapping(
            value = "/bookings/{id}/rating",
            consumes = MediaType.APPLICATION_JSON_VALUE,
            produces = MediaType.APPLICATION_JSON_VALUE)
    @RequirePermission("hrm:shifts:update")
    public ResponseEntity<ApiResponse<MarketplaceBooking>> rating(
            @PathVariable UUID id, @RequestBody RatingBody body, @ClientHeaders ClientHeadersPayload headers) {
        TracedCall call = tracedCall(
                log, "emp-rating", "POST", BASE + "/bookings/{id}/rating", headers, body, Map.of("id", id));
        try {
            return ok(service.rateWorker(id, body.stars(), body.note(), call.context()), call.context());
        } catch (Exception e) {
            call.trace().error(e);
            throw e;
        }
    }

    @PostMapping(
            value = "/shifts/{id}/cancel",
            consumes = MediaType.APPLICATION_JSON_VALUE,
            produces = MediaType.APPLICATION_JSON_VALUE)
    @RequirePermission("hrm:shifts:update")
    public ResponseEntity<ApiResponse<MarketplaceShift>> cancelShift(
            @PathVariable UUID id, @RequestBody CancelBody body, @ClientHeaders ClientHeadersPayload headers) {
        TracedCall call = tracedCall(
                log, "emp-shift-cancel", "POST", BASE + "/shifts/{id}/cancel", headers, body, Map.of("id", id));
        try {
            return ok(service.employerCancelShift(id, body.reason(), call.context()), call.context());
        } catch (Exception e) {
            call.trace().error(e);
            throw e;
        }
    }

    public record DecisionBody(String decision, String reasonCode, String note) {}

    public record HiringBody(String hiringMode, Boolean stopHiring) {}

    public record RatingBody(int stars, String note) {}

    public record CancelBody(String reason) {}
}
