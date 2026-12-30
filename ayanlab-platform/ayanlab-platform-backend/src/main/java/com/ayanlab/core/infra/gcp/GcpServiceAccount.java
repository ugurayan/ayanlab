package com.ayanlab.core.infra.gcp;

import com.fasterxml.jackson.databind.ObjectMapper;
import com.google.auth.oauth2.ServiceAccountCredentials;
import java.io.IOException;
import java.io.InputStream;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.Paths;
import java.util.Map;
import java.util.concurrent.ConcurrentHashMap;
import org.springframework.core.io.ClassPathResource;
import org.springframework.core.io.FileSystemResource;
import org.springframework.core.io.Resource;
import org.springframework.util.StringUtils;

/**
 * The one Google Cloud service account for every GCP integration in the platform: Cloud Storage (uploads,
 * signed URLs, EXIF strip), Firebase Cloud Messaging and the Places API (when no API key is set).
 *
 * <p>Lookup order: the location given by the caller (a property such as {@code gcp.credentials-path}), then
 * {@code GOOGLE_APPLICATION_CREDENTIALS}, then {@code GCP_CREDENTIALS_RESOURCE}, then a file named
 * {@code gcp-service-account.json} in the working directory or one of its parents (the repository root).
 * The file is read once per location and cached. The key never leaves the server.
 */
public final class GcpServiceAccount {

    public static final String FILE_NAME = "gcp-service-account.json";
    private static final int MAX_PARENT_LEVELS = 6;

    private static final Map<String, Loaded> CACHE = new ConcurrentHashMap<>();
    private static final ObjectMapper JSON = new ObjectMapper();

    /** Parsed credentials plus the project id stored in the key file. */
    public record Loaded(ServiceAccountCredentials credentials, String projectId) {
    }

    private GcpServiceAccount() {
    }

    public static Loaded load(String preferredLocation) {
        String key = preferredLocation == null ? "" : preferredLocation.trim();
        return CACHE.computeIfAbsent(key, GcpServiceAccount::read);
    }

    public static ServiceAccountCredentials credentials(String preferredLocation) {
        return load(preferredLocation).credentials();
    }

    /** Configured project id when set, otherwise the project id from the key file. */
    public static String projectId(String configured, String preferredLocation) {
        return StringUtils.hasText(configured) ? configured.trim() : load(preferredLocation).projectId();
    }

    private static Loaded read(String preferred) {
        Resource resource = resolve(preferred);
        try (InputStream in = resource.getInputStream()) {
            byte[] bytes = in.readAllBytes();
            ServiceAccountCredentials credentials = ServiceAccountCredentials.fromStream(new java.io.ByteArrayInputStream(bytes));
            String project = JSON.readTree(bytes).path("project_id").asText("");
            return new Loaded(credentials, project);
        } catch (IOException e) {
            throw new IllegalStateException("Cannot read the Google service account file: " + e.getMessage(), e);
        }
    }

    static Resource resolve(String preferred) {
        if (StringUtils.hasText(preferred)) {
            return toResource(preferred.trim());
        }
        String envPath = System.getenv("GOOGLE_APPLICATION_CREDENTIALS");
        if (StringUtils.hasText(envPath)) {
            return toResource(envPath.trim());
        }
        String envResource = System.getenv("GCP_CREDENTIALS_RESOURCE");
        if (StringUtils.hasText(envResource)) {
            return toResource(envResource.trim());
        }
        Path dir = Paths.get("").toAbsolutePath();
        for (int i = 0; dir != null && i <= MAX_PARENT_LEVELS; i++, dir = dir.getParent()) {
            Path candidate = dir.resolve(FILE_NAME);
            if (Files.isRegularFile(candidate)) {
                return new FileSystemResource(candidate.toFile());
            }
        }
        throw new IllegalStateException("No Google service account found. Set GOOGLE_APPLICATION_CREDENTIALS "
                + "or place " + FILE_NAME + " in the project root.");
    }

    private static Resource toResource(String location) {
        if (location.startsWith("classpath:")) {
            return new ClassPathResource(location.substring("classpath:".length()));
        }
        return new FileSystemResource(location);
    }
}
