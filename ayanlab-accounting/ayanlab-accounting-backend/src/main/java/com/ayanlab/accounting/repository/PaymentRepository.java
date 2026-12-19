package com.ayanlab.accounting.repository;

import com.ayanlab.accounting.domain.Payment;
import java.math.BigDecimal;
import java.time.LocalDate;
import java.util.List;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;

public interface PaymentRepository extends JpaRepository<Payment, Long> {
    List<Payment> findByInvoiceIdOrderByPaidOnAsc(Long invoiceId);

    @Query("select coalesce(sum(p.amount), 0) from Payment p "
            + "where p.accountId = :account and p.paidOn between :from and :to")
    BigDecimal sumForAccount(@Param("account") Long account, @Param("from") LocalDate from, @Param("to") LocalDate to);

    @Query("select coalesce(sum(p.amount), 0) from Payment p where p.paidOn between :from and :to")
    BigDecimal sumBetween(@Param("from") LocalDate from, @Param("to") LocalDate to);
}
