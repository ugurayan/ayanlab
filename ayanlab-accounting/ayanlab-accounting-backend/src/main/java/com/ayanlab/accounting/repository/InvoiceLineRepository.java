package com.ayanlab.accounting.repository;

import com.ayanlab.accounting.domain.InvoiceLine;
import java.util.List;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;

public interface InvoiceLineRepository extends JpaRepository<InvoiceLine, Long> {

    /** Ürünün fatura satırları (en yeni önce). Taslak ve iptal faturalar dışarıda bırakılır. */
    @Query("select l from InvoiceLine l join l.invoice i where l.productId = :productId"
            + " and i.status not in (com.ayanlab.accounting.domain.InvoiceStatus.DRAFT,"
            + " com.ayanlab.accounting.domain.InvoiceStatus.VOID)"
            + " order by i.issueDate desc, l.id desc")
    List<InvoiceLine> salesForProduct(@Param("productId") Long productId);
}
