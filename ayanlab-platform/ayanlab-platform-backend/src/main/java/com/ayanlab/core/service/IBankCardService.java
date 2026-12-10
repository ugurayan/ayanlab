package com.ayanlab.core.service;

import com.ayanlab.core.dto.CoreContext;
import com.ayanlab.core.dto.request.BankCardCreateRequest;
import com.ayanlab.core.dto.request.BankCardUpdateRequest;
import com.ayanlab.core.entity.BankCard;

import java.util.List;
import java.util.UUID;

public interface IBankCardService extends IBaseService<BankCard> {
    List<BankCard> listByProfile(UUID profileId, UUID appId, CoreContext context);

    BankCard createFromRequest(BankCardCreateRequest request, CoreContext context);

    BankCard updateFromRequest(UUID id, BankCardUpdateRequest request, CoreContext context);
}
