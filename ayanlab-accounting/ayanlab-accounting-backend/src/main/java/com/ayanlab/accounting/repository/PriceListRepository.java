package com.ayanlab.accounting.repository;

import com.ayanlab.accounting.domain.PriceList;
import java.util.List;
import org.springframework.data.jpa.repository.JpaRepository;

public interface PriceListRepository extends JpaRepository<PriceList, Long> {
    List<PriceList> findAllByOrderByNameAsc();
}
