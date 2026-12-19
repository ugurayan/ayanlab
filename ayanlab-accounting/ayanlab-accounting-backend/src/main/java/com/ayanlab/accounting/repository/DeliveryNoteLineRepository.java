package com.ayanlab.accounting.repository;

import com.ayanlab.accounting.domain.DeliveryNoteLine;
import java.util.List;
import org.springframework.data.jpa.repository.JpaRepository;

public interface DeliveryNoteLineRepository extends JpaRepository<DeliveryNoteLine, Long> {
    List<DeliveryNoteLine> findByDeliveryNoteId(Long deliveryNoteId);
}
