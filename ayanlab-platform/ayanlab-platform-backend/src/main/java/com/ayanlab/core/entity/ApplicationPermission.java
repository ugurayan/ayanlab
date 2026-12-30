package com.ayanlab.core.entity;

import jakarta.persistence.*;
import lombok.*;

import java.util.UUID;

@Entity
@Table(
        name = "ApplicationPermission",
        schema = "core",
       uniqueConstraints = @UniqueConstraint(columnNames = {"appId", "permissionId"}))
/**
 * Links an application to a permission it declares.
 *
 * @createdDate 2026-05-14
 * @updateDate 2026-11-18
 */
@Getter @Setter @NoArgsConstructor @AllArgsConstructor @Builder
public class ApplicationPermission extends BaseEntity {

//    @ManyToOne(fetch = FetchType.LAZY)
//    @JoinColumn(name = "appId", nullable = false)
//    private App app;
    @Column(nullable = false, name = "appId")
    private UUID appId;

//    @ManyToOne(fetch = FetchType.LAZY)
//    @JoinColumn(name = "permissionId", nullable = false)
//    private Permission permission;
    @Column(nullable = false, name = "permissionId")
    private UUID permissionId;
}
