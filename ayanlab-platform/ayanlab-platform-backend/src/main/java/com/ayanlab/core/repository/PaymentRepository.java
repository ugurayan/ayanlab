package com.ayanlab.core.repository;

import com.ayanlab.core.enums.PaymentStatusEnum;
import com.ayanlab.core.entity.Payment;
import org.springframework.data.jpa.repository.JpaRepository;

import java.util.List;
import java.util.Optional;
import java.util.UUID;

/**
 * Database access for payments. Finds a payment by provider transaction id, and lists payments by app,
 * invoice and status, newest first.
 *
 * @createdDate 2026-11-14
 * @updateDate 2026-11-25
 */
public interface PaymentRepository extends JpaRepository<Payment, UUID> {

    Optional<Payment> findByTransactionId(UUID transactionId);

    List<Payment> findByAppIdOrderByCreatedAtDesc(UUID appId);

    List<Payment> findByInvoiceIdOrderByCreatedAtDesc(UUID invoiceId);

    List<Payment> findByAppIdAndStatusOrderByCreatedAtDesc(UUID appId, PaymentStatusEnum status);
}
