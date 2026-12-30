package com.ayanlab.accounting.repository;

import com.ayanlab.accounting.domain.DeliveryNoteLine;
import java.util.List;
import org.springframework.data.jpa.repository.JpaRepository;

public interface DeliveryNoteLineRepository extends JpaRepository<DeliveryNoteLine, Long> {
    List<DeliveryNoteLine> findByDeliveryNoteId(Long deliveryNoteId);

    void deleteByDeliveryNoteId(Long deliveryNoteId);

    List<DeliveryNoteLine> findByProductId(Long productId);

    /** Ürünün tamamlanmış gelen irsaliye satırları (alışlar), en yeni önce. */
    @org.springframework.data.jpa.repository.Query("select l from DeliveryNoteLine l, DeliveryNote n"
            + " where l.deliveryNoteId = n.id and l.productId = :productId and n.direction = 'IN'"
            + " and n.status = 'COMPLETED' order by n.issueDate desc, l.id desc")
    java.util.List<DeliveryNoteLine> purchasesForProduct(
            @org.springframework.data.repository.query.Param("productId") Long productId);
}
