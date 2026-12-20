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

/** Typed phone / e-mail / website / social entry; several per company or contact (Teamgram: Phone, Email, Website rows). */
@Getter
@Setter
@NoArgsConstructor
@Entity
@Table(name = "crm_contact_point")
public class ContactPoint extends CrmBaseEntity {

    @Enumerated(EnumType.STRING)
    @Column(nullable = false, length = 20)
    private RecordType ownerType;

    @Column(nullable = false)
    private UUID ownerId;

    @Enumerated(EnumType.STRING)
    @Column(nullable = false, length = 20)
    private ContactPointChannel channel;

    /** Free label such as Work, Mobile, Business, Personal, Main, Fax. */
    @Column(length = 40)
    private String label;

    @Column(nullable = false, length = 300)
    private String value;

    /** Country code prefix for phone numbers (e.g. +90). */
    @Column(length = 8)
    private String countryCode;

    @Column(length = 10)
    private String extension;

    private Boolean primaryPoint = false;
}
