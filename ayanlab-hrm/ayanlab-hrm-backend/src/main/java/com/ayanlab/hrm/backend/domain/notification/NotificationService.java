package com.ayanlab.hrm.backend.domain.notification;

import com.ayanlab.core.dto.CoreContext;
import com.ayanlab.core.exception.BadRequestException;
import com.ayanlab.core.notify.NotificationPort;
import com.fasterxml.jackson.databind.ObjectMapper;
import java.util.List;
import java.util.Map;
import java.util.UUID;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

@Slf4j
@Service
@RequiredArgsConstructor
public class NotificationService {

    private final HrmNotificationRepository repo;
    private final NotificationPort notificationPort;
    private final ObjectMapper mapper;

    @Transactional(readOnly = true)
    public List<HrmNotificationEntity> list(CoreContext ctx) {
        UUID userId = requireUser(ctx);
        return repo.findByUserIdOrderByCreatedAtDesc(userId);
    }

    @Transactional
    public void createFromEvent(UUID userId, String kind, String title, String body, Map<String, Object> payload) {
        if (userId == null) {
            return;
        }
        HrmNotificationEntity n = new HrmNotificationEntity();
        n.setUserId(userId);
        n.setKind(kind);
        n.setTitle(title);
        n.setBody(body);
        try {
            n.setPayloadJson(payload == null ? null : mapper.writeValueAsString(payload));
        } catch (Exception e) {
            n.setPayloadJson(null);
        }
        repo.save(n);
        notificationPort.notifyUser(
                userId,
                new NotificationPort.NotificationRequest(kind, title, body, payload, true, false, false));
    }

    private static UUID requireUser(CoreContext ctx) {
        if (ctx == null || ctx.getUserId() == null) {
            throw new BadRequestException("authenticated user required");
        }
        return ctx.getUserId();
    }
}
