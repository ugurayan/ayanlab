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

/** Named date on a contact or company (Teamgram: "Special dates", e.g. birthday). */
@Getter
@Setter
@NoArgsConstructor
@Entity
@Table(name = "crm_special_date")
public class SpecialDate extends CrmBaseEntity {

    @Enumerated(EnumType.STRING)
    @Column(nullable = false, length = 20)
    private RecordType ownerType;

    @Column(nullable = false)
    private UUID ownerId;

    @Column(nullable = false, length = 80)
    private String label;

    @Column(nullable = false)
    private LocalDate dateValue;
}
