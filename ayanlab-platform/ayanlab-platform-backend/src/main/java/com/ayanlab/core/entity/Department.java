package com.ayanlab.core.entity;

import jakarta.persistence.*;
import lombok.*;

import java.util.UUID;

/**
 * A department inside an organisation (code, name, description). Indexed by organisation for fast lookup.
 *
 * @createdDate 2026-11-16
 * @updateDate 2026-11-18
 */
@Entity
@Table(name = "Department", schema = "core", indexes = @Index(name = "idx_department_org", columnList = "organizationId"))
@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class Department extends BaseEntity {

    @Column(nullable = false, name = "code")
    private String code;

    @Column(nullable = false, name = "name")
    private String name;

    @Column(name = "description", length = 1024)
    private String description;

    @Column(name = "organizationId")
    private UUID organizationId;

    @Column(name = "appId")
    private UUID appId;
}