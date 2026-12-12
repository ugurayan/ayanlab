package com.ayanlab.hrm.backend.domain.config;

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
@Table(name = "ConfigChange")
public class ConfigChangeEntity extends DomainEntity {

    @Column(name = "proposerId", nullable = false)
    private UUID proposerId;

    @Column(name = "approverId")
    private UUID approverId;

    /** pending_approval | approved | rejected */
    private String status = "pending_approval";

    /** JSON array of {key,value,type,displayName} */
    @Column(columnDefinition = "text", nullable = false)
    private String snapshotJson;

    @Column(columnDefinition = "text")
    private String note;
}
