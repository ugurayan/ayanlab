package com.ayanlab.core.service;

import com.ayanlab.core.enums.PaymentStatusEnum;
import com.ayanlab.core.entity.Payment;

import java.util.List;
import java.util.Optional;
import java.util.UUID;

/**
 * Contract (interface) for Payment operations. Controllers depend on this interface, not on the class, so the implementation can change without touching the controller. The method list is the operations other code may call. See the implementation class for the rules.
 *
 * @createdDate 2026-11-14
 * @updateDate 2026-11-25
 */
public interface IPaymentService extends IBaseService<Payment> {

    Optional<Payment> findByTransactionId(UUID transactionId);

    List<Payment> listByApp(UUID appId, PaymentStatusEnum status);

    List<Payment> listByInvoice(UUID invoiceId);
}
