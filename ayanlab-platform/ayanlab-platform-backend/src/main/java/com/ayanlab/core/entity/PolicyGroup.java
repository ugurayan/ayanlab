package com.ayanlab.core.entity;

import com.ayanlab.core.authz.AuthzChangeListener;

import jakarta.persistence.*;
import jakarta.validation.constraints.NotBlank;
import lombok.*;

import java.util.UUID;

@Entity
@EntityListeners(AuthzChangeListener.class)
@Table(
    name = "PolicyGroup",
    schema = "core",
    uniqueConstraints = @UniqueConstraint(columnNames = {"appId", "code"}),
    indexes = @Index(name = "idx_policy_group_app", columnList = "appId")
)
/**
 * A named set of permissions for an app (for example "Sales reader"). Roles and profiles get policy groups.
 * Changing a group bumps the app's authorization version.
 *
 * @createdDate 2026-11-14
 * @updateDate 2026-11-18
 */
@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class PolicyGroup extends BaseEntity {

    @Column(nullable = false, name = "appId")
    private UUID appId;

    @NotBlank
    @Column(nullable = false)
    private String code;

    @NotBlank
    @Column(nullable = false)
    private String name;

    @Column(columnDefinition = "text")
    private String description;
}
