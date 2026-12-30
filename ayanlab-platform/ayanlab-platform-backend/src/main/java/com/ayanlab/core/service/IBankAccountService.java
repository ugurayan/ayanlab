package com.ayanlab.core.service;

import com.ayanlab.core.dto.CoreContext;
import com.ayanlab.core.dto.request.BankAccountCreateRequest;
import com.ayanlab.core.dto.request.BankAccountUpdateRequest;
import com.ayanlab.core.entity.BankAccount;

import java.util.List;
import java.util.UUID;

/**
 * Contract (interface) for BankAccount operations. Controllers depend on this interface, not on the class, so the implementation can change without touching the controller. The method list is the operations other code may call. See the implementation class for the rules.
 *
 * @createdDate 2026-11-16
 * @updateDate 2026-12-10
 */
public interface IBankAccountService extends IBaseService<BankAccount> {
    List<BankAccount> listByProfile(UUID profileId, UUID appId, CoreContext context);

    BankAccount createFromRequest(BankAccountCreateRequest request, CoreContext context);

    BankAccount updateFromRequest(UUID id, BankAccountUpdateRequest request, CoreContext context);
}
