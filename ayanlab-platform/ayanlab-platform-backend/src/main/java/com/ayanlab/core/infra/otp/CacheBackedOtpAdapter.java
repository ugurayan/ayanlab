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
 * One-time passcodes (OTP) sent by SMS or email, with rate limiting.
 *
 * Flow: request() checks the rate limit for the destination, generates a random numeric code, stores a
 * challenge (code, channel, destination, purpose) in the cache for the challenge lifetime (10 minutes by
 * default), and sends the code. It returns a challengeId. verify() looks the challenge up, compares the code,
 * and deletes the challenge when it matches, so a code can be used only once.
 * Rate limit: at most maxRequestsPerWindow requests per destination in the window (default 5 per 15 minutes).
 *
 * SECURITY NOTES (current behaviour):
 * - verify() has no attempt limit. A challenge can be tried with many codes until it expires.
 * - When delivery fails and log-code-when-unsent is true (the default), the plain code is written to the log.
 *   The setting is meant for development only, so it should be false in production.
 * - The rate-limit counter is read and then written, which is not atomic. Two concurrent requests can both
 *   pass the check.
 *
 * @createdDate 2026-12-12
 * @updateDate 2026-12-12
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

    /**
     * Starts a new OTP challenge for a destination. Throws VALIDATION_ERROR for an empty destination or an
     * unknown channel, and OTP_RATE_LIMITED when the destination has used up its requests for the window.
     * Delivery failures do not fail the call: the result says sent = false and the challenge stays valid.
     *
     * @createdDate 2026-12-12
     * @updateDate 2026-12-12
     */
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

    /**
     * Checks a code for a challenge. Returns valid = true and deletes the challenge on a match. Returns
     * an error message for a wrong code, or when the challenge has expired or never existed.
     *
     * @createdDate 2026-12-12
     * @updateDate 2026-12-12
     */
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
                smsService.sendSms(destination, body, com.ayanlab.core.enums.SmsTypeEnum.PHONE_VALIDATION);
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

    /**
     * Generates the numeric code with SecureRandom. The length is clamped to 4..8 digits, and the value
     * is always the requested number of digits (no leading zero).
     *
     * @createdDate 2026-12-12
     * @updateDate 2026-12-12
     */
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
