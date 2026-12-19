package com.ayanlab.accounting.repository;

import com.ayanlab.accounting.domain.StockMovement;
import java.math.BigDecimal;
import java.util.List;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;

public interface StockMovementRepository extends JpaRepository<StockMovement, Long> {

    List<StockMovement> findAllByOrderByMovedAtDescIdDesc();

    @Query("select coalesce(sum(m.quantity), 0) from StockMovement m where m.productId = :productId")
    BigDecimal sumForProduct(@Param("productId") Long productId);

    @Query("select coalesce(sum(m.quantity), 0) from StockMovement m"
            + " where m.productId = :productId and m.warehouseId = :warehouseId")
    BigDecimal sumForProductInWarehouse(@Param("productId") Long productId, @Param("warehouseId") Long warehouseId);

    @Query("select m.productId, coalesce(sum(m.quantity), 0) from StockMovement m group by m.productId")
    List<Object[]> levelsByProduct();
}
