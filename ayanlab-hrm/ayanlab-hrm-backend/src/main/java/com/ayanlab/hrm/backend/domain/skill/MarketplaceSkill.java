package com.ayanlab.hrm.backend.domain.skill;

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
@Table(name = "MarketplaceSkill")
public class MarketplaceSkill extends DomainEntity {

    @Column(nullable = false)
    private String name;

    @Column(name = "categoryId")
    private UUID categoryId;

    @Column(name = "tasksCount")
    private int tasksCount;
}
