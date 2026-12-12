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
@Table(name = "crm_member")
public class Member extends CrmBaseEntity {

    @Column(nullable = false, unique = true)
    private UUID profileId;

    @Column(length = 160)
    private String displayName;

    @Column(length = 200)
    private String email;

    @Column(length = 120)
    private String jobTitle;

    private UUID departmentId;

    private Boolean active = true;

    /** Access profile limiting which CRM modules this member can open; null means unrestricted. */
    private UUID accessProfileId;
}
