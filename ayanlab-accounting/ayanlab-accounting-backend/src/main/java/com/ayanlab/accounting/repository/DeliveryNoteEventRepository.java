package com.ayanlab.accounting.repository;

import com.ayanlab.accounting.domain.DeliveryNoteEvent;
import java.util.List;
import org.springframework.data.jpa.repository.JpaRepository;

public interface DeliveryNoteEventRepository extends JpaRepository<DeliveryNoteEvent, Long> {
    List<DeliveryNoteEvent> findByDeliveryNoteIdOrderByCreatedAtAscIdAsc(Long deliveryNoteId);
}
