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

/** Trigger / condition / action rule (Teamgram: Automation module). */
@Getter
@Setter
@NoArgsConstructor
@Entity
@Table(name = "crm_automation")
public class Automation extends CrmBaseEntity {

    @Column(nullable = false, length = 200)
    private String name;

    /** Record event that starts the rule, e.g. OPPORTUNITY_STAGE_CHANGED, ACTIVITY_OVERDUE. */
    @Column(nullable = false, length = 60)
    private String trigger;

    /** JSON array of conditions. */
    @Column(columnDefinition = "text")
    private String conditionsJson;

    /** JSON array of actions. */
    @Column(columnDefinition = "text")
    private String actionsJson;

    private Boolean active = true;
}
