package com.ayanlab.core.config;

import tools.jackson.core.JacksonException;
import com.ayanlab.core.constant.ApiClientHeaders;
import com.ayanlab.core.dto.ClientHeadersPayload;
import com.ayanlab.core.dto.response.ApiResponse;
import java.io.IOException;
import java.net.URI;
import java.net.http.HttpClient;
import java.net.http.HttpRequest;
import java.net.http.HttpResponse;
import java.time.Duration;
import tools.jackson.databind.JsonNode;
import tools.jackson.databind.ObjectMapper;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.http.HttpHeaders;
import org.springframework.http.HttpMethod;
import org.springframework.http.HttpStatus;
import org.springframework.http.MediaType;
import org.springframework.http.ResponseEntity;
import org.springframework.stereotype.Component;
import org.springframework.util.StringUtils;
import org.springframework.web.client.RestClient;

/**
 * Server-to-server bridge from a product backend (CRM, PMS, HRM, ...) to the platform Core API.
 *
 * Why: browsers and mobile apps must never call the platform directly. They call their own
 * backend, which uses this proxy, so the product stays the single entry point and can add its
 * own checks.
 * How: forward() repeats the request to the platform with the caller's headers and body and returns
 * the platform's status and envelope unchanged. redirect() handles endpoints that answer with a
 * browser redirect (for example OAuth start) and passes the Location header through.
 *
 * @createdDate 2026-12-15
 * @updateDate 2026-12-15
 */
@Slf4j
@Component
public class CorePlatformProxy {

    private final RestClient restClient;
    private final ObjectMapper objectMapper;
    private final String baseUrl;
    /** Does not follow redirects, so the Location of a redirect (e.g. an OAuth start) can be read. */
    private final HttpClient noRedirectClient = HttpClient.newBuilder()
            .followRedirects(HttpClient.Redirect.NEVER)
            .connectTimeout(Duration.ofSeconds(5))
            .build();

    public CorePlatformProxy(
            @Value("${platform.api-url:http://localhost:8102}") String platformApiUrl,
            ObjectMapper objectMapper) {
        this.objectMapper = objectMapper;
        this.baseUrl = platformApiUrl.replaceAll("/+$", "");
        this.restClient = RestClient.builder()
                .baseUrl(this.baseUrl)
                .build();
    }

    /**
     * Calls a platform endpoint such as /core/api/login and returns the platform's status with its
     * envelope. Headers are copied through (bearer token, correlation id, app, client, profile, org).
     * body may be null for GET requests.
     *
     * @createdDate 2026-12-15
     * @updateDate 2026-12-15
     */
    public ResponseEntity<ApiResponse<JsonNode>> forward(
            HttpMethod method, String corePath, ClientHeadersPayload headers, Object body) {
        RestClient.RequestBodySpec spec = restClient.method(method).uri(corePath);
        spec.headers(h -> applyHeaders(h, headers));
        if (body != null) {
            spec.contentType(MediaType.APPLICATION_JSON).body(body);
        }
        CoreReply reply = spec.exchange((request, response) ->
                new CoreReply(response.getStatusCode().value(), response.getBody().readAllBytes()));
        return toResponse(reply, corePath, headers);
    }

    /**
     * Calls a platform endpoint that answers with a redirect. The HTTP client does not follow
     * redirects, so the Location can be returned to the browser. Non-redirect answers are returned
     * as normal envelopes.
     *
     * @createdDate 2026-12-15
     * @updateDate 2026-12-15
     */
    public ResponseEntity<ApiResponse<JsonNode>> redirect(String corePath) {
        try {
            HttpRequest request = HttpRequest.newBuilder(URI.create(baseUrl + corePath))
                    .timeout(Duration.ofSeconds(10))
                    .GET()
                    .build();
            HttpResponse<byte[]> reply = noRedirectClient.send(request, HttpResponse.BodyHandlers.ofByteArray());
            int status = reply.statusCode();
            String location = reply.headers().firstValue("Location").orElse(null);
            if (status >= 300 && status < 400 && location != null) {
                return ResponseEntity.status(HttpStatus.FOUND).location(URI.create(location)).build();
            }
            return toResponse(new CoreReply(status, reply.body()), corePath, null);
        } catch (InterruptedException e) {
            Thread.currentThread().interrupt();
            throw new IllegalStateException("Interrupted while calling platform: " + corePath, e);
        } catch (IOException | IllegalArgumentException e) {
            throw new IllegalStateException("Platform unavailable: " + corePath, e);
        }
    }

