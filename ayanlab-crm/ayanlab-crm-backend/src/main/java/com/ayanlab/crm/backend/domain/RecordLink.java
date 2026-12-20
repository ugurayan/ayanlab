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

/**
 * Many-to-many link between two records, e.g. opportunity -> other related contacts/companies,
 * opportunity -> related products, contract -> other relations (Teamgram "Other relations").
 */
@Getter
@Setter
@NoArgsConstructor
@Entity
@Table(name = "crm_record_link")
public class RecordLink extends CrmBaseEntity {

    @Enumerated(EnumType.STRING)
    @Column(nullable = false, length = 20)
    private RecordType sourceType;

    @Column(nullable = false)
    private UUID sourceId;

    @Enumerated(EnumType.STRING)
    @Column(nullable = false, length = 20)
    private RecordType targetType;

    @Column(nullable = false)
    private UUID targetId;

    /** Optional role of the target, e.g. "Decision maker", "Referrer". */
    @Column(length = 80)
    private String role;
}
