package com.ayanlab.accounting.domain;

import jakarta.persistence.*;
import java.time.Instant;
import java.util.HashSet;
import java.util.Set;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

/** v1'de tek işletme (id = 1). Çok kiracılılık sonraki sürümde. */
@Entity
@Table(name = "business")
@Getter
@Setter
@NoArgsConstructor
public class Business {

    @Id
    private Long id;

    @Column(nullable = false, length = 200)
    private String name;

    /** İşletmenin merkez eyaleti (ör. "CA"). */
    @Column(name = "state_code", nullable = false, length = 2)
    private String stateCode;

    @Column(nullable = false, length = 64)
    private String timezone = "America/New_York";

    /** Vergi tahsil yükümlülüğü olduğu eyaletler (nexus). */
    @ElementCollection
    @CollectionTable(name = "business_nexus_state", joinColumns = @JoinColumn(name = "business_id"))
    @Column(name = "state_code", length = 2)
    private Set<String> nexusStates = new HashSet<>();

    @Column(name = "created_at", nullable = false, updatable = false)
    private Instant createdAt = Instant.now();
}
