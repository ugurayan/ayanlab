package com.ayanlab.core.infra.notify;

import com.ayanlab.core.infra.gcp.GcpServiceAccount;
import com.ayanlab.core.infra.PlatformInfraProperties;
import com.ayanlab.core.notify.PushPort;
import com.fasterxml.jackson.databind.ObjectMapper;
import com.google.auth.oauth2.GoogleCredentials;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.util.StringUtils;

import java.net.URI;
import java.net.http.HttpClient;
import java.net.http.HttpRequest;
import java.net.http.HttpResponse;
import java.time.Duration;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.UUID;

/**
 * Sends push notifications through Firebase Cloud Messaging (HTTP v1 API).
 *
 * How: the service-account credentials are used to get a short-lived Google access token (scope
 * firebase.messaging). The message is POSTed to the project's messages:send endpoint.
 * Behaviour: no device token means nothing is sent. A missing project id is a configuration error. Any
 * failure from Google is logged, not thrown, so a push problem never fails the business request.
 * PERFORMANCE: the credentials file is read and the token refreshed for every message. Caching the
 * credentials would reduce the load on Google and on the file system.
 *
 * @createdDate 2026-12-12
 * @updateDate 2026-12-12
 */
public class FcmHttpV1PushAdapter implements PushPort {

    private static final Logger log = LoggerFactory.getLogger(FcmHttpV1PushAdapter.class);
    private static final String SCOPE = "https://www.googleapis.com/auth/firebase.messaging";

    private final PlatformInfraProperties.Fcm props;
    private final ObjectMapper mapper;
    private final HttpClient http = HttpClient.newBuilder().connectTimeout(Duration.ofSeconds(10)).build();

    public FcmHttpV1PushAdapter(PlatformInfraProperties.Fcm props, ObjectMapper mapper) {
        this.props = props;
        this.mapper = mapper;
    }

    @Override
    public void send(UUID userId, String deviceToken, String title, String body, Map<String, String> data) {
        if (!StringUtils.hasText(deviceToken)) {
            log.debug("FCM skip — no device token userId={}", userId);
            return;
        }
        String projectId = GcpServiceAccount.projectId(props.getProjectId(), props.getCredentialsResource());
        if (!StringUtils.hasText(projectId)) {
            throw new IllegalStateException("ayanlabs.infra.fcm.project-id is required when FCM is enabled");
        }
        try {
            GoogleCredentials credentials = loadCredentials().createScoped(List.of(SCOPE));
            credentials.refreshIfExpired();
            String accessToken = credentials.getAccessToken().getTokenValue();

            Map<String, Object> message = new HashMap<>();
            message.put("token", deviceToken);
            Map<String, Object> notification = new HashMap<>();
            notification.put("title", title == null ? "" : title);
            notification.put("body", body == null ? "" : body);
            message.put("notification", notification);
            if (data != null && !data.isEmpty()) {
                message.put("data", data);
            }
            Map<String, Object> root = Map.of("message", message);
            String json = mapper.writeValueAsString(root);

            String url = "https://fcm.googleapis.com/v1/projects/" + projectId + "/messages:send";
            HttpRequest request = HttpRequest.newBuilder()
                    .uri(URI.create(url))
                    .timeout(Duration.ofSeconds(15))
                    .header("Authorization", "Bearer " + accessToken)
                    .header("Content-Type", "application/json; charset=UTF-8")
                    .POST(HttpRequest.BodyPublishers.ofString(json))
                    .build();
            HttpResponse<String> response = http.send(request, HttpResponse.BodyHandlers.ofString());
            if (response.statusCode() >= 200 && response.statusCode() < 300) {
                log.info("FCM sent userId={} status={}", userId, response.statusCode());
            } else {
                log.warn("FCM failed userId={} status={} body={}", userId, response.statusCode(), response.body());
            }
        } catch (Exception e) {
            log.warn("FCM send error userId={}: {}", userId, e.getMessage());
        }
    }

    private GoogleCredentials loadCredentials() {
        return GcpServiceAccount.credentials(props.getCredentialsResource());
    }
}
