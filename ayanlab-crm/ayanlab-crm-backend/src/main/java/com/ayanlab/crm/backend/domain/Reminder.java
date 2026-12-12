package com.ayanlab.crm.backend.domain;

import jakarta.persistence.*;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;
import java.math.BigDecimal;
import java.time.Instant;
import java.time.LocalDate;
import java.util.UUID;
import com.ayanlab.crm.backend.domain.CrmEnums.*;

@Getter
@Setter
@NoArgsConstructor
@Entity
@Table(name = "crm_reminder")
public class Reminder extends CrmBaseEntity {

    @Column(nullable = false, length = 200)
    private String title;

    @Column(columnDefinition = "text")
    private String details;

    @Column(nullable = false)
    private Instant dueAt;

    @Enumerated(EnumType.STRING)
    private RecordType recordType;

    private UUID recordId;

    private Boolean done = false;
}
