package com.ayanlab.core.entity;

import jakarta.persistence.*;
import jakarta.validation.constraints.NotBlank;
import lombok.*;

import java.util.UUID;

@Entity
@Table(
    name = "BankCard",
    schema = "core",
    indexes = @Index(name = "idx_core_bank_card_profile", columnList = "profileId")
)
/**
 * A payment card of a profile. Only the cardholder name, brand, last four digits and expiry are stored,
 * with a token (tokenRef) for the full number. The full card number and CVV are never stored.
 *
 * @createdDate 2026-11-16
 * @updateDate 2026-11-18
 */
@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class BankCard extends BaseEntity {

    @Column(nullable = false, name = "appId")
    private UUID appId;

    @Column(nullable = false, name = "profileId")
    private UUID profileId;

    @NotBlank
    @Column(nullable = false, name = "cardholderName")
    private String cardholderName;

    @Column(name = "brand", length = 32)
    private String brand;

    @Column(name = "lastFour", length = 4)
    private String lastFour;

    @Column(name = "expiryMonth")
    private Integer expiryMonth;

    @Column(name = "expiryYear")
    private Integer expiryYear;

    @Column(name = "tokenRef")
    private String tokenRef;

    @Column(name = "isDefault")
    @Builder.Default
    private Boolean isDefault = false;
}