package com.ayanlab.core.service.verification;

import com.ayanlab.core.cache.CachePort;
import com.ayanlab.core.entity.User;
import com.ayanlab.core.exception.BadRequestException;
import com.ayanlab.core.exception.ResourceNotFoundException;
import com.ayanlab.core.otp.OtpPort;
import com.ayanlab.core.otp.OtpPort.OtpRequestResult;
import com.ayanlab.core.otp.OtpPort.OtpVerifyResult;
import com.ayanlab.core.repository.UserRepository;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.time.Duration;
import java.time.Instant;
import java.util.UUID;

/**
 * Verifies the signed-in user's own email or mobile. A code is sent through the platform OTP service (email or SMS
 * provider) to the address stored on the user, and the user is marked verified only when that exact code is
 * confirmed. The destination is never taken from the request, so a user cannot verify someone else's address.
 */
@Service
public class SelfVerificationService {

    private static final Logger log = LoggerFactory.getLogger(SelfVerificationService.class);
    static final Duration CHALLENGE_TTL = Duration.ofMinutes(10);

    private final OtpPort otpPort;
    private final CachePort cache;
    private final UserRepository userRepository;

    public SelfVerificationService(OtpPort otpPort, CachePort cache, UserRepository userRepository) {
        this.otpPort = otpPort;
        this.cache = cache;
        this.userRepository = userRepository;
    }

    public record SendResult(String channel, boolean sent, String message) {}

    @Transactional(readOnly = true)
    public SendResult send(UUID userId, String channel) {
        String ch = normalizeChannel(channel);
        User user = load(userId);
        String destination = "email".equals(ch) ? blankToNull(user.getEmail()) : toE164(user.getMobile());
        if (destination == null) {
            throw new BadRequestException("This account has no " + ("email".equals(ch) ? "email address" : "mobile number") + ".");
        }
        OtpRequestResult result = otpPort.request(ch, destination, "verify-" + ch);
        cache.set(challengeKey(userId, ch), result.challengeId(), CHALLENGE_TTL);
        log.info("[verification] {} code requested user={} sent={}", ch, userId, result.sent());
        return new SendResult(ch, result.sent(), result.message());
    }

    @Transactional
    public boolean confirm(UUID userId, String channel, String code) {
        String ch = normalizeChannel(channel);
        String challengeId = cache.get(challengeKey(userId, ch), String.class).orElse(null);
        if (challengeId == null) return false;
        OtpVerifyResult verified = otpPort.verify(challengeId, code);
        if (!verified.valid()) return false;
        cache.invalidate(challengeKey(userId, ch));

        User user = load(userId);
        Instant now = Instant.now();
        if ("email".equals(ch)) {
            user.setIsEmailVerified(true);
            user.setEmailVerificationDate(now);
        } else {
            user.setIsMobileVerified(true);
            user.setMobileVerificationDate(now.getEpochSecond());
        }
        userRepository.save(user);
        log.info("[verification] {} verified user={}", ch, userId);
        return true;
    }

    private User load(UUID userId) {
        if (userId == null) throw new BadRequestException("Authenticated user required");
        return userRepository.findById(userId)
                .orElseThrow(() -> new ResourceNotFoundException("User", "id", userId.toString()));
    }

    static String normalizeChannel(String channel) {
        String ch = channel == null ? "" : channel.trim().toLowerCase();
        if ("sms".equals(ch) || "mobile".equals(ch) || "phone".equals(ch)) return "sms";
        if ("email".equals(ch)) return "email";
        throw new BadRequestException("channel must be email or sms");
    }

    /** Twilio needs E.164. Stored US numbers are 10 digits; "+" numbers are kept as they are. */
    static String toE164(String mobile) {
        String raw = blankToNull(mobile);
        if (raw == null) return null;
        String digits = raw.replaceAll("\\D", "");
        if (digits.isEmpty()) return null;
        if (raw.startsWith("+")) return "+" + digits;
        if (digits.length() == 10) return "+1" + digits;
        if (digits.length() == 11 && digits.startsWith("1")) return "+" + digits;
        return "+" + digits;
    }

    private static String challengeKey(UUID userId, String channel) {
        return "verify:" + userId + ":" + channel;
    }

    private static String blankToNull(String s) {
        return s == null || s.isBlank() ? null : s.trim();
    }
}
