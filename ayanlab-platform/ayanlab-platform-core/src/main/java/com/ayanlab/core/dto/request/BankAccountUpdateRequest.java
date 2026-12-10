package com.ayanlab.core.dto.request;

import com.ayanlab.core.enums.BankAccountTypeEnum;

public record BankAccountUpdateRequest(
    String bankName,
    String accountName,
    BankAccountTypeEnum accountType,
    String currency,
    String nickname,
    Boolean isDefault
) {}
