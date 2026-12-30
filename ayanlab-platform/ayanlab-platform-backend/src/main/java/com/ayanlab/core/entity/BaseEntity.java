package com.ayanlab.core.entity;

import com.fasterxml.jackson.annotation.JsonIgnore;
import com.fasterxml.jackson.annotation.JsonProperty;
import jakarta.persistence.*;
import lombok.*;
import org.springframework.data.annotation.CreatedBy;
import org.springframework.data.annotation.CreatedDate;
import org.springframework.data.annotation.LastModifiedBy;
import org.springframework.data.annotation.LastModifiedDate;
import org.springframework.data.domain.Persistable;
import org.springframework.data.jpa.domain.support.AuditingEntityListener;

import java.time.Instant;
import java.util.UUID;

/**
 * Common base class of all database entities.
 *
 * Fields: id (UUID, assigned by the application), createdAt, updatedAt, createdBy, updatedBy, isActive (soft
 * delete flag), and approvedBy and approvedAt (for records that need approval). Audit fields are filled by
 * BaseMapper and by JPA auditing.
 * Why: every table gets the same audit trail and soft-delete flag without repeating the fields.
 * Note: it implements Spring Data's Persistable, so new rows are inserted with persist() even when the id
 * is already set. markNew() marks an entity as new before it is saved.
 *
 * @createdDate 2026-05-14
 * @updateDate 2026-12-12
 */
@MappedSuperclass
@EntityListeners(AuditingEntityListener.class)
@Getter
@Setter
public abstract class BaseEntity implements Persistable<UUID> {

    @Id
    private UUID id;

    @CreatedDate
    @JsonProperty("createdAt")
    @Column(updatable = false, name = "createdAt")
    private Instant createdAt;

    @LastModifiedDate
    @JsonProperty("updatedAt")
    @Column(updatable = true, name = "updatedAt")
    private Instant updatedAt;

    @CreatedBy
    @JsonProperty("createdBy")
    @Column(updatable = false, name = "createdBy")
    private UUID createdBy;

    @LastModifiedBy
    @JsonProperty("updatedBy")
    @Column(updatable = false, name = "updatedBy")
    private UUID updatedBy;

    @JsonProperty("isActive")
    @Column(name = "isActive")
    private Boolean isActive = true;

    @JsonProperty("isDeleted")
    @Column(name = "isDeleted")
    private Boolean isDeleted = false;

    @JsonProperty("isApproved")
    @Column(name = "isApproved")
    private Boolean isApproved = false;

    @JsonProperty("approvedBy")
    @Column(name = "approvedBy")
    private UUID approvedBy;

    @JsonProperty("approvedAt")
    @Column(name = "approvedAt")
    private Instant approvedAt;

    /**
     * True until first persist/load. Required because ids are assigned in-app before save.
     */
    @Transient
    @JsonIgnore
    @Getter(AccessLevel.NONE)
    @Setter(AccessLevel.NONE)
    private boolean newEntity = true;

    @Override
    @JsonIgnore
    public boolean isNew() {
        return newEntity;
    }

    @PrePersist
    @PostLoad
    void markNotNew() {
        this.newEntity = false;
    }

    /** Call when constructing a brand-new aggregate that already has an id. */
    public void markNew() {
        this.newEntity = true;
    }
}
