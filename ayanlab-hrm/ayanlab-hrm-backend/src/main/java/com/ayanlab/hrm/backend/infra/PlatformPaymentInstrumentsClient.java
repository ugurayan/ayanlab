package com.ayanlab.hrm.backend.infra;

import com.ayanlab.core.constant.ApiClientHeaders;
import com.ayanlab.core.dto.ClientHeadersPayload;
import com.ayanlab.core.dto.request.BankAccountCreateRequest;
import com.ayanlab.core.dto.request.BankAccountUpdateRequest;
import com.ayanlab.core.dto.request.BankCardCreateRequest;
import com.ayanlab.core.dto.request.BankCardUpdateRequest;
import com.ayanlab.core.dto.response.ApiResponse;
import com.ayanlab.hrm.backend.config.HrmInfraProperties;
import com.fasterxml.jackson.databind.ObjectMapper;
import java.nio.charset.StandardCharsets;
import java.util.List;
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
 * Service-to-service calls from HRM → platform Core payment instrument APIs.
 */
@Slf4j
@Component
public class PlatformPaymentInstrumentsClient {

    private final RestClient restClient;
    private final ObjectMapper objectMapper;

    public PlatformPaymentInstrumentsClient(HrmInfraProperties props, ObjectMapper objectMapper) {
        this.objectMapper = objectMapper;
        this.restClient = RestClient.builder()
                .baseUrl(props.getPlatformBaseUrl())
                .build();
    }

    public Map<String, Object> createBankAccount(BankAccountCreateRequest body, ClientHeadersPayload headers) {
        return post("/core/api/bank-accounts", body, headers, new ParameterizedTypeReference<>() {});
    }

    public Map<String, Object> updateBankAccount(UUID id, BankAccountUpdateRequest body, ClientHeadersPayload headers) {
        return put("/core/api/bank-accounts/" + id, body, headers, new ParameterizedTypeReference<>() {});
    }

    public Map<String, Object> getBankAccount(UUID id, ClientHeadersPayload headers) {
        return get("/core/api/bank-accounts/" + id, headers, new ParameterizedTypeReference<>() {});
    }

    public List<Map<String, Object>> listBankAccounts(UUID profileId, UUID appId, ClientHeadersPayload headers) {
        StringBuilder uri = new StringBuilder("/core/api/bank-accounts?");
        if (profileId != null) {
            uri.append("profileId=").append(profileId).append('&');
        }
        if (appId != null) {
            uri.append("appId=").append(appId).append('&');
        }
        return getList(uri.toString(), headers, new ParameterizedTypeReference<>() {});
    }

    public void deleteBankAccount(UUID id, boolean hard, ClientHeadersPayload headers) {
        delete("/core/api/bank-accounts/" + id + "?hard=" + hard, headers);
    }

    public Map<String, Object> createBankCard(BankCardCreateRequest body, ClientHeadersPayload headers) {
        return post("/core/api/bank-cards", body, headers, new ParameterizedTypeReference<>() {});
    }

    public Map<String, Object> updateBankCard(UUID id, BankCardUpdateRequest body, ClientHeadersPayload headers) {
        return put("/core/api/bank-cards/" + id, body, headers, new ParameterizedTypeReference<>() {});
    }

    public Map<String, Object> getBankCard(UUID id, ClientHeadersPayload headers) {
        return get("/core/api/bank-cards/" + id, headers, new ParameterizedTypeReference<>() {});
    }

    public List<Map<String, Object>> listBankCards(UUID profileId, UUID appId, ClientHeadersPayload headers) {
        StringBuilder uri = new StringBuilder("/core/api/bank-cards?");
        if (profileId != null) {
            uri.append("profileId=").append(profileId).append('&');
        }
        if (appId != null) {
            uri.append("appId=").append(appId).append('&');
        }
        return getList(uri.toString(), headers, new ParameterizedTypeReference<>() {});
    }

    public void deleteBankCard(UUID id, boolean hard, ClientHeadersPayload headers) {
        delete("/core/api/bank-cards/" + id + "?hard=" + hard, headers);
    }

