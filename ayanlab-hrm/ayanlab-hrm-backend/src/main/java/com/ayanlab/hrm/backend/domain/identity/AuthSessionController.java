package com.ayanlab.hrm.backend.domain.identity;

import com.ayanlab.core.annotation.ClientHeaders;
import com.ayanlab.core.controller.BaseController;
import com.ayanlab.core.dto.ClientHeadersPayload;
import com.ayanlab.core.dto.response.ApiResponse;
import com.ayanlab.core.otp.OtpPort;
import com.ayanlab.hrm.backend.domain.profile.ProfileOnboardingService;
import com.ayanlab.hrm.backend.infra.PlatformIdentityClient;
import com.ayanlab.hrm.backend.infra.PlatformInfraClient;
import io.swagger.v3.oas.annotations.tags.Tag;
import java.util.HashMap;
import java.util.Map;
import java.util.UUID;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.http.MediaType;
import org.springframework.http.ResponseEntity;
import org.springframework.util.StringUtils;
import org.springframework.web.bind.annotation.*;

/**
 * B1-02 — HRM OTP auth wrappers → platform {@code /core/api/infra}. Session tokens: client continues
 * with platform {@code /core/api} refresh after verify (or local stub session map for offline).
 */
@Slf4j
@RestController
@RequestMapping("/hrm/api/auth")
@RequiredArgsConstructor
@Tag(name = "HRM · Auth", description = "B1-02 OTP session")
public class AuthSessionController extends BaseController {

    private static final String BASE = "/hrm/api/auth";
    private final PlatformInfraClient platform;
    private final PlatformIdentityClient platformIdentity;
    private final ProfileOnboardingService profileOnboardingService;

    @PostMapping(
            value = "/otp/request",
            consumes = MediaType.APPLICATION_JSON_VALUE,
            produces = MediaType.APPLICATION_JSON_VALUE)
    public ResponseEntity<ApiResponse<OtpPort.OtpRequestResult>> requestOtp(
            @RequestBody OtpRequestBody body, @ClientHeaders(requireTokens = false) ClientHeadersPayload headers) {
        TracedCall call = tracedCall(log, "otp-request", "POST", BASE + "/otp/request", headers, body, null);
        try {
            OtpPort.OtpRequestResult result =
                    platform.requestOtp(body.channel(), body.destination(), body.purpose());
            call.trace().success(Map.of("challengeId", result.challengeId()));
            return ok(result, call.context());
        } catch (Exception e) {
            call.trace().error(e);
            throw e;
        }
    }

    @PostMapping(
            value = "/otp/verify",
            consumes = MediaType.APPLICATION_JSON_VALUE,
            produces = MediaType.APPLICATION_JSON_VALUE)
    public ResponseEntity<ApiResponse<Map<String, Object>>> verifyOtp(
            @RequestBody OtpVerifyBody body, @ClientHeaders(requireTokens = false) ClientHeadersPayload headers) {
        TracedCall call = tracedCall(log, "otp-verify", "POST", BASE + "/otp/verify", headers, body, null);
        try {
            OtpPort.OtpVerifyResult result = platform.verifyOtp(body.challengeId(), body.code());
            Map<String, Object> session = new HashMap<>();
            session.put("valid", result.valid());
            session.put("message", result.message() == null ? "" : result.message());
            session.put("channel", body.channel() == null ? "" : body.channel());

            if (result.valid() && StringUtils.hasText(body.channel()) && StringUtils.hasText(headers.token())) {
                try {
                    platformIdentity.completeVerification(body.channel(), headers);
                    session.put("userFlagUpdated", true);
                    if (StringUtils.hasText(headers.profileId())) {
                        UUID profileId = UUID.fromString(headers.profileId());
                        String ch = body.channel().trim().toLowerCase();
                        if ("email".equals(ch)) {
                            profileOnboardingService.notify(
                                    profileId, "email_verified", "Email verified", "Your email address was verified.");
                        } else if ("sms".equals(ch) || "mobile".equals(ch) || "phone".equals(ch)) {
                            profileOnboardingService.notify(
                                    profileId, "sms_verified", "Mobile verified", "Your mobile number was verified.");
                        }
                    }
                } catch (Exception ex) {
                    log.warn("OTP valid but mark-verified failed: {}", ex.getMessage());
                    session.put("userFlagUpdated", false);
                    session.put("userFlagError", ex.getMessage());
                }
            }

            call.trace().success(Map.of("valid", result.valid()));
            return ok(session, call.context());
        } catch (Exception e) {
            call.trace().error(e);
            throw e;
        }
    }

    @PostMapping(value = "/logout", produces = MediaType.APPLICATION_JSON_VALUE)
    public ResponseEntity<ApiResponse<Map<String, Object>>> logout(
            @ClientHeaders(requireTokens = false) ClientHeadersPayload headers) {
        TracedCall call = tracedCall(log, "logout", "POST", BASE + "/logout", headers, null, null);
        try {
            return ok(Map.of("loggedOut", true), call.context());
        } catch (Exception e) {
            call.trace().error(e);
            throw e;
        }
    }

    public record OtpRequestBody(String channel, String destination, String purpose) {}

    public record OtpVerifyBody(String challengeId, String code, String channel) {}
}
