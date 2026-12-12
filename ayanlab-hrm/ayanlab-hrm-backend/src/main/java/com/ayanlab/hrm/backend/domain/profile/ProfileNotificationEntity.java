package com.ayanlab.hrm.backend.domain.profile;

import com.ayanlab.hrm.backend.domain.DomainEntity;
import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.Table;
import java.time.Instant;
import java.util.UUID;
import lombok.Getter;
import lombok.Setter;
import org.hibernate.annotations.JdbcTypeCode;
import org.hibernate.type.SqlTypes;

@Getter
@Setter
@Entity
@Table(name = "ProfileNotification")
public class ProfileNotificationEntity extends DomainEntity {

    @Column(name = "profileId", nullable = false)
    private UUID profileId;

    /** e.g. registered | pending_approval | email_verified | sms_verified | login */
    @Column(nullable = false, length = 64)
    private String kind;

    @Column(nullable = false)
    private String title;

    @Column(columnDefinition = "text")
    private String body;

    @JdbcTypeCode(SqlTypes.JSON)
    @Column(columnDefinition = "jsonb")
    private String payloadJson;

    @Column(name = "readAt")
    private Instant readAt;
}
