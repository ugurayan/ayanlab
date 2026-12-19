package com.ayanlab.accounting.repository;

import com.ayanlab.accounting.domain.Quote;
import java.time.LocalDate;
import java.util.List;
import org.springframework.data.jpa.repository.JpaRepository;

public interface QuoteRepository extends JpaRepository<Quote, Long> {
    List<Quote> findAllByOrderByIssueDateDescIdDesc();
    long countByIssueDateBetween(LocalDate from, LocalDate to);
}
