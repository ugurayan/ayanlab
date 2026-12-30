package com.ayanlab.hrm.backend.infra;

import com.ayanlab.core.constant.ApiClientHeaders;
import com.ayanlab.core.dto.ClientHeadersPayload;
import com.ayanlab.core.dto.response.ApiResponse;
import com.ayanlab.hrm.backend.config.HrmInfraProperties;
import com.fasterxml.jackson.databind.JsonNode;
import com.fasterxml.jackson.databind.ObjectMapper;
import java.nio.charset.StandardCharsets;
import java.time.Instant;
import java.util.Map;
import java.util.UUID;
import lombok.extern.slf4j.Slf4j;
import org.springframework.core.ParameterizedTypeReference;
import org.springframework.http.HttpStatusCode;
import org.springframework.http.MediaType;
import org.springframework.stereotype.Component;
import org.springframework.util.StringUtils;
import org.springframework.web.client.RestClient;

/**
 * Calls the platform file API (/core/api/files) for direct uploads: presign, then complete after the bytes are
 * in the bucket. The caller's headers are forwarded, so the platform knows the app and the user.
 *
 * Errors are raised as PlatformApiException; there is no local fallback, so a failed upload never looks successful.
 */
@Slf4j
@Component
public class PlatformFilesClient {

    private final RestClient restClient;
    private final ObjectMapper objectMapper;

    public PlatformFilesClient(HrmInfraProperties props, ObjectMapper objectMapper) {
        this.restClient = RestClient.builder()
                .baseUrl(props.getPlatformBaseUrl())
                .build();
        this.objectMapper = objectMapper;
    }

    public PresignResult presign(PresignRequest body, ClientHeadersPayload headers) {
        return call("/core/api/files/presign", body, headers, new ParameterizedTypeReference<>() {});
    }

    public FileView complete(UUID fileId, ClientHeadersPayload headers) {
        return call("/core/api/files/" + fileId + "/complete", null, headers, new ParameterizedTypeReference<>() {});
    }

    private <T> T call(
            String path,
            Object body,
            ClientHeadersPayload headers,
            ParameterizedTypeReference<ApiResponse<T>> type) {
        ApiResponse<T> resp = restClient.post()
                .uri(path)
                .contentType(MediaType.APPLICATION_JSON)
                .headers(h -> applyHeaders(h, headers))
                .body(body == null ? Map.of() : body)
                .retrieve()
                .onStatus(HttpStatusCode::isError, (req, res) -> {
                    throw toException(res.getStatusCode(), res.getBody().readAllBytes(), path);
                })
                .body(type);
        if (resp == null || !resp.isSuccess() || resp.getData() == null) {
            throw new IllegalStateException(resp != null && resp.getMessage() != null
                    ? resp.getMessage()
                    : "Platform call failed: " + path);
        }
        return resp.getData();
    }

    private PlatformApiException toException(HttpStatusCode status, byte[] raw, String path) {
        String message = "Platform call failed: " + path + " (" + status.value() + ")";
        if (raw != null && raw.length > 0) {
            try {
                JsonNode node = objectMapper.readTree(new String(raw, StandardCharsets.UTF_8));
                if (node.hasNonNull("message") && StringUtils.hasText(node.get("message").asText())) {
                    message = node.get("message").asText();
                }
            } catch (Exception e) {
                log.debug("Platform error body was not JSON for {}", path);
            }
        }
        return new PlatformApiException(status, message, null);
    }

    private void applyHeaders(org.springframework.http.HttpHeaders httpHeaders, ClientHeadersPayload headers) {
        if (headers == null) {
            return;
        }
        if (StringUtils.hasText(headers.correlationId())) {
            httpHeaders.set(ApiClientHeaders.CORRELATION_ID, headers.correlationId());
        }
        if (StringUtils.hasText(headers.appId())) {
            httpHeaders.set(ApiClientHeaders.APP_ID, headers.appId());
        }
        if (StringUtils.hasText(headers.clientType())) {
            httpHeaders.set(ApiClientHeaders.CLIENT_TYPE, headers.clientType());
        }
        if (StringUtils.hasText(headers.language())) {
            httpHeaders.set(ApiClientHeaders.CLIENT_LANGUAGE, headers.language());
        }
        if (StringUtils.hasText(headers.token())) {
            httpHeaders.setBearerAuth(headers.token());
            httpHeaders.set(ApiClientHeaders.CLIENT_TOKEN, headers.token());
        }
        if (StringUtils.hasText(headers.refreshToken())) {
            httpHeaders.set(ApiClientHeaders.CLIENT_REFRESH_TOKEN, headers.refreshToken());
        }
        if (StringUtils.hasText(headers.profileId())) {
            httpHeaders.set(ApiClientHeaders.PROFILE_ID, headers.profileId());
        }
        if (StringUtils.hasText(headers.orgId())) {
            httpHeaders.set(ApiClientHeaders.ORG_ID, headers.orgId());
        }
    }

    /** Body of the presign call. Only originalFileName, contentType, entityType and entityId are required. */
    public record PresignRequest(
            String originalFileName,
            String contentType,
            Long sizeBytes,
            String entityType,
            UUID entityId,
            String documentType,
            Boolean downloadable,
            Boolean approvalNeeded) {}

    /** Result of presign: PUT the bytes to uploadUrl with the given headers, then call complete. */
    public record PresignResult(
            UUID fileId,
            String uploadUrl,
            String method,
            Map<String, String> headers,
            String cloudFilePath,
            Instant expiresAt) {}

    /** The part of the platform file view that HRM needs. */
    public record FileView(UUID id, UUID entityId, String status, String entityType, Boolean downloadable) {}
}
