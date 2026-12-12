package com.ayanlab.core.notify;

import java.util.Map;
import java.util.UUID;

/**
 * In-app + push/SMS/email adapters (HRM TODO P0-05).
 */
public interface NotificationPort {

    void notifyUser(UUID userId, NotificationRequest request);

    record NotificationRequest(
            String kind,
            String title,
            String body,
            Map<String, Object> payload,
            boolean push,
            boolean sms,
            boolean email
    ) {}
}
