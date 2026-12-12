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
@Table(name = "crm_tag")
public class TagCatalog extends CrmBaseEntity {

    @Column(nullable = false, length = 60)
    private String name;

    @Column(length = 16)
    private String color = "#7C8B99";
}
