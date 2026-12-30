package com.ayanlab.core.entity;

import com.ayanlab.core.enums.BankAccountTypeEnum;
import jakarta.persistence.*;
import jakarta.validation.constraints.NotBlank;
import lombok.*;

import java.util.UUID;

@Entity
@Table(
    name = "BankAccount",
    schema = "core",
    indexes = @Index(name = "idx_core_bank_account_profile", columnList = "profileId")
)
/**
 * A bank account of a profile for payouts. Only masked account and routing numbers are stored, and the
 * real details are held by a token (tokenRef). Currency defaults to USD and the account is not the default
 * until chosen.
 *
 * @createdDate 2026-11-14
 * @updateDate 2026-12-10
 */
@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class BankAccount extends BaseEntity {

    @Column(nullable = false, name = "appId")
    private UUID appId;

    @Column(nullable = false, name = "profileId")
    private UUID profileId;

    @NotBlank
    @Column(nullable = false, name = "bankName")
    private String bankName;

    @NotBlank
    @Column(nullable = false, name = "accountName")
    private String accountName;

    @Enumerated(EnumType.STRING)
    @Column(name = "accountType", length = 16)
    @Builder.Default
    private BankAccountTypeEnum accountType = BankAccountTypeEnum.CHECKING;

    @Column(name = "nickname")
    private String nickname;

    @Column(name = "accountNumberMasked")
    private String accountNumberMasked;

    @Column(name = "routingNumberMasked")
    private String routingNumberMasked;

    @Column(name = "tokenRef")
    private String tokenRef;

    @Column(name = "currency", length = 8)
    @Builder.Default
    private String currency = "USD";

    @Column(name = "balanceCents")
    @Builder.Default
    private Long balanceCents = 0L;

    @Column(name = "isDefault")
    @Builder.Default
    private Boolean isDefault = false;
}