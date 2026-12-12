package com.ayanlab.core.infra.notify;

import com.ayanlab.core.infra.PlatformInfraProperties;
import com.ayanlab.core.notify.PushPort;
import com.fasterxml.jackson.databind.ObjectMapper;
import com.google.auth.oauth2.GoogleCredentials;
import com.google.auth.oauth2.ServiceAccountCredentials;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.core.io.ClassPathResource;
import org.springframework.core.io.FileSystemResource;
import org.springframework.core.io.Resource;
import org.springframework.util.StringUtils;

import java.io.InputStream;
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
 * FCM HTTP v1 sender using the same service-account style credentials as GCS.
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
        if (!StringUtils.hasText(props.getProjectId())) {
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

            String url = "https://fcm.googleapis.com/v1/projects/" + props.getProjectId() + "/messages:send";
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

    private GoogleCredentials loadCredentials() throws Exception {
        Resource resource = resolveCredentialsResource();
        try (InputStream in = resource.getInputStream()) {
            return ServiceAccountCredentials.fromStream(in);
        }
    }

    private Resource resolveCredentialsResource() {
        String location = props.getCredentialsResource();
        if (!StringUtils.hasText(location)) {
            String envPath = System.getenv("GOOGLE_APPLICATION_CREDENTIALS");
            if (StringUtils.hasText(envPath)) {
                return new FileSystemResource(envPath);
            }
            String gcp = System.getenv("GCP_CREDENTIALS_RESOURCE");
            if (StringUtils.hasText(gcp)) {
                location = gcp;
            } else {
                throw new IllegalStateException(
                        "Set ayanlabs.infra.fcm.credentials-resource or GOOGLE_APPLICATION_CREDENTIALS");
            }
        }
        if (location.startsWith("classpath:")) {
            return new ClassPathResource(location.substring("classpath:".length()));
        }
        return new FileSystemResource(location);
    }
}
