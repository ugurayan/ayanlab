package com.ayanlab.accounting.domain;

import jakarta.persistence.*;
import java.math.BigDecimal;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

/** Depo. name: resmi ad; displayName: listede görünen ad; address: adres satırı 1 (sokak). */
@Entity
@Table(name = "warehouse")
@Getter
@Setter
@NoArgsConstructor
public class Warehouse {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @Column(nullable = false, length = 200)
    private String name;

    @Column(name = "display_name", length = 200)
    private String displayName;

    @Column(length = 300)
    private String address;

    @Column(name = "address_line2", length = 200)
    private String addressLine2;

    @Column(length = 100)
    private String city;

    @Column(name = "state_code", length = 2)
    private String stateCode;

    @Column(name = "postal_code", length = 10)
    private String postalCode;

    @Column(name = "country_code", nullable = false, length = 2)
    private String countryCode = "US";

    @Column(name = "foreign_address", nullable = false)
    private boolean foreignAddress;

    @Column(precision = 9, scale = 6)
    private BigDecimal latitude;

    @Column(precision = 9, scale = 6)
    private BigDecimal longitude;

    @Column(name = "place_id", length = 256)
    private String placeId;

    @Column(length = 1000)
    private String description;

    /** Varsayılan depo. Şirkette aynı anda tek varsayılan depo bulunur (StockService yönetir). */
    @Column(name = "is_default", nullable = false)
    private boolean defaultWarehouse;

    @Column(nullable = false)
    private boolean active = true;

    /** Kısa depo kodu (benzersiz), örn. WH-001. Boşsa kayıt sonrası WH-<id> atanır. */
    @Column(length = 20, unique = true)
    private String code;

    /** OWN (kendi deposu), WAREHOUSE_ONLY (yalnızca depo), THIRD_PARTY (3PL), TRANSIT (transit/konsinye). */
    @Column(name = "warehouse_type", nullable = false, length = 20)
    private String warehouseType = "OWN";

    @Column(name = "contact_name", length = 100)
    private String contactName;

    @Column(name = "contact_phone", length = 20)
    private String contactPhone;

    /** true ise bu depodan stok yetersiz olsa bile çıkış yapılabilir (stok eksiye düşer). */
    @Column(name = "allow_negative_stock", nullable = false)
    private boolean allowNegativeStock;
}
