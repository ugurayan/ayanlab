package com.ayanlab.hrm.backend.domain.profile;

import com.ayanlab.hrm.backend.domain.DomainEntity;
import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.EnumType;
import jakarta.persistence.Enumerated;
import jakarta.persistence.Table;
import jakarta.persistence.UniqueConstraint;
import java.util.UUID;
import lombok.Getter;
import lombok.Setter;

@Getter
@Setter
@Entity
@Table(
        name = "ProfileNotificationPreference",
        uniqueConstraints =
                @UniqueConstraint(
                        name = "UK_ProfileNotificationPreference_profile_event",
                        columnNames = {"profileId", "eventType"}))
public class ProfileNotificationPreferenceEntity extends DomainEntity {

    @Column(name = "profileId", nullable = false)
    private UUID profileId;

    @Enumerated(EnumType.STRING)
    @Column(name = "eventType", nullable = false, length = 64)
    private ProfileNotificationEventType eventType;

    @Column(nullable = false)
    private boolean sms;

    @Column(nullable = false)
    private boolean email;

    /** Browser / mobile push (pull) notification. */
    @Column(name = "pullNotification", nullable = false)
    private boolean pullNotification;

    /** In-app / ProfileNotification inbox. */
    @Column(name = "internalMessage", nullable = false)
    private boolean internalMessage;
}
