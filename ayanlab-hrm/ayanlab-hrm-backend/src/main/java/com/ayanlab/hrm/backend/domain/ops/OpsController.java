package com.ayanlab.hrm.backend.domain.ops;

import com.ayanlab.core.annotation.ClientHeaders;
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
import org.springframework.web.bind.annotation.RestController;

@Slf4j
@RestController
@RequiredArgsConstructor
@Tag(name = "HRM · Ops", description = "Q4-03 feature flags + min app version")
public class OpsController extends BaseController {

    private final OpsProperties ops;

    @GetMapping(value = "/hrm/api/ops/app-version", produces = MediaType.APPLICATION_JSON_VALUE)
    public ResponseEntity<ApiResponse<Map<String, Object>>> appVersion(
            @ClientHeaders(requireTokens = false) ClientHeadersPayload headers) {
        TracedCall call =
                tracedCall(log, "ops-app-version", "GET", "/hrm/api/ops/app-version", headers, null, null);
        Map<String, Object> body = Map.of(
                "minAppVersion", ops.getMinAppVersion(),
                "latestAppVersion", ops.getLatestAppVersion(),
                "forceUpdate", ops.isForceUpdate());
        call.trace().success(body);
        return ok(body, call.context());
    }

    @GetMapping(value = "/hrm/api/ops/feature-flags", produces = MediaType.APPLICATION_JSON_VALUE)
    public ResponseEntity<ApiResponse<Map<String, Boolean>>> featureFlags(
            @ClientHeaders(requireTokens = false) ClientHeadersPayload headers) {
        TracedCall call =
                tracedCall(log, "ops-flags", "GET", "/hrm/api/ops/feature-flags", headers, null, null);
        call.trace().success(Map.of("count", ops.getFeatureFlags().size()));
        return ok(ops.getFeatureFlags(), call.context());
    }
}
