package com.ayanlab.accounting.repository;

import com.ayanlab.accounting.domain.Warehouse;
import java.util.List;
import org.springframework.data.jpa.repository.JpaRepository;

public interface WarehouseRepository extends JpaRepository<Warehouse, Long> {
    List<Warehouse> findAllByOrderByNameAsc();

    java.util.Optional<Warehouse> findByCode(String code);

    /** Varsayılan depo önce, sonra ada göre. */
    List<Warehouse> findAllByOrderByDefaultWarehouseDescNameAsc();
}
