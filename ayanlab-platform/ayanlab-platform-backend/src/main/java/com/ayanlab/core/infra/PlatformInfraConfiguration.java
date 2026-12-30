package com.ayanlab.core.infra;

import com.ayanlab.core.audit.AuditAppendPort;
import com.ayanlab.core.cache.CachePort;
import com.ayanlab.core.config.GcpStorageProperties;
import com.ayanlab.core.infra.audit.LoggingAuditAppendAdapter;
import com.ayanlab.core.infra.cache.InMemoryCachePort;
import com.ayanlab.core.infra.cache.RedisCachePort;
import com.ayanlab.core.infra.notify.DefaultNotificationAdapter;
import com.ayanlab.core.infra.notify.FcmHttpV1PushAdapter;
import com.ayanlab.core.infra.notify.LoggingPushAdapter;
import com.ayanlab.core.infra.otp.CacheBackedOtpAdapter;
import com.ayanlab.core.infra.session.CacheBackedDeviceSessionAdapter;
import com.ayanlab.core.infra.upload.GcsExifCleanupAdapter;
import com.ayanlab.core.infra.upload.GcsPresignedUploadAdapter;
import com.ayanlab.core.infra.upload.NoOpExifCleanupAdapter;
import com.ayanlab.core.notify.NotificationPort;
import com.ayanlab.core.notify.PushPort;
import com.ayanlab.core.otp.OtpPort;
import com.ayanlab.core.service.email.IEmailService;
import com.ayanlab.core.service.sms.ISmsService;
import com.ayanlab.core.session.DeviceSessionPort;
import com.ayanlab.core.upload.ExifCleanupPort;
import com.ayanlab.core.upload.PresignedUploadPort;
import com.fasterxml.jackson.databind.ObjectMapper;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.ObjectProvider;
import org.springframework.beans.factory.annotation.Qualifier;
import org.springframework.boot.autoconfigure.condition.ConditionalOnMissingBean;
import org.springframework.boot.autoconfigure.condition.ConditionalOnProperty;
import org.springframework.boot.context.properties.EnableConfigurationProperties;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;
import org.springframework.data.redis.core.StringRedisTemplate;
import org.springframework.lang.Nullable;

/**
 * Wires the infrastructure ports (cache, uploads, OTP, push, notifications, audit, device sessions) to
 * their implementations.
 *
 * Why: business code depends on ports such as CachePort or PushPort. This class decides which
 * implementation runs, based on configuration.
 * How: each bean is conditional on a property and on @ConditionalOnMissingBean, so a product can replace any
 * of them with its own bean. Examples: Redis cache when redis-enabled is true, otherwise in memory; FCM push
 * when fcm.enabled is true, otherwise a logging stub; EXIF stripping when exif-strip-enabled is true,
 * otherwise a no-op.
 *
 * @createdDate 2026-12-12
 * @updateDate 2026-12-12
 */
@Configuration
@EnableConfigurationProperties(PlatformInfraProperties.class)
public class PlatformInfraConfiguration {

    private static final Logger log = LoggerFactory.getLogger(PlatformInfraConfiguration.class);

    @Bean
    @ConditionalOnProperty(prefix = "ayanlabs.infra.cache", name = "redis-enabled", havingValue = "true", matchIfMissing = true)
    @ConditionalOnMissingBean(CachePort.class)
    public CachePort redisCachePort(
            @Nullable @Qualifier("authzStringRedisTemplate") StringRedisTemplate authzRedis,
            ObjectProvider<StringRedisTemplate> anyRedis,
            ObjectMapper objectMapper,
            PlatformInfraProperties props
    ) {
        StringRedisTemplate template = authzRedis != null ? authzRedis : anyRedis.getIfAvailable();
        if (template == null) {
            log.warn("ayanlabs.infra.cache.redis-enabled=true but no StringRedisTemplate bean — using in-memory CachePort");
            return new InMemoryCachePort(objectMapper);
        }
        log.info("CachePort → Redis prefix={}", props.getCache().getKeyPrefix());
        return new RedisCachePort(template, objectMapper, props.getCache().getKeyPrefix());
    }

    @Bean
    @ConditionalOnProperty(prefix = "ayanlabs.infra.cache", name = "redis-enabled", havingValue = "false")
    @ConditionalOnMissingBean(CachePort.class)
    public CachePort inMemoryCachePort(ObjectMapper objectMapper) {
        log.info("CachePort → in-memory");
        return new InMemoryCachePort(objectMapper);
    }

    @Bean
    @ConditionalOnMissingBean(PresignedUploadPort.class)
    public PresignedUploadPort gcsPresignedUploadPort(GcpStorageProperties storageProperties) {
        return new GcsPresignedUploadAdapter(storageProperties);
    }

    @Bean
    @ConditionalOnProperty(prefix = "ayanlabs.infra.upload", name = "exif-strip-enabled", havingValue = "true", matchIfMissing = true)
    @ConditionalOnMissingBean(ExifCleanupPort.class)
    public ExifCleanupPort gcsExifCleanupPort(
            GcpStorageProperties storageProperties,
            PlatformInfraProperties props
    ) {
        return new GcsExifCleanupAdapter(storageProperties, props.getUpload().isExifStripEnabled());
    }

    @Bean
    @ConditionalOnProperty(prefix = "ayanlabs.infra.upload", name = "exif-strip-enabled", havingValue = "false")
    @ConditionalOnMissingBean(ExifCleanupPort.class)
    public ExifCleanupPort noOpExifCleanupPort() {
        return new NoOpExifCleanupAdapter();
    }

    @Bean
    @ConditionalOnMissingBean(OtpPort.class)
    public OtpPort cacheBackedOtpPort(
            CachePort cachePort,
            PlatformInfraProperties props,
            ISmsService smsService,
            IEmailService emailService
    ) {
        return new CacheBackedOtpAdapter(cachePort, props.getOtp(), smsService, emailService);
    }

    @Bean
    @ConditionalOnProperty(prefix = "ayanlabs.infra.fcm", name = "enabled", havingValue = "true")
    @ConditionalOnMissingBean(PushPort.class)
    public PushPort fcmPushPort(PlatformInfraProperties props, ObjectMapper objectMapper) {
        log.info("PushPort → FCM HTTP v1 project={}", props.getFcm().getProjectId());
        return new FcmHttpV1PushAdapter(props.getFcm(), objectMapper);
    }

    @Bean
    @ConditionalOnMissingBean(PushPort.class)
    public PushPort loggingPushPort() {
        log.info("PushPort → logging stub (set ayanlabs.infra.fcm.enabled=true for FCM)");
        return new LoggingPushAdapter();
    }

    @Bean
    @ConditionalOnMissingBean(NotificationPort.class)
    public NotificationPort defaultNotificationPort(
            PushPort pushPort,
            ISmsService smsService,
            IEmailService emailService
    ) {
        return new DefaultNotificationAdapter(pushPort, smsService, emailService);
    }

    @Bean
    @ConditionalOnMissingBean(AuditAppendPort.class)
    public AuditAppendPort loggingAuditAppendPort() {
        return new LoggingAuditAppendAdapter();
    }

    @Bean
    @ConditionalOnMissingBean(DeviceSessionPort.class)
    public DeviceSessionPort cacheBackedDeviceSessionPort(CachePort cachePort) {
        log.info("DeviceSessionPort → CachePort");
        return new CacheBackedDeviceSessionAdapter(cachePort);
    }
}
