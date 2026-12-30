package com.ayanlab.core.service;

import com.ayanlab.core.dto.CoreContext;
import com.ayanlab.core.dto.request.BankCardCreateRequest;
import com.ayanlab.core.dto.request.BankCardUpdateRequest;
import com.ayanlab.core.entity.BankCard;

import java.util.List;
import java.util.UUID;

/**
 * Contract (interface) for BankCard operations. Controllers depend on this interface, not on the class, so the implementation can change without touching the controller. The method list is the operations other code may call. See the implementation class for the rules.
 *
 * @createdDate 2026-11-16
 * @updateDate 2026-12-10
 */
public interface IBankCardService extends IBaseService<BankCard> {
    List<BankCard> listByProfile(UUID profileId, UUID appId, CoreContext context);

    BankCard createFromRequest(BankCardCreateRequest request, CoreContext context);

    BankCard updateFromRequest(UUID id, BankCardUpdateRequest request, CoreContext context);
}
