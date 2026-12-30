package com.ayanlab.core.entity;

import jakarta.persistence.*;
import lombok.*;

import java.util.UUID;

@Entity
@Table(name = "ProfileUserType", schema = "core",
       uniqueConstraints = @UniqueConstraint(columnNames = {"profileId", "userTypeId"}))
/**
 * Assigns a user type to a profile.
 *
 * @createdDate 2026-05-14
 * @updateDate 2026-11-18
 */
@Getter @Setter @NoArgsConstructor @AllArgsConstructor @Builder
public class ProfileUserType extends BaseEntity {

//    @ManyToOne(fetch = FetchType.LAZY)
//    @JoinColumn(name = "profileId", nullable = false)
//    private UserProfile profile;
    @Column(nullable = false, name = "profileId")
    private UUID profileId;


    @Column(nullable = false, name = "userTypeId")
    private UUID userTypeId;
}
