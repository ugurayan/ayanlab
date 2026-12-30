package com.ayanlab.accounting.repository;

import com.ayanlab.accounting.domain.CashTransaction;
import java.time.LocalDate;
import java.util.List;
import java.util.Optional;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;

public interface CashTransactionRepository extends JpaRepository<CashTransaction, Long> {
    List<CashTransaction> findByAccountIdOrderByTxnDateDescIdDesc(Long accountId);

    List<CashTransaction> findByTxnDateBetween(LocalDate from, LocalDate to);

    @org.springframework.data.jpa.repository.Query("select coalesce(sum(t.amount), 0) from CashTransaction t"
            + " where t.accountId = :account and t.direction = :dir and t.txnDate between :from and :to")
    java.math.BigDecimal sumFor(@org.springframework.data.repository.query.Param("account") Long account,
            @org.springframework.data.repository.query.Param("dir") String dir,
            @org.springframework.data.repository.query.Param("from") LocalDate from,
            @org.springframework.data.repository.query.Param("to") LocalDate to);
}
