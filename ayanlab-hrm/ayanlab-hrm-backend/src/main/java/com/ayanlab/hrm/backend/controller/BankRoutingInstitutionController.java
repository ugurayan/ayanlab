package com.ayanlab.hrm.backend.controller;

import com.ayanlab.core.annotation.ClientHeaders;
import com.ayanlab.core.annotation.RequirePermission;
import com.ayanlab.core.controller.BaseController;
import com.ayanlab.core.dto.ClientHeadersPayload;
import com.ayanlab.core.dto.response.ApiResponse;
import com.ayanlab.hrm.backend.infra.PlatformPaymentInstrumentsClient;
import io.swagger.v3.oas.annotations.tags.Tag;
import java.util.List;
import java.util.Map;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.http.MediaType;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

@Slf4j
@RestController
@RequestMapping("/hrm/api/bank-routing-institutions")
@RequiredArgsConstructor
@Tag(name = "HRM · BankRoutingInstitution", description = "ABA routing lookup (proxied to Core)")
public class BankRoutingInstitutionController extends BaseController {

    private static final String BASE = "/hrm/api/bank-routing-institutions";

    private final PlatformPaymentInstrumentsClient paymentClient;

    @GetMapping(value = "/lookup", produces = MediaType.APPLICATION_JSON_VALUE)
    @RequirePermission("hrm:settings:read")
    public ResponseEntity<ApiResponse<Map<String, Object>>> lookup(
            @RequestParam(name = "routing") String routing,
            @ClientHeaders ClientHeadersPayload headers) {
        TracedCall call = tracedCall(log, "hrm-bank-routing-lookup", "GET", BASE + "/lookup", headers, null,
                Map.of("routing", routing == null ? "" : routing));
        try {
            Map<String, Object> row = paymentClient.lookupRouting(routing, headers);
            call.trace().success(Map.of("found", row != null));
            return ok(row, call.context());
        } catch (Exception e) {
            call.trace().error(e);
            throw e;
        }
    }

    @GetMapping(produces = MediaType.APPLICATION_JSON_VALUE)
    @RequirePermission("hrm:settings:read")
    public ResponseEntity<ApiResponse<List<Map<String, Object>>>> search(
            @RequestParam(name = "q") String query,
            @ClientHeaders ClientHeadersPayload headers) {
        TracedCall call = tracedCall(log, "hrm-bank-routing-search", "GET", BASE, headers, null, Map.of("q", query));
        try {
            List<Map<String, Object>> rows = paymentClient.searchRouting(query, headers);
            call.trace().success(Map.of("count", rows.size()));
            return ok(rows, call.context());
        } catch (Exception e) {
            call.trace().error(e);
            throw e;
        }
    }
}
