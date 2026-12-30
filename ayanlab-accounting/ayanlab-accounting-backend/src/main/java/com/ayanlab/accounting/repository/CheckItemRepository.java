package com.ayanlab.accounting.repository;

import com.ayanlab.accounting.domain.CheckItem;
import java.time.LocalDate;
import java.util.List;
import java.util.Optional;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;

public interface CheckItemRepository extends JpaRepository<CheckItem, Long> {
    List<CheckItem> findAllByOrderByDueDateAscIdAsc();

    List<CheckItem> findByDirectionOrderByDueDateAscIdAsc(String direction);

    List<CheckItem> findByStatusAndDueDateBetween(String status, LocalDate from, LocalDate to);

    @org.springframework.data.jpa.repository.Query("select coalesce(sum(c.amount), 0) from CheckItem c"
            + " where c.accountId = :account and c.direction = :dir and c.status = 'CLEARED'"
            + " and c.clearedOn between :from and :to")
    java.math.BigDecimal sumCleared(@org.springframework.data.repository.query.Param("account") Long account,
            @org.springframework.data.repository.query.Param("dir") String dir,
            @org.springframework.data.repository.query.Param("from") LocalDate from,
            @org.springframework.data.repository.query.Param("to") LocalDate to);
}
