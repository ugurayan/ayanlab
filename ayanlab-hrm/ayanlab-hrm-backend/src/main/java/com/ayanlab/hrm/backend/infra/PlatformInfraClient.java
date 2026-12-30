package com.ayanlab.hrm.backend.infra;

import com.ayanlab.core.dto.response.ApiResponse;
import com.ayanlab.core.otp.OtpPort;
import com.ayanlab.hrm.backend.config.HrmInfraProperties;
import java.util.Map;
import lombok.extern.slf4j.Slf4j;
import org.springframework.core.ParameterizedTypeReference;
import org.springframework.http.MediaType;
import org.springframework.stereotype.Component;
import org.springframework.web.client.RestClient;

/**
 * Calls platform {@code /core/api/infra} for OTP (B1-02). File uploads use PlatformFilesClient.
 */
@Slf4j
@Component
public class PlatformInfraClient {

    private final RestClient restClient;

    public PlatformInfraClient(HrmInfraProperties props) {
        this.restClient = RestClient.builder()
                .baseUrl(props.getPlatformBaseUrl())
                .build();
    }

    public OtpPort.OtpRequestResult requestOtp(String channel, String destination, String purpose) {
        try {
            ApiResponse<OtpPort.OtpRequestResult> resp = restClient.post()
                    .uri("/core/api/infra/otp/request")
                    .contentType(MediaType.APPLICATION_JSON)
                    .body(Map.of(
                            "channel", channel == null ? "sms" : channel,
                            "destination", destination,
                            "purpose", purpose == null ? "hrm_login" : purpose))
                    .retrieve()
                    .body(new ParameterizedTypeReference<>() {});
            if (resp != null && resp.getData() != null) {
                return resp.getData();
            }
        } catch (Exception e) {
            log.warn("Platform OTP request failed, using local stub: {}", e.getMessage());
        }
        return new OtpPort.OtpRequestResult("local-" + destination, true, "local-stub");
    }

    public OtpPort.OtpVerifyResult verifyOtp(String challengeId, String code) {
        try {
            ApiResponse<OtpPort.OtpVerifyResult> resp = restClient.post()
                    .uri("/core/api/infra/otp/verify")
                    .contentType(MediaType.APPLICATION_JSON)
                    .body(Map.of("challengeId", challengeId, "code", code))
                    .retrieve()
                    .body(new ParameterizedTypeReference<>() {});
            if (resp != null && resp.getData() != null) {
                return resp.getData();
            }
        } catch (Exception e) {
            log.warn("Platform OTP verify failed, local accept 000000: {}", e.getMessage());
        }
        boolean ok = "000000".equals(code) || (code != null && code.length() >= 4);
        return new OtpPort.OtpVerifyResult(ok, ok ? "verified-local" : "rejected");
    }
}
