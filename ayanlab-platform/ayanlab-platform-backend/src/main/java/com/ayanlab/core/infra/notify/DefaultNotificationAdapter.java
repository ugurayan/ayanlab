package com.ayanlab.core.infra.notify;

import com.ayanlab.core.notify.NotificationPort;
import com.ayanlab.core.notify.PushPort;
import com.ayanlab.core.service.email.IEmailService;
import com.ayanlab.core.service.sms.ISmsService;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;

import java.util.Map;
import java.util.UUID;
import java.util.concurrent.ConcurrentHashMap;
import java.util.concurrent.CopyOnWriteArrayList;

/**
 * In-app inbox (memory) + optional push/SMS/email channels (HRM TODO P0-05).
 */
public class DefaultNotificationAdapter implements NotificationPort {

    private static final Logger log = LoggerFactory.getLogger(DefaultNotificationAdapter.class);

    private final PushPort pushPort;
    private final ISmsService smsService;
    private final IEmailService emailService;
    private final Map<UUID, CopyOnWriteArrayList<StoredNotification>> inbox = new ConcurrentHashMap<>();

    public DefaultNotificationAdapter(PushPort pushPort, ISmsService smsService, IEmailService emailService) {
        this.pushPort = pushPort;
        this.smsService = smsService;
        this.emailService = emailService;
    }

    @Override
    public void notifyUser(UUID userId, NotificationRequest request) {
        if (userId == null || request == null) {
            return;
        }
        StoredNotification stored = new StoredNotification(
                UUID.randomUUID(),
                request.kind(),
                request.title(),
                request.body(),
                request.payload(),
                System.currentTimeMillis()
        );
        inbox.computeIfAbsent(userId, id -> new CopyOnWriteArrayList<>()).add(0, stored);
        log.info("in-app notification userId={} kind={} title={}", userId, request.kind(), request.title());

        Map<String, Object> payload = request.payload() == null ? Map.of() : request.payload();

        if (request.push()) {
            String token = stringProp(payload, "deviceToken");
            Map<String, String> data = new ConcurrentHashMap<>();
            payload.forEach((k, v) -> {
                if (v != null) {
                    data.put(k, String.valueOf(v));
                }
            });
            pushPort.send(userId, token, request.title(), request.body(), data);
        }
        if (request.sms()) {
            String phone = stringProp(payload, "phone");
            if (phone != null) {
                try {
                    smsService.sendSms(phone, request.title() + ": " + request.body());
                } catch (Exception e) {
                    log.warn("notification SMS failed userId={}: {}", userId, e.getMessage());
                }
            }
        }
        if (request.email()) {
            String email = stringProp(payload, "email");
            if (email != null) {
                try {
                    emailService.sendSimple(email, request.title(), request.body());
                } catch (Exception e) {
                    log.warn("notification email failed userId={}: {}", userId, e.getMessage());
                }
            }
        }
    }

    public java.util.List<StoredNotification> listInApp(UUID userId) {
        return java.util.List.copyOf(inbox.getOrDefault(userId, new CopyOnWriteArrayList<>()));
    }

    private static String stringProp(Map<String, Object> payload, String key) {
        Object v = payload.get(key);
        return v == null ? null : String.valueOf(v);
    }

    public record StoredNotification(
            UUID id,
            String kind,
            String title,
            String body,
            Map<String, Object> payload,
            long createdAtEpochMs
    ) {}
}
