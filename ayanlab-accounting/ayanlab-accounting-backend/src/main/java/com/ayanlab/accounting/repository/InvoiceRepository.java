package com.ayanlab.accounting.repository;

import com.ayanlab.accounting.domain.Invoice;
import java.time.LocalDate;
import java.util.List;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;

public interface InvoiceRepository extends JpaRepository<Invoice, Long> {

    List<Invoice> findAllByOrderByIssueDateDescIdDesc();

    long countByIssueDateBetween(LocalDate from, LocalDate to);

    @Query("""
            select i from Invoice i
            where i.issueDate between :from and :to
              and i.status not in (com.ayanlab.accounting.domain.InvoiceStatus.DRAFT,
                                   com.ayanlab.accounting.domain.InvoiceStatus.VOID)
            """)
    List<Invoice> findReportable(@Param("from") LocalDate from, @Param("to") LocalDate to);
}
