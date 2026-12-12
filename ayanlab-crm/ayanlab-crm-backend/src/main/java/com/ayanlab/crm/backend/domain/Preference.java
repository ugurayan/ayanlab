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
@Table(name = "crm_preference")
public class Preference extends CrmBaseEntity {

    @Column(nullable = false, length = 100)
    private String prefKey;

    @Column(columnDefinition = "text")
    private String prefValue;
}
