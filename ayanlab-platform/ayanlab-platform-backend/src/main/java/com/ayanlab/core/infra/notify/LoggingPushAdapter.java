package com.ayanlab.core.infra.notify;

import com.ayanlab.core.notify.PushPort;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;

import java.util.Map;
import java.util.UUID;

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

    private static String mask(String token) {
        if (token.length() < 8) {
            return "****";
        }
        return token.substring(0, 4) + "…" + token.substring(token.length() - 4);
    }
}
