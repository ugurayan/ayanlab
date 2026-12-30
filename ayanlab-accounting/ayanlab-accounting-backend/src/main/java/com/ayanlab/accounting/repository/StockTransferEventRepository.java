package com.ayanlab.accounting.repository;

import com.ayanlab.accounting.domain.StockTransferEvent;
import java.util.List;
import org.springframework.data.jpa.repository.JpaRepository;

public interface StockTransferEventRepository extends JpaRepository<StockTransferEvent, Long> {
    List<StockTransferEvent> findByTransferIdOrderByCreatedAtAscIdAsc(Long transferId);
}
