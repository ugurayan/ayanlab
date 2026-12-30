package com.ayanlab.accounting.repository;

import com.ayanlab.accounting.domain.StockTransfer;
import java.util.List;
import org.springframework.data.jpa.repository.JpaRepository;

public interface StockTransferRepository extends JpaRepository<StockTransfer, Long> {
    List<StockTransfer> findAllByOrderByIssueDateDescIdDesc();

    List<StockTransfer> findAllByStatusOrderByIssueDateDescIdDesc(String status);
}
