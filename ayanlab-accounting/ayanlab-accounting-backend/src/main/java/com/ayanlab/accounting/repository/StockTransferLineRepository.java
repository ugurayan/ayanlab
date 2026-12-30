package com.ayanlab.accounting.repository;

import com.ayanlab.accounting.domain.StockTransferLine;
import java.util.List;
import org.springframework.data.jpa.repository.JpaRepository;

public interface StockTransferLineRepository extends JpaRepository<StockTransferLine, Long> {
    List<StockTransferLine> findByTransferId(Long transferId);

    void deleteByTransferId(Long transferId);
}
