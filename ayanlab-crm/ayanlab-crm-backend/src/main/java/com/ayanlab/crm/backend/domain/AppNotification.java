package com.ayanlab.crm.backend.domain;

import java.time.Instant;
import java.util.UUID;
import jakarta.persistence.*;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

/** In-app notification shown in the top-right panel of web and mobile. Hidden once read or after expiry. */
@Getter
@Setter
@NoArgsConstructor
@Entity
@Table(name = "crm_app_notification")
public class AppNotification extends CrmBaseEntity {

    @Column(nullable = false)
    private UUID recipientProfileId;

    @Column(nullable = false, length = 40)
    private String kind;

    @Column(nullable = false, length = 200)
    private String title;

    @Column(columnDefinition = "text")
    private String body;

    /** Page key the notification opens, e.g. "activities" or "messages". */
    @Column(length = 60)
    private String link;

    /** After this instant the notification leaves the panel. */
    @Column(nullable = false)
    private Instant expiresAt;

    private Instant readAt;
}
