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
@Table(name = "Referral")
public class ReferralEntity extends DomainEntity {

    @Column(name = "referrerId", nullable = false)
    private UUID referrerId;

    /** business | friend */
    private String kind;

    @Column(unique = true, nullable = false)
    private String code;

    /** pending | earned | paid_stub */
    private String status = "pending";

    @Column(name = "referredOrgId")
    private UUID referredOrgId;

    @Column(name = "rewardCents")
    private Long rewardCents = 15000L;
}
