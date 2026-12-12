package com.ayanlab.hrm.backend.domain.attire;

import com.ayanlab.hrm.backend.domain.DomainEntity;
import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.Table;
import lombok.Getter;
import lombok.Setter;

@Getter
@Setter
@Entity
@Table(name = "AttireType")
public class AttireTypeEntity extends DomainEntity {

    @Column(nullable = false)
    private String name;

    @Column(columnDefinition = "text")
    private String description;

    @Column(name = "exampleImageKey")
    private String exampleImageKey;
}
