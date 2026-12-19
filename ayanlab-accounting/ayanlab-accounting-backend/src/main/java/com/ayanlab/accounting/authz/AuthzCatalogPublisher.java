package com.ayanlab.accounting.authz;

import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.boot.ApplicationArguments;
import org.springframework.boot.ApplicationRunner;
import org.springframework.stereotype.Component;

import java.net.URI;
import java.net.http.HttpClient;
import java.net.http.HttpRequest;
import java.net.http.HttpResponse;
import java.nio.charset.StandardCharsets;
import java.time.Duration;
import java.util.UUID;

/**
 * Publishes {@code authz/accounting.json} (organization, permissions, roles, demo users) to the platform on every
 * startup, the same way the CRM and HRM backends do. The platform import is idempotent.
 *
 * <p>Uses the platform internal endpoint {@code POST /core/api/internal/authorization-catalogs} with
 * {@code X-Internal-Token}. Without a token (local runs) publishing is skipped with a warning.
 */
@Slf4j
@Component
public class AuthzCatalogPublisher implements ApplicationRunner {

    /** Accounting app id in the platform apps catalog ({@code ayanlab-platform-backend/.../db/apps-catalog.json}). */
    static final String APP_ID = "b7d2c9a4-3e1f-4f6b-9a8e-2c5d7f10a6e3";
    static final String CATALOG_PATH = "/core/api/internal/authorization-catalogs";
    static final String CATALOG_RESOURCE = "classpath:authz/accounting.json";

    @Value("${accounting.authz.publish.enabled:true}")
    private boolean enabled;

    @Value("${platform.api-url:http://localhost:8102}")
    private String platformApiUrl;

    @Value("${platform.internal-token:}")
    private String internalToken;

    @Value("${accounting.authz.publish.max-attempts:20}")
    private int maxAttempts;

    private final HttpClient http = HttpClient.newBuilder().connectTimeout(Duration.ofSeconds(5)).build();

    @Override
    public void run(ApplicationArguments args) {
        if (!enabled) {
            log.info("[AuthzCatalogPublisher] disabled by accounting.authz.publish.enabled=false");
            return;
        }
        if (internalToken == null || internalToken.isBlank()) {
            log.warn("[AuthzCatalogPublisher] PLATFORM_INTERNAL_TOKEN boş; accounting catalog yayınlanmadı");
            return;
        }
        // Background thread: a platform that is still starting must not block accounting startup.
        Thread.ofVirtual().name("accounting-authz-publisher").start(this::publishWithRetry);
    }

    private void publishWithRetry() {
        String body;
        try {
            body = new String(getClass().getResourceAsStream("/authz/accounting.json").readAllBytes(),
                    StandardCharsets.UTF_8);
        } catch (Exception e) {
            log.error("[AuthzCatalogPublisher] {} okunamadı", CATALOG_RESOURCE, e);
            return;
        }
        long backoffMs = 2000;
        for (int attempt = 1; attempt <= maxAttempts; attempt++) {
            try {
                HttpRequest request = HttpRequest.newBuilder()
                        .uri(URI.create(platformApiUrl.replaceAll("/+$", "") + CATALOG_PATH))
                        .timeout(Duration.ofSeconds(60))
                        .header("Content-Type", "application/json")
                        .header("X-Internal-Token", internalToken)
                        .header("X-App-Id", APP_ID)
                        .header("X-Correlation-Id", UUID.randomUUID().toString())
                        .header("X-Client-Type", "API")
                        .POST(HttpRequest.BodyPublishers.ofString(body))
                        .build();
                HttpResponse<String> res = http.send(request, HttpResponse.BodyHandlers.ofString());
                int status = res.statusCode();
                if (status / 100 == 2) {
                    log.info("[AuthzCatalogPublisher] accounting catalog yayınlandı: {}", res.body());
                    return;
                }
                if (status == 400 || status == 401 || status == 403) {
                    log.error("[AuthzCatalogPublisher] platform reddetti (HTTP {}): {}", status, res.body());
                    return;
                }
                log.warn("[AuthzCatalogPublisher] deneme {}/{} HTTP {}", attempt, maxAttempts, status);
            } catch (InterruptedException e) {
                Thread.currentThread().interrupt();
                return;
            } catch (Exception e) {
                log.warn("[AuthzCatalogPublisher] deneme {}/{} başarısız: {}", attempt, maxAttempts, e.getMessage());
            }
            try {
                Thread.sleep(backoffMs);
            } catch (InterruptedException e) {
                Thread.currentThread().interrupt();
                return;
            }
            backoffMs = Math.min(backoffMs * 2, 60_000);
        }
        log.error("[AuthzCatalogPublisher] {} denemeden sonra vazgeçildi", maxAttempts);
    }
}
