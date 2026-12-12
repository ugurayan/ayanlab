package com.ayanlab.hrm.backend.domain.job;

import com.ayanlab.hrm.backend.domain.DomainEntity;
import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.Table;
import java.time.Instant;
import java.util.UUID;
import lombok.Getter;
import lombok.Setter;

@Getter
@Setter
@Entity
@Table(name = "MarketplaceJobPosting")
public class MarketplaceJobPosting extends DomainEntity {

    private String title;

    @Column(name = "employerName")
    private String employerName;

    private String location;

    @Column(name = "employmentType")
    private String employmentType;

    @Column(name = "postedAt")
    private Instant postedAt = Instant.now();

    private Double miles;

    @Column(name = "isInterview")
    private boolean interview;

    @Column(name = "easyApply")
    private boolean easyApply;

    /** open | closed */
    private String status = "open";

    @Column(name = "orgId")
    private UUID orgId;
}
