package com.ayanlab.hrm.backend.domain.earnings;

import com.ayanlab.core.annotation.ClientHeaders;
import com.ayanlab.core.annotation.RequirePermission;
import com.ayanlab.core.controller.BaseController;
import com.ayanlab.core.dto.ClientHeadersPayload;
import com.ayanlab.core.dto.response.ApiResponse;
import io.swagger.v3.oas.annotations.tags.Tag;
import java.util.Map;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.http.MediaType;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;

@Slf4j
@RestController
@RequiredArgsConstructor
@Tag(name = "HRM · Earnings", description = "B1-10 earnings summary (display only)")
public class EarningsController extends BaseController {

    private final EarningsService service;

    @GetMapping(value = "/hrm/api/me/earnings", produces = MediaType.APPLICATION_JSON_VALUE)
    @RequirePermission("hrm:earnings:read")
    public ResponseEntity<ApiResponse<Map<String, Object>>> earnings(
            @RequestParam(required = false) String month, @ClientHeaders ClientHeadersPayload headers) {
        TracedCall call = tracedCall(
                log,
                "earnings",
                "GET",
                "/hrm/api/me/earnings",
                headers,
                null,
                Map.of("month", month == null ? "" : month));
        try {
            return ok(service.summary(month, call.context()), call.context());
        } catch (Exception e) {
            call.trace().error(e);
            throw e;
        }
    }
}
