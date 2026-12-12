package com.ayanlab.crm.backend.domain;

import java.util.UUID;
import jakarta.persistence.*;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

@Getter
@Setter
@NoArgsConstructor
@Entity
@Table(name = "crm_post")
public class Post extends CrmBaseEntity {

    @Column(nullable=false, columnDefinition = "text")
    private String body;

    private UUID authorProfileId;

    @Column(length = 20)
    private String relatedType;

    private UUID relatedId;

    private Boolean pinned = false;

}
