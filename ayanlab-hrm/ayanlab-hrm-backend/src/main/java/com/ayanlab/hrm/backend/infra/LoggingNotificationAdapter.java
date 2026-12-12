package com.ayanlab.hrm.backend.infra;

import com.ayanlab.core.notify.NotificationPort;
import java.util.UUID;
import lombok.extern.slf4j.Slf4j;

@Slf4j
public class LoggingNotificationAdapter implements NotificationPort {

    @Override
    public void notifyUser(UUID userId, NotificationRequest request) {
        log.info(
                "notify userId={} kind={} title={} push={} sms={} email={}",
                userId,
                request.kind(),
                request.title(),
                request.push(),
                request.sms(),
                request.email());
    }
}
