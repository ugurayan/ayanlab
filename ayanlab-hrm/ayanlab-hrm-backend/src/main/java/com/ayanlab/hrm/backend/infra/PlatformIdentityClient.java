package com.ayanlab.hrm.backend.infra;

import com.ayanlab.core.constant.ApiClientHeaders;
import com.ayanlab.core.dto.ClientHeadersPayload;
import com.ayanlab.core.dto.EffectiveAuthorization;
import com.ayanlab.core.dto.request.ChangePasswordRequest;
import com.ayanlab.core.dto.request.LoginRequest;
import com.ayanlab.core.dto.request.RegisterRequest;
import com.ayanlab.core.dto.response.ApiResponse;
import com.ayanlab.core.dto.response.CurrentSessionResponse;
import com.ayanlab.core.dto.response.TokenResponse;
import com.ayanlab.hrm.backend.config.HrmInfraProperties;
import com.fasterxml.jackson.databind.ObjectMapper;
import java.nio.charset.StandardCharsets;
import java.util.List;
import java.util.Map;
import lombok.extern.slf4j.Slf4j;
import org.springframework.core.ParameterizedTypeReference;
import org.springframework.http.HttpStatusCode;
import org.springframework.http.MediaType;
import org.springframework.stereotype.Component;
import org.springframework.util.StringUtils;
import org.springframework.web.client.RestClient;

/**
 * Service-to-service calls from HRM → platform Core identity APIs.
 */
@Slf4j
@Component
public class PlatformIdentityClient {

    private final RestClient restClient;
    private final ObjectMapper objectMapper;

    public PlatformIdentityClient(HrmInfraProperties props, ObjectMapper objectMapper) {
        this.objectMapper = objectMapper;
        this.restClient = RestClient.builder()
                .baseUrl(props.getPlatformBaseUrl())
                .build();
    }

    public TokenResponse register(RegisterRequest body, ClientHeadersPayload headers) {
        return post("/core/api/user/register", body, headers, false, new ParameterizedTypeReference<>() {});
    }

    public Boolean completeVerification(String channel, ClientHeadersPayload headers) {
        return post(
                "/core/api/me/verification/complete",
                Map.of("channel", channel == null ? "" : channel),
                headers,
                true,
                new ParameterizedTypeReference<>() {});
    }

    public TokenResponse login(LoginRequest body, ClientHeadersPayload headers) {
        return post("/core/api/login", body, headers, false, new ParameterizedTypeReference<>() {});
    }

    public TokenResponse refresh(Map<String, String> body, ClientHeadersPayload headers) {
        return post("/core/api/refresh", body, headers, false, new ParameterizedTypeReference<>() {});
    }

    public Boolean changePassword(ChangePasswordRequest body, ClientHeadersPayload headers) {
        return post("/core/api/change-password", body, headers, true, new ParameterizedTypeReference<>() {});
    }

    public CurrentSessionResponse me(ClientHeadersPayload headers) {
        return get("/core/api/me", headers, new ParameterizedTypeReference<>() {});
    }

    public EffectiveAuthorization effectiveAuthorization(ClientHeadersPayload headers) {
        return get("/core/api/authorization/effective", headers, new ParameterizedTypeReference<>() {});
    }

    public List<Map<String, String>> placesAutocomplete(String input, String language, ClientHeadersPayload headers) {
        String uri = "/core/api/places/autocomplete?input=" + java.net.URLEncoder.encode(
                input == null ? "" : input, java.nio.charset.StandardCharsets.UTF_8);
        if (StringUtils.hasText(language)) {
            uri += "&lang=" + java.net.URLEncoder.encode(language, java.nio.charset.StandardCharsets.UTF_8);
        }
        return get(uri, headers, new ParameterizedTypeReference<>() {});
    }

    private <T> T post(
            String path,
            Object body,
            ClientHeadersPayload headers,
            boolean requireTokens,
            ParameterizedTypeReference<ApiResponse<T>> type) {
        ApiResponse<T> resp = restClient.post()
                .uri(path)
                .contentType(MediaType.APPLICATION_JSON)
                .headers(h -> applyHeaders(h, headers, requireTokens))
                .body(body)
                .retrieve()
                .onStatus(HttpStatusCode::isError, (req, res) -> {
                    throw toPlatformException(res.getStatusCode(), res.getBody().readAllBytes(), path);
                })
                .body(type);
        return unwrap(resp, path);
    }

    private <T> T get(
            String path,
            ClientHeadersPayload headers,
            ParameterizedTypeReference<ApiResponse<T>> type) {
        ApiResponse<T> resp = restClient.get()
                .uri(path)
                .headers(h -> applyHeaders(h, headers, true))
                .retrieve()
                .onStatus(HttpStatusCode::isError, (req, res) -> {
                    throw toPlatformException(res.getStatusCode(), res.getBody().readAllBytes(), path);
                })
                .body(type);
        return unwrap(resp, path);
    }

    private PlatformApiException toPlatformException(HttpStatusCode status, byte[] raw, String path) {
        String text = raw == null ? "" : new String(raw, StandardCharsets.UTF_8);
        String message = "Platform call failed: " + path + " (" + status.value() + ")";
        Object errors = null;
        if (StringUtils.hasText(text)) {
            try {
                @SuppressWarnings("rawtypes")
                ApiResponse parsed = objectMapper.readValue(text, ApiResponse.class);
                if (parsed != null && StringUtils.hasText(parsed.getMessage())) {
                    message = parsed.getMessage();
                }
                if (parsed != null) {
                    errors = parsed.getErrors();
                }
            } catch (Exception parseEx) {
                message = text.length() > 400 ? text.substring(0, 400) : text;
            }
        }
        log.warn("[platform] {} → {} : {}", path, status.value(), message);
        return new PlatformApiException(status, message, errors);
    }

    private static <T> T unwrap(ApiResponse<T> resp, String path) {
        if (resp == null || !resp.isSuccess() || resp.getData() == null) {
            String msg = resp != null && resp.getMessage() != null ? resp.getMessage() : "Platform call failed: " + path;
            throw new IllegalStateException(msg);
        }
        return resp.getData();
    }

    private void applyHeaders(
            org.springframework.http.HttpHeaders httpHeaders,
            ClientHeadersPayload headers,
            boolean requireTokens) {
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
        } else if (requireTokens) {
            log.debug("Platform call without token path-headers incomplete");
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
}
