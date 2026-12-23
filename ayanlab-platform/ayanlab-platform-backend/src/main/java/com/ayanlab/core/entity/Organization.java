package com.ayanlab.core.entity;

import jakarta.persistence.Entity;
import jakarta.persistence.FetchType;
import jakarta.persistence.OneToMany;
import jakarta.persistence.Table;
import lombok.*;
import jakarta.validation.constraints.NotBlank;
import com.ayanlab.core.enums.OrganizationEntityType;
import jakarta.persistence.EnumType;
import jakarta.persistence.Enumerated;

import java.time.Instant;
import java.util.UUID;
import java.util.HashSet;
import java.util.Set;

/**
 * A company or group that owns profiles, members, departments and subscriptions. Identified by code and name.
 *
 * @createdDate 2026-05-14
 * @updateDate 2026-11-18
 */
@Entity
@Table(name = "Organization", schema = "core")
@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class Organization extends BaseEntity {

    @NotBlank
    private String name;

    @NotBlank
    private String code;

    private String description;

    // Company profile (US). Filled by the organisation admin before submission.
    private String legalName;
    private String dbaName;
    @Enumerated(EnumType.STRING)
    private OrganizationEntityType entityType;
    private String ein;
    private String stateOfFormation;
    private String addressLine1;
    private String addressLine2;
    private String city;
    private String stateCode;
    private String postalCode;
    private String businessPhone;
    private String businessEmail;
    private String websiteUrl;
    private String industry;
    private String ownerName;
    private String ownerTitle;
    private Integer ownerOwnershipPercent;

    // Legal acceptances, stamped when the profile is saved.
    private Instant termsAcceptedAt;
    private Instant privacyAcceptedAt;
    private Instant eSignAcceptedAt;
    private Instant communicationsAcceptedAt;
    private Instant accuracyCertifiedAt;
    private UUID acceptedByUserId;
    private Instant profileCompletedAt;

//    @OneToMany(mappedBy = "organization", fetch = FetchType.LAZY)
//    @Builder.Default
//    private Set<ApplicationOrganization> applicationOrganizations = new HashSet<>();
//
//    @OneToMany(mappedBy = "organization", fetch = FetchType.LAZY)
//    @Builder.Default
//    private Set<OrganizationUser> organizationUsers = new HashSet<>();
}