    public Map<String, Object> lookupRouting(String routing, ClientHeadersPayload headers) {
        String uri = "/core/api/bank-routing-institutions/lookup?routing="
                + java.net.URLEncoder.encode(routing == null ? "" : routing, StandardCharsets.UTF_8);
        ApiResponse<Map<String, Object>> resp = restClient.get()
                .uri(uri)
                .headers(h -> applyHeaders(h, headers))
                .retrieve()
                .onStatus(HttpStatusCode::isError, (req, res) -> {
                    throw toPlatformException(res.getStatusCode(), res.getBody().readAllBytes(), uri);
                })
                .body(new ParameterizedTypeReference<>() {});
        if (resp == null || !resp.isSuccess()) {
            String msg = resp != null && resp.getMessage() != null ? resp.getMessage() : "Platform call failed: " + uri;
            throw new IllegalStateException(msg);
        }
        return resp.getData();
    }

    public List<Map<String, Object>> searchRouting(String query, ClientHeadersPayload headers) {
        String uri = "/core/api/bank-routing-institutions?q="
                + java.net.URLEncoder.encode(query == null ? "" : query, StandardCharsets.UTF_8);
        return getList(uri, headers, new ParameterizedTypeReference<>() {});
    }

    private <T> T post(
            String path,
            Object body,
            ClientHeadersPayload headers,
            ParameterizedTypeReference<ApiResponse<T>> type) {
        ApiResponse<T> resp = restClient.post()
                .uri(path)
                .contentType(MediaType.APPLICATION_JSON)
                .headers(h -> applyHeaders(h, headers))
                .body(body)
                .retrieve()
                .onStatus(HttpStatusCode::isError, (req, res) -> {
                    throw toPlatformException(res.getStatusCode(), res.getBody().readAllBytes(), path);
                })
                .body(type);
        return unwrap(resp, path);
    }

    private <T> T put(
            String path,
            Object body,
            ClientHeadersPayload headers,
            ParameterizedTypeReference<ApiResponse<T>> type) {
        ApiResponse<T> resp = restClient.put()
                .uri(path)
                .contentType(MediaType.APPLICATION_JSON)
                .headers(h -> applyHeaders(h, headers))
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
                .headers(h -> applyHeaders(h, headers))
                .retrieve()
                .onStatus(HttpStatusCode::isError, (req, res) -> {
                    throw toPlatformException(res.getStatusCode(), res.getBody().readAllBytes(), path);
                })
                .body(type);
        return unwrap(resp, path);
    }

    private <T> List<T> getList(
            String path,
            ClientHeadersPayload headers,
            ParameterizedTypeReference<ApiResponse<List<T>>> type) {
        ApiResponse<List<T>> resp = restClient.get()
                .uri(path)
                .headers(h -> applyHeaders(h, headers))
                .retrieve()
                .onStatus(HttpStatusCode::isError, (req, res) -> {
                    throw toPlatformException(res.getStatusCode(), res.getBody().readAllBytes(), path);
                })
                .body(type);
        return unwrapList(resp, path);
    }

    private void delete(String path, ClientHeadersPayload headers) {
        ApiResponse<Object> resp = restClient.delete()
                .uri(path)
                .headers(h -> applyHeaders(h, headers))
                .retrieve()
                .onStatus(HttpStatusCode::isError, (req, res) -> {
                    throw toPlatformException(res.getStatusCode(), res.getBody().readAllBytes(), path);
                })
                .body(new ParameterizedTypeReference<>() {});
        if (resp == null || !resp.isSuccess()) {
            String msg = resp != null && resp.getMessage() != null ? resp.getMessage() : "Platform call failed: " + path;
            throw new IllegalStateException(msg);
        }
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
        log.warn("[platform-payments] {} → {} : {}", path, status.value(), message);
        return new PlatformApiException(status, message, errors);
    }

    private static <T> T unwrap(ApiResponse<T> resp, String path) {
        if (resp == null || !resp.isSuccess() || resp.getData() == null) {
            String msg = resp != null && resp.getMessage() != null ? resp.getMessage() : "Platform call failed: " + path;
            throw new IllegalStateException(msg);
        }
        return resp.getData();
    }

    private static <T> List<T> unwrapList(ApiResponse<List<T>> resp, String path) {
        if (resp == null || !resp.isSuccess()) {
            String msg = resp != null && resp.getMessage() != null ? resp.getMessage() : "Platform call failed: " + path;
            throw new IllegalStateException(msg);
        }
        return resp.getData() == null ? List.of() : resp.getData();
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
}
