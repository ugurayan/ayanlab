package com.ayanlab.core.controller;

import com.ayanlab.core.annotation.ClientHeaders;
import com.ayanlab.core.constant.ApiPathPrefixes;
import com.ayanlab.core.dto.ClientHeadersPayload;
import com.ayanlab.core.dto.response.ApiResponse;
import com.ayanlab.core.infra.PlatformInfraProperties;
import com.ayanlab.core.otp.OtpPort;
import com.ayanlab.core.upload.ExifCleanupPort;
import com.ayanlab.core.upload.PresignedUploadPort;
import jakarta.validation.constraints.NotBlank;
import lombok.RequiredArgsConstructor;
import org.springframework.util.StringUtils;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import java.time.Duration;
import java.util.Map;
import java.util.UUID;

/**
 * Thin platform endpoints for OTP + GCS presign (product backends may call these or inject ports).
 */
@RestController
@RequestMapping(ApiPathPrefixes.CORE + "/infra")
@RequiredArgsConstructor
public class PlatformInfraController {

    private final OtpPort otpPort;
    private final PresignedUploadPort uploadPort;
    private final ExifCleanupPort exifCleanupPort;
    private final PlatformInfraProperties props;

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

    @PostMapping("/uploads/presign")
    public ApiResponse<PresignedUploadPort.PresignResult> presign(
            @ClientHeaders ClientHeadersPayload headers,
            @RequestBody PresignBody body
    ) {
        String folder = StringUtils.hasText(props.getUpload().getDefaultFolder())
                ? props.getUpload().getDefaultFolder()
                : "uploads/";
        if (!folder.endsWith("/")) {
            folder = folder + "/";
        }
        String key = StringUtils.hasText(body.objectKey())
                ? body.objectKey()
                : folder + UUID.randomUUID() + extensionFor(body.contentType());
        Duration ttl = body.ttlSeconds() == null
                ? null
                : Duration.ofSeconds(Math.max(60, body.ttlSeconds()));
        PresignedUploadPort.PresignResult result = uploadPort.createUploadUrl(
                key,
                body.contentType(),
                ttl,
                body.metadata()
        );
        return ApiResponse.ok(result, "presigned", headers != null ? headers.correlationId() : null);
    }

    @PostMapping("/uploads/complete")
    public ApiResponse<Map<String, Object>> completeUpload(
            @ClientHeaders ClientHeadersPayload headers,
            @RequestBody CompleteUploadBody body
    ) {
        exifCleanupPort.stripMetadata(body.objectKey());
        return ApiResponse.ok(
                Map.of("objectKey", body.objectKey(), "exifStripTriggered", true),
                "upload complete",
                headers != null ? headers.correlationId() : null
        );
    }

    private static String extensionFor(String contentType) {
        if (contentType == null) {
            return "";
        }
        return switch (contentType.toLowerCase()) {
            case "image/jpeg", "image/jpg" -> ".jpg";
            case "image/png" -> ".png";
            case "application/pdf" -> ".pdf";
            default -> "";
        };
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

    public record PresignBody(
            String objectKey,
            String contentType,
            Long ttlSeconds,
            Map<String, String> metadata
    ) {}

    public record CompleteUploadBody(@NotBlank String objectKey) {}
}
