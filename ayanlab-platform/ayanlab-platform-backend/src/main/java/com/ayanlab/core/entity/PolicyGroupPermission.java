package com.ayanlab.core.entity;

import com.ayanlab.core.authz.AuthzChangeListener;

import jakarta.persistence.*;
import lombok.*;

import java.util.UUID;

@Entity
@EntityListeners(AuthzChangeListener.class)
@Table(
    name = "PolicyGroupPermission",
    schema = "core",
    uniqueConstraints = @UniqueConstraint(columnNames = {"policyGroupId", "permissionId"}),
    indexes = @Index(name = "idx_policy_group_perm_group", columnList = "policyGroupId")
)
/**
 * Links a policy group to one of its permissions.
 *
 * @createdDate 2026-11-14
 * @updateDate 2026-11-18
 */
@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class PolicyGroupPermission extends BaseEntity {

    @Column(nullable = false, name = "policyGroupId")
    private UUID policyGroupId;

    @Column(nullable = false, name = "permissionId")
    private UUID permissionId;
}
