package com.ayanlab.core.infra.otp;

import com.ayanlab.core.cache.CachePort;
import com.ayanlab.core.exception.CoreException;
import com.ayanlab.core.infra.PlatformInfraProperties;
import com.ayanlab.core.otp.OtpPort;
import com.ayanlab.core.service.email.IEmailService;
import com.ayanlab.core.service.sms.ISmsService;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.util.StringUtils;

import java.security.SecureRandom;
import java.time.Duration;
import java.util.Locale;
import java.util.UUID;

/**
 * OTP request/verify with CachePort rate limiting (HRM TODO P0-04).
 * Channels: {@code sms}, {@code email}.
 */
public class CacheBackedOtpAdapter implements OtpPort {

    private static final Logger log = LoggerFactory.getLogger(CacheBackedOtpAdapter.class);
    private static final SecureRandom RANDOM = new SecureRandom();

    private final CachePort cache;
    private final PlatformInfraProperties.Otp props;
    private final ISmsService smsService;
    private final IEmailService emailService;

    public CacheBackedOtpAdapter(
            CachePort cache,
            PlatformInfraProperties.Otp props,
            ISmsService smsService,
            IEmailService emailService
    ) {
        this.cache = cache;
        this.props = props;
        this.smsService = smsService;
        this.emailService = emailService;
    }

    @Override
    public OtpRequestResult request(String channel, String destination, String purpose) {
        if (!StringUtils.hasText(destination)) {
            throw new CoreException("VALIDATION_ERROR", "destination is required");
        }
        String normalizedChannel = normalizeChannel(channel);
        String destKey = destination.trim().toLowerCase(Locale.ROOT);
        enforceRateLimit(normalizedChannel, destKey);

        String code = generateCode(props.getCodeLength());
        String challengeId = UUID.randomUUID().toString();
        Challenge challenge = new Challenge(normalizedChannel, destKey, purpose == null ? "login" : purpose, code);
        cache.set(challengeKey(challengeId), challenge, props.getChallengeTtl());

        boolean sent = deliver(normalizedChannel, destination.trim(), code);
        if (!sent && props.isLogCodeWhenUnsent()) {
            log.info("OTP challengeId={} channel={} destination={} purpose={} code={} (transport unavailable — logged for dev)",
                    challengeId, normalizedChannel, mask(destination), challenge.purpose(), code);
        }
        return new OtpRequestResult(
                challengeId,
                sent,
                sent ? "OTP sent" : "OTP created; delivery deferred (check logs in non-prod)"
        );
    }

    @Override
    public OtpVerifyResult verify(String challengeId, String code) {
        if (!StringUtils.hasText(challengeId) || !StringUtils.hasText(code)) {
            return new OtpVerifyResult(false, "challengeId and code are required");
        }
        return cache.get(challengeKey(challengeId), Challenge.class)
                .map(challenge -> {
                    if (!challenge.code().equals(code.trim())) {
                        return new OtpVerifyResult(false, "Invalid code");
                    }
                    cache.invalidate(challengeKey(challengeId));
                    return new OtpVerifyResult(true, "OK");
                })
                .orElseGet(() -> new OtpVerifyResult(false, "Challenge expired or not found"));
    }

    private void enforceRateLimit(String channel, String destination) {
        String key = "otp:rl:" + channel + ":" + destination;
        RateWindow window = cache.get(key, RateWindow.class).orElse(new RateWindow(0));
        if (window.count() >= props.getMaxRequestsPerWindow()) {
            throw new CoreException(
                    "OTP_RATE_LIMITED",
                    "Too many OTP requests. Try again later.");
        }
        Duration ttl = props.getRateLimitWindow() == null ? Duration.ofMinutes(15) : props.getRateLimitWindow();
        cache.set(key, new RateWindow(window.count() + 1), ttl);
    }

    private boolean deliver(String channel, String destination, String code) {
        String body = props.getMessageTemplate().replace("{code}", code);
        try {
            if ("sms".equals(channel)) {
                smsService.sendSms(destination, body);
                return true;
            }
            if ("email".equals(channel)) {
                emailService.sendSimple(destination, "Verification code", body);
                return true;
            }
        } catch (Exception e) {
            log.warn("OTP delivery failed channel={} dest={}: {}", channel, mask(destination), e.getMessage());
        }
        return false;
    }

    private static String normalizeChannel(String channel) {
        if (!StringUtils.hasText(channel)) {
            return "sms";
        }
        String c = channel.trim().toLowerCase(Locale.ROOT);
        if (!c.equals("sms") && !c.equals("email")) {
            throw new CoreException("VALIDATION_ERROR", "channel must be sms or email");
        }
        return c;
    }

    private static String generateCode(int length) {
        int len = Math.max(4, Math.min(length, 8));
        int bound = (int) Math.pow(10, len);
        int value = RANDOM.nextInt(bound / 10, bound);
        return String.valueOf(value);
    }

    private static String challengeKey(String challengeId) {
        return "otp:challenge:" + challengeId;
    }

    private static String mask(String destination) {
        if (destination == null || destination.length() < 4) {
            return "****";
        }
        return "****" + destination.substring(destination.length() - 4);
    }

    public record Challenge(String channel, String destination, String purpose, String code) {}

    public record RateWindow(int count) {}
}
