package com.ayanlab.accounting.repository;

import com.ayanlab.accounting.domain.CashAccount;
import java.util.List;
import java.util.Optional;
import org.springframework.data.jpa.repository.JpaRepository;

public interface CashAccountRepository extends JpaRepository<CashAccount, Long> {
    List<CashAccount> findAllByOrderByNameAsc();
    Optional<CashAccount> findFirstByActiveTrueOrderByIdAsc();
}
