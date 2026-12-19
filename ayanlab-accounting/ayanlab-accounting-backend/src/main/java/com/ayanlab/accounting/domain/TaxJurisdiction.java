package com.ayanlab.accounting.domain;

import jakarta.persistence.*;
import java.math.BigDecimal;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

@Entity
@Table(name = "tax_jurisdiction")
@Getter
@Setter
@NoArgsConstructor
public class TaxJurisdiction {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @Column(name = "state_code", nullable = false, length = 2)
    private String stateCode;

    /** Boş = eyalet seviyesi. Dolu = county/city seviyesi. */
    @Column(name = "locality_code", nullable = false, length = 64)
    private String localityCode = "";

    @Column(nullable = false, length = 200)
    private String name;

    @Column(name = "economic_nexus_threshold", precision = 14, scale = 2)
    private BigDecimal economicNexusThreshold;

    @Column(name = "source_url", length = 500)
    private String sourceUrl;

    @Column(nullable = false)
    private boolean verified;
}
