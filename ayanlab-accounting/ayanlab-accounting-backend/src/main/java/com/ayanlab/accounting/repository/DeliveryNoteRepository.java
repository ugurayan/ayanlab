package com.ayanlab.accounting.repository;

import com.ayanlab.accounting.domain.DeliveryNote;
import java.util.List;
import org.springframework.data.jpa.repository.JpaRepository;

public interface DeliveryNoteRepository extends JpaRepository<DeliveryNote, Long> {
    List<DeliveryNote> findByDirectionOrderByIssueDateDescIdDesc(String direction);

    List<DeliveryNote> findByDirectionAndStatusOrderByIssueDateDescIdDesc(String direction, String status);

    List<DeliveryNote> findByStatusOrderByIssueDateDescIdDesc(String status);
}
