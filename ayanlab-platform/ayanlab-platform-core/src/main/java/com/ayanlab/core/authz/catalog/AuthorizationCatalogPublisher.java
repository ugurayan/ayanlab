package com.ayanlab.core.authz.catalog;

import com.ayanlab.core.constant.ApiClientHeaders;
import com.fasterxml.jackson.databind.ObjectMapper;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.boot.autoconfigure.condition.ConditionalOnProperty;
import org.springframework.boot.ApplicationArguments;
import org.springframework.boot.ApplicationRunner;
import org.springframework.stereotype.Component;

import java.io.IOException;
import java.net.URI;
import java.net.http.HttpClient;
import java.net.http.HttpRequest;
import java.net.http.HttpResponse;
import java.time.Duration;
import java.util.List;
import java.util.UUID;

import com.ayanlab.core.constant.InternalApiHeaders;
/**
 * Publishes this app's authorization catalog to the platform on startup.
 *
 * What: loads the catalog files (classpath authz/*.json by default), validates them, and POSTs
 * the merged catalog to the platform's internal catalog endpoint.
 * Why: products should not need manual steps to register their roles and permissions.
 * How: enabled only with platform.authz.catalog.publish.enabled=true. Runs once the context is
 * ready and does the work on a virtual thread, so startup is not blocked. Retries with
 * exponential backoff (2 s, doubling, capped at 60 s, up to max-attempts). 400/401/403 are not
 * retried, because the platform rejected the content or the token. The import is idempotent,
 * so re-publishing on every start is safe.
 *
 * @createdDate 2026-11-18
 * @updateDate 2026-12-12
 */
@Slf4j
@Component
@ConditionalOnProperty(prefix = "platform.authz.catalog.publish", name = "enabled", havingValue = "true")
public class AuthorizationCatalogPublisher implements ApplicationRunner {

    private final ObjectMapper objectMapper;
    private final HttpClient httpClient = HttpClient.newBuilder().connectTimeout(Duration.ofSeconds(5)).build();

    @Value("${platform.authz.catalog.publish.locations:" + AuthorizationCatalogs.DEFAULT_LOCATION + "}")
    private String locations;

    @Value("${platform.authz.catalog.publish.max-attempts:20}")
    private int maxAttempts;

    @Value("${platform.authz.catalog.publish.initial-backoff-ms:2000}")
    private long initialBackoffMs;

    @Value("${platform.api-url:http://localhost:8102}")
    private String platformApiUrl;

    @Value("${platform.internal-token:}")
    private String internalToken;

    @Value("${platform.app-id:}")
    private String appId;

    public AuthorizationCatalogPublisher(ObjectMapper objectMapper) {
        this.objectMapper = objectMapper;
    }

    /**
     * Entry point called by Spring after startup. Logs the target and starts the publish thread.
     *
     * @createdDate 2026-11-18
     * @updateDate 2026-12-12
     */
    @Override
    public void run(ApplicationArguments args) {
        log.info("[AuthorizationCatalogPublisher] Application ready; publishing catalog to {} (app-id={}, locations={})",
                platformApiUrl, appId, locations);
        Thread.ofVirtual().name("authz-catalog-publisher").start(this::publishWithRetry);
    }

    /**
     * Loads and validates the catalog, then posts it with retries. Stops early when the internal
     * token is missing, the catalog is invalid, the platform rejects it, or the thread is interrupted.
     *
     * @createdDate 2026-11-18
     * @updateDate 2026-12-12
     */
    void publishWithRetry() {
        if (internalToken == null || internalToken.isBlank()) {
            log.warn("[AuthorizationCatalogPublisher] platform.internal-token is empty; catalog not published");
            return;
        }
        AppAuthorizationCatalog catalog;
        try {
            catalog = loadCatalog();
        } catch (Exception e) {
            log.error("[AuthorizationCatalogPublisher] Could not load catalog from {}", locations, e);
            return;
        }
        List<String> errors = catalog.validate();
        if (!errors.isEmpty()) {
            log.error("[AuthorizationCatalogPublisher] Catalog for '{}' is invalid, not publishing: {}", catalog.appCode(), errors);
            return;
        }
        long backoff = initialBackoffMs;
        for (int attempt = 1; attempt <= maxAttempts; attempt++) {
            try {
                HttpResponse<String> response = post(catalog);
                int status = response.statusCode();
                if (status / 100 == 2) {
                    log.info("[AuthorizationCatalogPublisher] Published catalog '{}': {}", catalog.appCode(), response.body());
                    return;
                }
                if (status == 400 || status == 401 || status == 403) {
                    log.error("[AuthorizationCatalogPublisher] Platform rejected catalog '{}' (HTTP {}): {}", catalog.appCode(), status, response.body());
                    return;
                }
                log.warn("[AuthorizationCatalogPublisher] Attempt {}/{} failed (HTTP {}), retrying in {} ms", attempt, maxAttempts, status, backoff);
            } catch (IOException e) {
                log.warn("[AuthorizationCatalogPublisher] Attempt {}/{} failed ({}), retrying in {} ms", attempt, maxAttempts, e.getMessage(), backoff);
            } catch (InterruptedException e) {
                Thread.currentThread().interrupt();
                return;
            }
            try {
                Thread.sleep(backoff);
            } catch (InterruptedException e) {
                Thread.currentThread().interrupt();
                return;
            }
            backoff = Math.min(backoff * 2, 60_000);
        }
        log.error("[AuthorizationCatalogPublisher] Giving up publishing catalog '{}' after {} attempts", catalog.appCode(), maxAttempts);
    }

    AppAuthorizationCatalog loadCatalog() throws IOException {
        return AuthorizationCatalogs.load(locations, objectMapper);
    }

    /**
     * Builds the internal POST request (internal token, correlation id, app id) and sends the catalog as JSON.
     *
     * @createdDate 2026-11-18
     * @updateDate 2026-12-12
     */
    private HttpResponse<String> post(AppAuthorizationCatalog catalog) throws IOException, InterruptedException {
        HttpRequest.Builder request = HttpRequest.newBuilder()
            .uri(URI.create(platformApiUrl.replaceAll("/+$", "") + InternalApiHeaders.CATALOG_PATH))
            .timeout(Duration.ofSeconds(60))
            .header("Content-Type", "application/json")
            .header(InternalApiHeaders.INTERNAL_TOKEN, internalToken)
            .header(ApiClientHeaders.CORRELATION_ID, UUID.randomUUID().toString())
            .header(ApiClientHeaders.CLIENT_TYPE, "API")
            .POST(HttpRequest.BodyPublishers.ofString(objectMapper.writeValueAsString(catalog)));
        if (appId != null && !appId.isBlank()) {
            request.header(ApiClientHeaders.APP_ID, appId);
        }
        return httpClient.send(request.build(), HttpResponse.BodyHandlers.ofString());
    }
}
