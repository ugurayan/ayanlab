package com.ayanlab.core.service.sms;

import javax.crypto.Mac;
import javax.crypto.spec.SecretKeySpec;
import java.nio.charset.StandardCharsets;
import java.security.MessageDigest;
import java.time.Instant;
import java.util.HexFormat;

/**
 * Verifies TextBelt reply webhooks. Signature = hex(HMAC-SHA256(apiKey, timestamp + rawBody)),
 * sent in X-textbelt-signature; the timestamp (UNIX seconds) is sent in X-textbelt-timestamp and
 * must be at most 15 minutes old.
 *
 * @createdDate 2026-12-31
 */
public final class TextBeltWebhookVerifier {

    static final long MAX_AGE_SECONDS = 15 * 60;

    private TextBeltWebhookVerifier() {}

    public static boolean verify(String apiKey, String timestamp, String rawBody, String signature, Instant now) {
        if (apiKey == null || apiKey.isBlank() || timestamp == null || rawBody == null || signature == null) {
            return false;
        }
        long ts;
        try {
            ts = Long.parseLong(timestamp.trim());
        } catch (NumberFormatException e) {
            return false;
        }
        if (Math.abs(now.getEpochSecond() - ts) > MAX_AGE_SECONDS) {
            return false;
        }
        try {
            Mac mac = Mac.getInstance("HmacSHA256");
            mac.init(new SecretKeySpec(apiKey.getBytes(StandardCharsets.UTF_8), "HmacSHA256"));
            byte[] expected = mac.doFinal((timestamp + rawBody).getBytes(StandardCharsets.UTF_8));
            byte[] given = HexFormat.of().parseHex(signature.trim().toLowerCase());
            return MessageDigest.isEqual(expected, given);
        } catch (Exception e) {
            return false;
        }
    }
}
