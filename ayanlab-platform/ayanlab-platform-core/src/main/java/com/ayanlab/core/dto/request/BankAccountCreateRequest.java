package com.ayanlab.core.dto.request;

import com.ayanlab.core.enums.BankAccountTypeEnum;
import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.NotNull;
import java.util.UUID;

/**
 * Body for adding a bank account to a profile: currency, nickname, whether it is the default, and
 * the owning profile id. Validated with Bean Validation (annotations) on the request.
 *
 * @createdDate 2026-12-10
 * @updateDate 2026-12-10
 */
public record BankAccountCreateRequest(
    @NotBlank String bankName,
    @NotBlank String accountName,
    @NotBlank String routingNumber,
    @NotBlank String accountNumber,
    @NotNull BankAccountTypeEnum accountType,
    String currency,
    String nickname,
    Boolean isDefault,
    UUID profileId
) {}
