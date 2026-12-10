package com.ayanlab.core.dto.request;

import com.ayanlab.core.enums.BankAccountTypeEnum;
import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.NotNull;
import java.util.UUID;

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
