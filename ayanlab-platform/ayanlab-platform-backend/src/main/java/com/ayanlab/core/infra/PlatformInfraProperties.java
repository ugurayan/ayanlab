package com.ayanlab.core.infra;

import lombok.Data;
import org.springframework.boot.context.properties.ConfigurationProperties;

import java.time.Duration;

/**
 * Settings for the infrastructure adapters (prefix ayanlabs.infra):
 * cache (Redis on or off, key prefix, default TTL), OTP (code length, rate limit of 5 requests per 15
 * minutes, challenge lifetime 10 minutes, whether to log the code when no SMS or email could be sent,
 * which is for development only), FCM push (enabled, project, credentials) and uploads (EXIF stripping,
 * default folder).
 *
 * @createdDate 2026-12-12
 * @updateDate 2026-12-12
 */
@Data
@ConfigurationProperties(prefix = "ayanlabs.infra")
public class PlatformInfraProperties {

    private Cache cache = new Cache();
    private Otp otp = new Otp();
    private Fcm fcm = new Fcm();
    private Upload upload = new Upload();

    @Data
    public static class Cache {
        /** When false, use in-memory CachePort (tests / local without Redis). */
        private boolean redisEnabled = true;
        private String keyPrefix = "platform:cache:";
        private Duration defaultTtl = Duration.ofMinutes(5);
    }

    @Data
    public static class Otp {
        private int codeLength = 6;
        /** Max OTP requests per destination inside the window. */
        private int maxRequestsPerWindow = 5;
        private Duration rateLimitWindow = Duration.ofMinutes(15);
        private Duration challengeTtl = Duration.ofMinutes(10);
        /** When true and SMS/email transport fails/missing, accept fixed code in logs (dev only). */
        private boolean logCodeWhenUnsent = true;
        private String messageTemplate = "Your verification code is {code}";
    }

    @Data
    public static class Fcm {
        private boolean enabled = false;
        private String projectId = "";
        /** classpath: or file path; falls back to GCP_CREDENTIALS_RESOURCE / GOOGLE_APPLICATION_CREDENTIALS. */
        private String credentialsResource = "";
    }

    @Data
    public static class Upload {
        private boolean exifStripEnabled = true;
        private String defaultFolder = "uploads/";
    }
}
