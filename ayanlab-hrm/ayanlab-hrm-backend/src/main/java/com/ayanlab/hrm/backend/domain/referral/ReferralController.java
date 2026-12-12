package com.ayanlab.hrm.backend.domain.referral;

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
@Tag(name = "HRM · Referrals", description = "B1-16 referrals + contribute")
public class ReferralController extends BaseController {

    private final ReferralService service;

    @PostMapping(
            value = "/hrm/api/referrals",
            consumes = MediaType.APPLICATION_JSON_VALUE,
            produces = MediaType.APPLICATION_JSON_VALUE)
    @RequirePermission("hrm:profile:update")
    public ResponseEntity<ApiResponse<ReferralEntity>> create(
            @RequestBody CreateBody body, @ClientHeaders ClientHeadersPayload headers) {
        TracedCall call = tracedCall(log, "referral-create", "POST", "/hrm/api/referrals", headers, body, null);
        try {
            return createdBody(service.create(body.kind(), call.context()), "Referral created", call.context());
        } catch (Exception e) {
            call.trace().error(e);
            throw e;
        }
    }

    @GetMapping(value = "/hrm/api/me/referrals", produces = MediaType.APPLICATION_JSON_VALUE)
    @RequirePermission("hrm:profile:read")
    public ResponseEntity<ApiResponse<List<ReferralEntity>>> mine(@ClientHeaders ClientHeadersPayload headers) {
        TracedCall call = tracedCall(log, "referral-mine", "GET", "/hrm/api/me/referrals", headers, null, null);
        try {
            return ok(service.mine(call.context()), call.context());
        } catch (Exception e) {
            call.trace().error(e);
            throw e;
        }
    }

    @PostMapping(
            value = "/hrm/api/referrals/{code}/earn",
            consumes = MediaType.APPLICATION_JSON_VALUE,
            produces = MediaType.APPLICATION_JSON_VALUE)
    @RequirePermission("hrm:orgs:update")
    public ResponseEntity<ApiResponse<ReferralEntity>> earn(
            @PathVariable String code, @RequestBody EarnBody body, @ClientHeaders ClientHeadersPayload headers) {
        TracedCall call = tracedCall(
                log, "referral-earn", "POST", "/hrm/api/referrals/{code}/earn", headers, body, Map.of("code", code));
        try {
            return ok(service.markEarned(code, body.referredOrgId(), call.context()), call.context());
        } catch (Exception e) {
            call.trace().error(e);
            throw e;
        }
    }

    @PostMapping(
            value = "/hrm/api/business-suggestions",
            consumes = MediaType.APPLICATION_JSON_VALUE,
            produces = MediaType.APPLICATION_JSON_VALUE)
    @RequirePermission("hrm:profile:update")
    public ResponseEntity<ApiResponse<BusinessSuggestionEntity>> contribute(
            @RequestBody ContributeBody body, @ClientHeaders ClientHeadersPayload headers) {
        TracedCall call =
                tracedCall(log, "contribute", "POST", "/hrm/api/business-suggestions", headers, body, null);
        try {
            return createdBody(
                    service.contribute(body.name(), body.address(), body.contact(), body.notes(), call.context()),
                    "Suggestion queued",
                    call.context());
        } catch (Exception e) {
            call.trace().error(e);
            throw e;
        }
    }

    public record CreateBody(String kind) {}

    public record EarnBody(UUID referredOrgId) {}

    public record ContributeBody(String name, String address, String contact, String notes) {}
}