    private record CoreReply(int status, byte[] raw) {}

    private ResponseEntity<ApiResponse<JsonNode>> toResponse(CoreReply reply, String corePath, ClientHeadersPayload headers) {
        JsonNode tree = parse(reply.raw());
        String fallbackCorrelationId = headers != null ? headers.correlationId() : null;
        boolean isError = reply.status() >= 400;
        if (isError) {
            log.warn("[core-proxy] {} -> {}", corePath, reply.status());
        }

        ApiResponse<JsonNode> envelope;
        if (tree == null) {
            // Core returned a non-JSON body (e.g. a gateway error page).
            envelope = ApiResponse.<JsonNode>builder()
                    .success(!isError)
                    .message(isError ? "Platform call failed: " + corePath + " (" + reply.status() + ")" : null)
                    .correlationId(fallbackCorrelationId)
                    .build();
        } else {
            envelope = ApiResponse.<JsonNode>builder()
                    .success(tree.path("success").asBoolean(!isError))
                    .message(text(tree, "message"))
                    .data(tree.get("data"))
                    .errors(tree.hasNonNull("errors") ? tree.get("errors") : null)
                    .correlationId(StringUtils.hasText(text(tree, "correlationId"))
                            ? text(tree, "correlationId") : fallbackCorrelationId)
                    .build();
        }
        return ResponseEntity.status(reply.status())
                .contentType(MediaType.APPLICATION_JSON)
                .body(envelope);
    }

    private JsonNode parse(byte[] raw) {
        if (raw == null || raw.length == 0) {
            return null;
        }
        try {
            JsonNode tree = objectMapper.readTree(raw);
            return tree != null && tree.isObject() ? tree : null;
        } catch (JacksonException | IllegalArgumentException e) {
            return null;
        }
    }

    private static String text(JsonNode tree, String field) {
        return tree.hasNonNull(field) ? tree.get(field).asText() : null;
    }

    private static void applyHeaders(HttpHeaders httpHeaders, ClientHeadersPayload headers) {
        if (headers == null) {
            return;
        }
        setIfPresent(httpHeaders, ApiClientHeaders.CORRELATION_ID, headers.correlationId());
        setIfPresent(httpHeaders, ApiClientHeaders.APP_ID, headers.appId());
        setIfPresent(httpHeaders, ApiClientHeaders.CLIENT_TYPE, headers.clientType());
        setIfPresent(httpHeaders, ApiClientHeaders.CLIENT_LANGUAGE, headers.language());
        if (StringUtils.hasText(headers.token())) {
            httpHeaders.setBearerAuth(headers.token());
            httpHeaders.set(ApiClientHeaders.CLIENT_TOKEN, headers.token());
        }
        setIfPresent(httpHeaders, ApiClientHeaders.CLIENT_REFRESH_TOKEN, headers.refreshToken());
        setIfPresent(httpHeaders, ApiClientHeaders.PROFILE_ID, headers.profileId());
        setIfPresent(httpHeaders, ApiClientHeaders.ORG_ID, headers.orgId());
    }

    private static void setIfPresent(HttpHeaders httpHeaders, String name, String value) {
        if (StringUtils.hasText(value)) {
            httpHeaders.set(name, value);
        }
    }
}
