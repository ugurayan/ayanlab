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

    /** BUSINESS (LLC, Inc., vb. tüm şirketler) veya INDIVIDUAL. */
    @Column(name = "customer_type", nullable = false, length = 12)
    private String customerType = "BUSINESS";

    /** Yasal şirket unvanı (BUSINESS için zorunlu). */
    @Column(name = "company_name", length = 200)
    private String companyName;

    /** EIN (işletme, 9 hane) veya SSN (kişi, 9 hane). Yalnızca rakamlar saklanır. */
    @Column(name = "tax_id", length = 9)
    private String taxId;

    @Column(length = 30)
    private String phone;

    @Column(name = "address_line1", length = 200)
    private String addressLine1;

    /** Adres ABD dışında. Dolu ise eyalet ve posta kodu zorunlu değildir. */
    @Column(name = "foreign_address", nullable = false)
    private boolean foreignAddress;

    /** Pasif müşteri listede kalır; yeni belgede seçimi engelleyen kural henüz yok (TODO). */
    @Column(nullable = false)
    private boolean active = true;

    /** Varsayılan belge para birimi (ISO 4217). */
    @Column(name = "currency_code", nullable = false, length = 3)
    private String currencyCode = "USD";

    /** Kur tipi: BUY (alış) veya SELL (satış). */
    @Column(name = "rate_type", nullable = false, length = 4)
    private String rateType = "SELL";
}
