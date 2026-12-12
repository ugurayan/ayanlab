package com.ayanlab.crm.backend.repository;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;
import com.ayanlab.crm.backend.domain.*;
import com.ayanlab.crm.backend.domain.CrmEnums.*;
import java.util.List;
import java.util.Optional;
import java.util.UUID;

@Repository
public interface SalesOrderRepository extends JpaRepository<SalesOrder, UUID> {
    List<SalesOrder> findByOrgIdAndDirectionOrderByOrderDateDescCreatedAtDesc(UUID orgId, OrderDirection direction);
    long countByOrgId(UUID orgId);
}
