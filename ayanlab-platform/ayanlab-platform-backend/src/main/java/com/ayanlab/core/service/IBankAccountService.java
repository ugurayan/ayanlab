package com.ayanlab.core.service;

import com.ayanlab.core.dto.CoreContext;
import com.ayanlab.core.dto.request.BankAccountCreateRequest;
import com.ayanlab.core.dto.request.BankAccountUpdateRequest;
import com.ayanlab.core.entity.BankAccount;

import java.util.List;
import java.util.UUID;

public interface IBankAccountService extends IBaseService<BankAccount> {
    List<BankAccount> listByProfile(UUID profileId, UUID appId, CoreContext context);

    BankAccount createFromRequest(BankAccountCreateRequest request, CoreContext context);

    BankAccount updateFromRequest(UUID id, BankAccountUpdateRequest request, CoreContext context);
}
