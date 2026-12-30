package com.ayanlab.core.service;

import com.ayanlab.core.enums.TransactionStatusEnum;
import com.ayanlab.core.entity.Transaction;

import java.util.List;
import java.util.Optional;
import java.util.UUID;

/**
 * Contract (interface) for Transaction operations. Controllers depend on this interface, not on the class, so the implementation can change without touching the controller. The method list is the operations other code may call. See the implementation class for the rules.
 *
 * @createdDate 2026-11-14
 * @updateDate 2026-11-25
 */
public interface ITransactionService extends IBaseService<Transaction> {

    Optional<Transaction> findByIdempotencyKey(UUID appId, String idempotencyKey);

    List<Transaction> listByApp(UUID appId, TransactionStatusEnum status);

    List<Transaction> listByProfile(UUID profileId);
}
