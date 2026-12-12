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
@Table(name = "crm_contact")
public class Contact extends CrmBaseEntity {

    @Column(nullable = false, length = 100)
    private String firstName;

    @Column(length = 100)
    private String lastName;

    @Column(length = 120)
    private String jobTitle;

    @Column(length = 200)
    private String email;

    @Column(length = 40)
    private String mobile;

    @Column(length = 40)
    private String whatsapp;

    @Column(length = 40)
    private String workPhone;

    @Column(length = 40)
    private String fax;

    @Column(length = 200)
    private String website;

    @Column(length = 200)
    private String addressLine1;

    @Column(length = 120)
    private String city;

    @Column(length = 60)
    private String state;

    @Column(length = 20)
    private String postalCode;

    @Column(length = 80)
    private String country;

    @Column(columnDefinition = "text")
    private String description;

    @Column(length = 60)
    private String externalId;

    private Boolean starred = false;

    private Integer paymentDueDays;

    private UUID companyId;
}
