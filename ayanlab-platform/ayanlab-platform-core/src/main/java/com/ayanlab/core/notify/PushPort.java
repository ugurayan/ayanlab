package com.ayanlab.core.notify;

import java.util.Map;
import java.util.UUID;

/**
 * Port for device push notifications (FCM for Android, APNs for Apple devices).
 * SMS and email stay on NotificationPort. A push goes to one device token; data carries extra
 * key/value pairs that the app can read when it opens the message.
 *
 * @createdDate 2026-12-12
 * @updateDate 2026-12-12
 */
public interface PushPort {

    void send(UUID userId, String deviceToken, String title, String body, Map<String, String> data);
}
