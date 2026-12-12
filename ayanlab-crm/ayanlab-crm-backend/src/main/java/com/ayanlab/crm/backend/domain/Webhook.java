package com.ayanlab.crm.backend.domain;

import jakarta.persistence.*;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

@Getter
@Setter
@NoArgsConstructor
@Entity
@Table(name = "crm_webhook")
public class Webhook extends CrmBaseEntity {

    @Column(nullable=false, length = 200)
    private String name;

    @Column(nullable=false, length = 500)
    private String url;

    @Column(nullable=false, length = 60)
    private String eventType;

    private Boolean active = true;

}
