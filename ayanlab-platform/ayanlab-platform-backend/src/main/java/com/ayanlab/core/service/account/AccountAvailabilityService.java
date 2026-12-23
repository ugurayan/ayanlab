package com.ayanlab.core.service.account;

import com.ayanlab.core.cache.CachePort;
import com.ayanlab.core.exception.BadRequestException;
import com.ayanlab.core.repository.UserRepository;
import org.springframework.stereotype.Service;

import java.time.Duration;
import java.util.LinkedHashSet;
import java.util.Locale;
import java.util.Set;
import java.util.UUID;

/**
 * Tells a sign-up screen whether an email or mobile is already registered for an app. Checks only the given app,
 * because the same address may be used in another app. Mobile numbers are matched in every stored form (10 digits,
 * "+1" and "+" prefixed). Requests are limited per client address to slow down address harvesting.
 */
@Service
public class AccountAvailabilityService {

    static final int MAX_CHECKS_PER_WINDOW = 30;
    static final Duration WINDOW = Duration.ofMinutes(10);

    private final UserRepository userRepository;
    private final CachePort cache;

    public AccountAvailabilityService(UserRepository userRepository, CachePort cache) {
        this.userRepository = userRepository;
        this.cache = cache;
    }

    public record Availability(Boolean emailTaken, Boolean mobileTaken) {}

    public Availability check(UUID appId, String email, String mobile, String clientKey) {
        if (appId == null) throw new BadRequestException("X-App-Id header is required");
        if (email == null && mobile == null) throw new BadRequestException("email or mobile is required");
        enforceRateLimit(clientKey);

        Boolean emailTaken = null;
        Boolean mobileTaken = null;
        if (email != null && !email.isBlank()) {
            emailTaken = userRepository.existsByEmailAndAppId(email.trim().toLowerCase(Locale.ROOT), appId)
                    || userRepository.existsByEmailAndAppId(email.trim(), appId);
        }
        if (mobile != null && !mobile.isBlank()) {
            mobileTaken = mobileVariants(mobile).stream()
                    .anyMatch(m -> userRepository.existsByMobileAndAppId(m, appId));
        }
        return new Availability(emailTaken, mobileTaken);
    }

    /** Every stored form of a US mobile number: digits, "+1" + digits, "+" + digits. */
    static Set<String> mobileVariants(String mobile) {
        String digits = mobile.replaceAll("\\D", "");
        Set<String> out = new LinkedHashSet<>();
        if (digits.isEmpty()) return out;
        String ten = digits.length() == 11 && digits.startsWith("1") ? digits.substring(1) : digits;
        out.add(ten);
        out.add("+1" + ten);
        out.add("+" + digits);
        return out;
    }

    private void enforceRateLimit(String clientKey) {
        String key = "availability:rl:" + (clientKey == null ? "unknown" : clientKey);
        int used = cache.get(key, Integer.class).orElse(0);
        if (used >= MAX_CHECKS_PER_WINDOW) {
            throw new com.ayanlab.core.exception.CoreException("RATE_LIMITED", "Too many checks. Try again later.");
        }
        cache.set(key, used + 1, WINDOW);
    }
}
