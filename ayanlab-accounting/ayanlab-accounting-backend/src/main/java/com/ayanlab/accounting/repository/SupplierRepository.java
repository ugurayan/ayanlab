package com.ayanlab.accounting.repository;

import com.ayanlab.accounting.domain.Supplier;
import java.time.LocalDate;
import java.util.List;
import java.util.Optional;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;

public interface SupplierRepository extends JpaRepository<Supplier, Long> {
    List<Supplier> findAllByOrderByNameAsc();

    @Query("select s from Supplier s where lower(s.name) like lower(concat('%', :q, '%'))"
            + " or lower(coalesce(s.companyName, '')) like lower(concat('%', :q, '%'))"
            + " or coalesce(s.taxId, '') like concat('%', :q, '%') order by s.name asc")
    List<Supplier> search(@Param("q") String q);
}
