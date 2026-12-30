package com.ayanlab.core.repository;

import com.ayanlab.core.enums.TransactionStatusEnum;
import com.ayanlab.core.entity.Transaction;
import org.springframework.data.jpa.repository.JpaRepository;

import java.util.List;
import java.util.Optional;
import java.util.UUID;

/**
 * Database access for payment transactions. Finds a transaction by its idempotency key within an app, so a
 * repeated request can be recognised, and lists transactions by app, profile and status.
 *
 * @createdDate 2026-11-14
 * @updateDate 2026-11-25
 */
public interface TransactionRepository extends JpaRepository<Transaction, UUID> {

    Optional<Transaction> findByAppIdAndIdempotencyKey(UUID appId, String idempotencyKey);

    List<Transaction> findByAppIdOrderByCreatedAtDesc(UUID appId);

    List<Transaction> findByProfileIdOrderByCreatedAtDesc(UUID profileId);

    List<Transaction> findByAppIdAndStatusOrderByCreatedAtDesc(UUID appId, TransactionStatusEnum status);
}
