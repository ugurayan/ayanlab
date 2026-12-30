package com.ayanlab.core.authz;

import com.ayanlab.core.exception.ForbiddenException;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.stereotype.Component;

import java.nio.charset.StandardCharsets;
import java.security.MessageDigest;

/**
 * Protects service-to-service endpoints with the shared internal token (X-Internal-Token).
 *
 * Rules: if no token is configured, every internal call is refused (fail closed). The presented token is
 * compared in constant time (MessageDigest.isEqual), so the comparison does not leak the token through
 * timing.
 *
 * @createdDate 2026-11-18
 * @updateDate 2026-11-18
 */
@Component
public class InternalTokenGuard {

    @Value("${platform.internal-token:}")
    private String internalToken;

    public void require(String presented) {
        if (internalToken == null || internalToken.isBlank()) {
            throw new ForbiddenException("Internal API disabled: platform.internal-token is not configured");
        }
        if (presented == null || !MessageDigest.isEqual(
                internalToken.getBytes(StandardCharsets.UTF_8), presented.getBytes(StandardCharsets.UTF_8))) {
            throw new ForbiddenException("Invalid internal token");
        }
    }
}
