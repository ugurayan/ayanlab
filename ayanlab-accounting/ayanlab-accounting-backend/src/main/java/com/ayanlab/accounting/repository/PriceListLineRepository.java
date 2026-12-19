package com.ayanlab.accounting.repository;

import com.ayanlab.accounting.domain.PriceListLine;
import java.util.List;
import org.springframework.data.jpa.repository.JpaRepository;

public interface PriceListLineRepository extends JpaRepository<PriceListLine, Long> {
    List<PriceListLine> findByPriceListId(Long priceListId);
}
