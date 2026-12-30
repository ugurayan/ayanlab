package com.ayanlab.core.infra.notify;

import com.ayanlab.core.notify.PushPort;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;

import java.util.Map;
import java.util.UUID;

/**
 * Push adapter used when FCM is disabled. It only logs the push that would have been sent, with the
 * device token masked, so the rest of the flow can be tested without Firebase.
 *
 * @createdDate 2026-12-12
 * @updateDate 2026-12-12
 */
public class LoggingPushAdapter implements PushPort {

    private static final Logger log = LoggerFactory.getLogger(LoggingPushAdapter.class);

    @Override
    public void send(UUID userId, String deviceToken, String title, String body, Map<String, String> data) {
        log.info("FCM/push stub userId={} token={} title={} body={} data={}",
                userId,
                deviceToken == null ? null : mask(deviceToken),
                title,
                body,
                data);
    }

    /**
     * Shows only the first and last 4 characters of a device token, or **** for very short values.
     *
     * @createdDate 2026-12-12
     * @updateDate 2026-12-12
     */
    private static String mask(String token) {
        if (token.length() < 8) {
            return "****";
        }
        return token.substring(0, 4) + "…" + token.substring(token.length() - 4);
    }
}
