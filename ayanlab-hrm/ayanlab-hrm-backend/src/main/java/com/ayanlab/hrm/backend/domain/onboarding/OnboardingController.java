package com.ayanlab.hrm.backend.domain.onboarding;

import com.ayanlab.core.annotation.ClientHeaders;
import com.ayanlab.core.annotation.RequirePermission;
import com.ayanlab.core.controller.BaseController;
import com.ayanlab.core.dto.ClientHeadersPayload;
import com.ayanlab.core.dto.response.ApiResponse;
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
@RequiredArgsConstructor
@Tag(name = "HRM · Onboarding", description = "B1-14 onboarding checklist")
public class OnboardingController extends BaseController {

    private final OnboardingService service;

    @GetMapping(value = "/hrm/api/me/onboarding", produces = MediaType.APPLICATION_JSON_VALUE)
    @RequirePermission("hrm:profile:read")
    public ResponseEntity<ApiResponse<List<OnboardingStepEntity>>> list(
            @ClientHeaders ClientHeadersPayload headers) {
        TracedCall call = tracedCall(log, "onboarding-list", "GET", "/hrm/api/me/onboarding", headers, null, null);
        try {
            return ok(service.listOrSeed(call.context()), call.context());
        } catch (Exception e) {
            call.trace().error(e);
            throw e;
        }
    }

    @PostMapping(
            value = "/hrm/api/me/onboarding/{code}/submit",
            consumes = MediaType.APPLICATION_JSON_VALUE,
            produces = MediaType.APPLICATION_JSON_VALUE)
    @RequirePermission("hrm:profile:update")
    public ResponseEntity<ApiResponse<OnboardingStepEntity>> submit(
            @PathVariable String code,
            @RequestBody SubmitBody body,
            @ClientHeaders ClientHeadersPayload headers) {
        TracedCall call = tracedCall(
                log,
                "onboarding-submit",
                "POST",
                "/hrm/api/me/onboarding/{code}/submit",
                headers,
                body,
                Map.of("code", code));
        try {
            return ok(service.submit(code, body.payloadKey(), call.context()), call.context());
        } catch (Exception e) {
            call.trace().error(e);
            throw e;
        }
    }

    public record SubmitBody(String payloadKey) {}
}
