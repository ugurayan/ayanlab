package com.ayanlab.core.dto.request;

import com.ayanlab.core.enums.BankAccountTypeEnum;

/**
 * Body for updating a bank account: bank name, account name, account type (checking or savings),
 * currency, nickname and default flag.
 *
 * @createdDate 2026-12-10
 * @updateDate 2026-12-10
 */
public record BankAccountUpdateRequest(
    String bankName,
    String accountName,
    BankAccountTypeEnum accountType,
    String currency,
    String nickname,
    Boolean isDefault
) {}
