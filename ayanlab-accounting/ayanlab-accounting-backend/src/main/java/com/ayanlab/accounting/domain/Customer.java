package com.ayanlab.accounting.domain;

import jakarta.persistence.*;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

@Entity
@Table(name = "customer")
@Getter
@Setter
@NoArgsConstructor
public class Customer {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @Column(nullable = false, length = 200)
    private String name;

    @Column(length = 200)
    private String email;

    /** Teslimat eyaleti: vergi bu eyalete göre belirlenir. */
    @Column(name = "ship_state", length = 2)
    private String shipState;

    @Column(name = "ship_city", length = 100)
    private String shipCity;

    @Column(name = "ship_zip", length = 10)
    private String shipZip;

    /** Yerel vergi bölgesi kodu (county/city). Boş = yalnızca eyalet oranı. */
    @Column(name = "locality_code", nullable = false, length = 64)
    private String localityCode = "";

    /** Muafiyet sertifika numarası. Dolu ise satış vergisiz faturalanır. */
    @Column(name = "exemption_certificate", length = 100)
    private String exemptionCertificate;
}
