package com.ayanlab.hrm.backend.domain.referral;

import com.ayanlab.hrm.backend.domain.DomainEntity;
import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.Table;
import java.util.UUID;
import lombok.Getter;
import lombok.Setter;

@Getter
@Setter
@Entity
@Table(name = "BusinessSuggestion")
public class BusinessSuggestionEntity extends DomainEntity {

    @Column(name = "workerId", nullable = false)
    private UUID workerId;

    @Column(nullable = false)
    private String name;

    @Column(nullable = false)
    private String address;

    private String contact;

    @Column(columnDefinition = "text")
    private String notes;

    /** pending_review | approved | rejected */
    private String status = "pending_review";

    @Column(name = "reviewItemId")
    private UUID reviewItemId;
}
