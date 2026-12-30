package com.ayanlab.core.controller;

import com.ayanlab.core.annotation.ClientHeaders;
import com.ayanlab.core.constant.ApiPathPrefixes;
import com.ayanlab.core.dto.ClientHeadersPayload;
import com.ayanlab.core.dto.response.ApiResponse;
import com.ayanlab.core.otp.OtpPort;
import jakarta.validation.constraints.NotBlank;
import lombok.RequiredArgsConstructor;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

/**
 * Infrastructure endpoints used by the apps: request and verify an OTP (SMS or email). File uploads use
 * /core/api/files (presign and complete).
 *
 * The OTP request and verify endpoints are public in SecurityConfig, so they can be used before sign-in.
 * Rate limits for OTP requests are applied in the OTP adapter (see CacheBackedOtpAdapter).
 *
 * @createdDate 2026-12-12
 * @updateDate 2026-12-20
 */
@RestController
@RequestMapping(ApiPathPrefixes.CORE + "/infra")
@RequiredArgsConstructor
public class PlatformInfraController {

    private final OtpPort otpPort;

    @PostMapping("/otp/request")
    public ApiResponse<OtpPort.OtpRequestResult> requestOtp(
            @ClientHeaders ClientHeadersPayload headers,
            @RequestBody OtpRequestBody body
    ) {
        OtpPort.OtpRequestResult result = otpPort.request(body.channel(), body.destination(), body.purpose());
        return ApiResponse.ok(result, "OTP requested", headers != null ? headers.correlationId() : null);
    }

    @PostMapping("/otp/verify")
    public ApiResponse<OtpPort.OtpVerifyResult> verifyOtp(
            @ClientHeaders ClientHeadersPayload headers,
            @RequestBody OtpVerifyBody body
    ) {
        OtpPort.OtpVerifyResult result = otpPort.verify(body.challengeId(), body.code());
        return ApiResponse.ok(result, result.valid() ? "verified" : "rejected",
                headers != null ? headers.correlationId() : null);
    }

    public record OtpRequestBody(
            String channel,
            @NotBlank String destination,
            String purpose
    ) {}

    public record OtpVerifyBody(
            @NotBlank String challengeId,
            @NotBlank String code
    ) {}
}
