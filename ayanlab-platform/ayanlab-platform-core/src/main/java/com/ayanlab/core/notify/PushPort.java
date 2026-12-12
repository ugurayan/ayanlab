package com.ayanlab.core.notify;

import java.util.Map;
import java.util.UUID;

/**
 * Device push delivery (FCM / APNs). SMS/email stay on {@link NotificationPort}.
 */
public interface PushPort {

    void send(UUID userId, String deviceToken, String title, String body, Map<String, String> data);
}
