package com.ayanlab.crm.backend.controller;

import com.ayanlab.core.annotation.ClientHeaders;
import com.ayanlab.core.annotation.RequirePermission;
import com.ayanlab.core.dto.ClientHeadersPayload;
import com.ayanlab.core.dto.response.ApiResponse;
import com.ayanlab.crm.backend.domain.AppNotification;
import com.ayanlab.crm.backend.domain.InternalMessage;
import com.ayanlab.crm.backend.dto.CrmDtos.MessageRequest;
import com.ayanlab.crm.backend.dto.CrmDtos.NotificationSettingRequest;
import com.ayanlab.crm.backend.service.MessagingService;
import com.ayanlab.crm.backend.service.NotificationService;
import lombok.RequiredArgsConstructor;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.List;
import java.util.Map;
import java.util.UUID;

/** In-app notifications, the company notification properties, internal messages and presence. */
@RestController
@RequestMapping("/crm/api")
@RequiredArgsConstructor
public class CommunicationController extends CrmController {

    private final NotificationService notifications;
    private final MessagingService messaging;

    // ----- notifications -----

    @GetMapping("/notifications")
    public ResponseEntity<ApiResponse<List<AppNotification>>> notifications(@ClientHeaders ClientHeadersPayload headers) {
        return exec("list-notifications", "GET", "/crm/api/notifications", headers, null, notifications::active);
    }

    @PostMapping("/notifications/{id}/read")
    public ResponseEntity<ApiResponse<AppNotification>> markRead(@ClientHeaders ClientHeadersPayload headers, @PathVariable UUID id) {
        return exec("mark-notification-read", "POST", "/crm/api/notifications/" + id + "/read", headers, null,
                s -> notifications.markRead(s, id));
    }

    @PostMapping("/notifications/read-all")
    public ResponseEntity<ApiResponse<Map<String, Object>>> markAllRead(@ClientHeaders ClientHeadersPayload headers) {
        return exec("mark-all-notifications-read", "POST", "/crm/api/notifications/read-all", headers, null,
                s -> Map.<String, Object>of("marked", notifications.markAllRead(s)));
    }

    // ----- company notification properties -----

    @GetMapping("/notification-settings")
    public ResponseEntity<ApiResponse<Map<String, Object>>> notificationSettings(@ClientHeaders ClientHeadersPayload headers) {
        return exec("get-notification-settings", "GET", "/crm/api/notification-settings", headers, null,
                s -> Map.<String, Object>of("retentionDays", notifications.settings(s),
                        "maxRetentionDays", NotificationService.MAX_RETENTION_DAYS));
    }

    @PutMapping("/notification-settings")
    @RequirePermission("crm:settings:update")
    public ResponseEntity<ApiResponse<Map<String, Object>>> saveNotificationSettings(@ClientHeaders ClientHeadersPayload headers,
                                                                                     @RequestBody NotificationSettingRequest body) {
        return exec("save-notification-settings", "PUT", "/crm/api/notification-settings", headers, body,
                s -> Map.<String, Object>of("retentionDays", notifications.saveRetention(s, body.retentionDays())));
    }

    // ----- internal messages -----

    @GetMapping("/messages")
    public ResponseEntity<ApiResponse<List<InternalMessage>>> messages(@ClientHeaders ClientHeadersPayload headers,
                                                                       @RequestParam(defaultValue = "inbox") String folder) {
        return exec("list-messages", "GET", "/crm/api/messages", headers, null, s -> switch (folder.toLowerCase()) {
            case "sent" -> messaging.sent(s);
            case "trash" -> messaging.trash(s);
            default -> messaging.inbox(s);
        });
    }

    @GetMapping("/messages/unread-by-sender")
    public ResponseEntity<ApiResponse<Map<String, Long>>> unreadBySender(@ClientHeaders ClientHeadersPayload headers) {
        return exec("message-unread-by-sender", "GET", "/crm/api/messages/unread-by-sender", headers, null, messaging::unreadBySender);
    }

