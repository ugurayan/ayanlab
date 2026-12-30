package com.ayanlab.accounting.repository;

import com.ayanlab.accounting.domain.ExpensePayment;
import java.time.LocalDate;
import java.util.List;
import java.util.Optional;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;

public interface ExpensePaymentRepository extends JpaRepository<ExpensePayment, Long> {
    List<ExpensePayment> findByExpenseIdOrderByPaidOnAscIdAsc(Long expenseId);

    List<ExpensePayment> findByPaidOnBetweenOrderByPaidOnAsc(LocalDate from, LocalDate to);

    @org.springframework.data.jpa.repository.Query("select coalesce(sum(p.amount), 0) from ExpensePayment p"
            + " where p.accountId = :account and p.paidOn between :from and :to")
    java.math.BigDecimal sumForAccount(@org.springframework.data.repository.query.Param("account") Long account,
            @org.springframework.data.repository.query.Param("from") LocalDate from,
            @org.springframework.data.repository.query.Param("to") LocalDate to);

    @org.springframework.data.jpa.repository.Query("select coalesce(sum(p.amount), 0) from ExpensePayment p"
            + " where p.paidOn between :from and :to and p.method = :method")
    java.math.BigDecimal sumByMethod(@org.springframework.data.repository.query.Param("from") LocalDate from,
            @org.springframework.data.repository.query.Param("to") LocalDate to,
            @org.springframework.data.repository.query.Param("method") String method);
}
