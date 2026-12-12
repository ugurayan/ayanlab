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
@Table(name = "crm_post_like")
public class PostLike extends CrmBaseEntity {

    @Column(nullable=false)
    private UUID postId;

    @Column(nullable=false)
    private UUID profileId;

}