    @PostMapping("/messages/{id}/restore")
    public ResponseEntity<ApiResponse<InternalMessage>> restoreMessage(@ClientHeaders ClientHeadersPayload headers, @PathVariable UUID id) {
        return exec("restore-message", "POST", "/crm/api/messages/" + id + "/restore", headers, null,
                s -> messaging.restore(s, id));
    }

    @GetMapping("/messages/unread-count")
    public ResponseEntity<ApiResponse<Map<String, Object>>> unreadCount(@ClientHeaders ClientHeadersPayload headers) {
        return exec("message-unread-count", "GET", "/crm/api/messages/unread-count", headers, null,
                s -> Map.<String, Object>of("unread", messaging.unreadCount(s)));
    }

    @GetMapping("/messages/conversation/{peerId}")
    public ResponseEntity<ApiResponse<List<InternalMessage>>> conversation(@ClientHeaders ClientHeadersPayload headers, @PathVariable UUID peerId) {
        return exec("list-conversation", "GET", "/crm/api/messages/conversation/" + peerId, headers, null,
                s -> messaging.conversation(s, peerId));
    }

    @PostMapping("/messages")
    public ResponseEntity<ApiResponse<List<InternalMessage>>> send(@ClientHeaders ClientHeadersPayload headers, @RequestBody MessageRequest body) {
        return exec("send-message", "POST", "/crm/api/messages", headers, body, s -> messaging.send(s, body));
    }

    @PostMapping("/messages/{id}/read")
    public ResponseEntity<ApiResponse<InternalMessage>> markMessageRead(@ClientHeaders ClientHeadersPayload headers, @PathVariable UUID id) {
        return exec("mark-message-read", "POST", "/crm/api/messages/" + id + "/read", headers, null,
                s -> messaging.markRead(s, id));
    }

    @DeleteMapping("/messages/{id}")
    public ResponseEntity<ApiResponse<Map<String, Object>>> hideMessage(@ClientHeaders ClientHeadersPayload headers, @PathVariable UUID id) {
        return exec("hide-message", "DELETE", "/crm/api/messages/" + id, headers, null, s -> {
            messaging.hide(s, id);
            return Map.<String, Object>of("deleted", true);
        });
    }

    // ----- presence -----

    @PostMapping("/presence/heartbeat")
    public ResponseEntity<ApiResponse<Map<String, Object>>> heartbeat(@ClientHeaders ClientHeadersPayload headers) {
        return exec("presence-heartbeat", "POST", "/crm/api/presence/heartbeat", headers, null, s -> {
            messaging.heartbeat(s);
            return Map.<String, Object>of("ok", true);
        });
    }

    @GetMapping("/presence/me")
    public ResponseEntity<ApiResponse<Map<String, Object>>> myStatus(@ClientHeaders ClientHeadersPayload headers) {
        return exec("presence-my-status", "GET", "/crm/api/presence/me", headers, null,
                s -> Map.<String, Object>of("status", messaging.myStatus(s)));
    }

    @PutMapping("/presence/me")
    public ResponseEntity<ApiResponse<Map<String, Object>>> setMyStatus(@ClientHeaders ClientHeadersPayload headers,
                                                                        @RequestBody Map<String, String> body) {
        return exec("presence-set-status", "PUT", "/crm/api/presence/me", headers, body,
                s -> Map.<String, Object>of("status", messaging.setStatus(s, body.get("status"))));
    }

    @GetMapping("/presence/roster")
    public ResponseEntity<ApiResponse<List<Map<String, Object>>>> roster(@ClientHeaders ClientHeadersPayload headers) {
        return exec("presence-roster", "GET", "/crm/api/presence/roster", headers, null, messaging::roster);
    }

    @GetMapping("/presence")
    public ResponseEntity<ApiResponse<List<UUID>>> online(@ClientHeaders ClientHeadersPayload headers) {
        return exec("list-online", "GET", "/crm/api/presence", headers, null, messaging::online);
    }
}
