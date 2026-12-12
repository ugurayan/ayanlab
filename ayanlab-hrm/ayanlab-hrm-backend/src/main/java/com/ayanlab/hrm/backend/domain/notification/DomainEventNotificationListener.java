package com.ayanlab.hrm.backend.domain.notification;

import com.ayanlab.core.event.PlatformEventEnvelope;
import java.util.Map;
import java.util.UUID;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.kafka.annotation.KafkaListener;
import org.springframework.stereotype.Component;

@Slf4j
@Component
@RequiredArgsConstructor
public class DomainEventNotificationListener {

    private final NotificationService notifications;

    @KafkaListener(topics = "${hrm.infra.kafka-topic:hrm.domain.events}", groupId = "hrm-notifications")
    public void onEvent(PlatformEventEnvelope envelope) {
        if (envelope == null || envelope.getType() == null) {
            return;
        }
        Map<String, Object> payload = envelope.getPayload() == null ? Map.of() : envelope.getPayload();
        try {
            switch (envelope.getType()) {
                case "review.decided" -> handleReview(payload);
                case "booking.created", "booking.cancelled", "booking.employer_decided" -> handleBooking(
                        envelope.getType(), payload);
                case "offer.created", "offer.lost" -> handleBooking(envelope.getType(), payload);
                default -> log.debug("Ignore event type {}", envelope.getType());
            }
        } catch (Exception e) {
            log.warn("Notification fan-out failed for {}: {}", envelope.getType(), e.getMessage());
        }
    }

    private void handleReview(Map<String, Object> payload) {
        UUID userId = uuid(payload.get("subjectUserId"));
        String decision = str(payload.get("decision"));
        String itemType = str(payload.get("itemType"));
        boolean approved = "approve".equals(decision);
        String title = approved ? "Good news — approved" : "Update on your review";
        String body = approved
                ? "Your " + itemType + " was approved."
                : "Your " + itemType + " was not approved (" + decision + ").";
        notifications.createFromEvent(userId, "review." + decision, title, body, payload);
    }

    private void handleBooking(String type, Map<String, Object> payload) {
        UUID userId = uuid(payload.get("workerId"));
        String title = switch (type) {
            case "booking.created" -> "Shift booking update";
            case "booking.cancelled" -> "Booking cancelled";
            case "booking.employer_decided" -> "Employer decision on your booking";
            case "offer.created" -> "New shift offer — respond within 10 minutes";
            case "offer.lost" -> "Shift was taken by another worker";
            default -> "Booking update";
        };
        notifications.createFromEvent(userId, type, title, title, payload);
    }

    private static UUID uuid(Object o) {
        if (o == null) {
            return null;
        }
        try {
            return UUID.fromString(o.toString());
        } catch (Exception e) {
            return null;
        }
    }

    private static String str(Object o) {
        return o == null ? "" : o.toString();
    }
}
