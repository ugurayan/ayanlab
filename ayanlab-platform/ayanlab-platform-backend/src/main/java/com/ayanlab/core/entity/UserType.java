package com.ayanlab.core.entity;

import jakarta.persistence.*;
import lombok.*;

/**
 * A kind of user, reference data (code, name, description), for example used to classify profiles.
 *
 * @createdDate 2026-05-14
 * @updateDate 2026-11-18
 */
@Entity
@Table(name = "UserType", schema = "core")
@Getter @Setter @NoArgsConstructor @AllArgsConstructor @Builder
public class UserType extends BaseEntity {

    @Column(nullable = false, unique = true)
    private String code;

    @Column(nullable = false)
    private String name;

    private String description;
}

