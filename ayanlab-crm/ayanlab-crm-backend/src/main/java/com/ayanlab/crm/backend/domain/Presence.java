package com.ayanlab.crm.backend.domain;

import java.time.Instant;
import java.util.UUID;
import jakarta.persistence.*;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

/** Last activity of a member, refreshed by a heartbeat from the web and mobile apps. */
@Getter
@Setter
@NoArgsConstructor
@Entity
@Table(name = "crm_presence")
public class Presence {

    @Id
    private UUID profileId;

    @Column(nullable = false)
    private UUID orgId;

    @Column(nullable = false)
    private Instant lastSeenAt;

    /** Status the member chose: AVAILABLE, BUSY, IN_MEETING or NOT_AVAILABLE. Null means AVAILABLE. */
    @Column(length = 20)
    private String status;
}
