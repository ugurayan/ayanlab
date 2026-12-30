package com.ayanlab.core.notify;

import java.util.Map;
import java.util.UUID;

/**
 * Port for telling a user something.
 *
 * What: notifyUser(userId, request) sends a notification through the channels the request asks
 * for: in-app, push, SMS and email (the push, sms and email flags).
 * Why: business code says what to tell the user, and the adapter decides how to deliver it.
 * How: the platform backend implements this port with its delivery services. The kind and
 * payload let the client show the right screen when the user opens the notification.
 *
 * @createdDate 2026-12-12
 * @updateDate 2026-12-12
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
