package com.ayanlab.accounting.repository;

import com.ayanlab.accounting.domain.Expense;
import java.time.LocalDate;
import java.util.List;
import java.util.Optional;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;

public interface ExpenseRepository extends JpaRepository<Expense, Long> {
    List<Expense> findAllByOrderByExpenseDateDescIdDesc();

    List<Expense> findByPaymentStatusOrderByDueDateAscIdAsc(String paymentStatus);

    List<Expense> findByExpenseDateBetweenOrderByExpenseDateAsc(LocalDate from, LocalDate to);

    List<Expense> findByPaymentStatusInAndDueDateBetween(List<String> statuses, LocalDate from, LocalDate to);
}
