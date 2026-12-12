package com.ayanlab.hrm.backend.domain.onboarding;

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
@Table(name = "OnboardingStep")
public class OnboardingStepEntity extends DomainEntity {

    @Column(name = "workerId", nullable = false)
    private UUID workerId;

    /** identity | tax_stub | emergency | market_pack */
    @Column(nullable = false)
    private String code;

    private String title;

    @Column(columnDefinition = "text")
    private String description;

    /** pending | submitted | approved | rejected */
    private String status = "pending";

    @Column(name = "payloadKey")
    private String payloadKey;
}
