package com.ayanlab.crm.backend.domain;

import jakarta.persistence.*;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

/** Company-wide notification properties, editable by company administrators. One row per organization. */
@Getter
@Setter
@NoArgsConstructor
@Entity
@Table(name = "crm_notification_setting")
public class NotificationSetting extends CrmBaseEntity {

    /** How many days a new notification stays in the panel unless it is read first. */
    @Column(nullable = false)
    private Integer retentionDays = 7;
}
