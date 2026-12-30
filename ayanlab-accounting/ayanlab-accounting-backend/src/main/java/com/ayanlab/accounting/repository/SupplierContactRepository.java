package com.ayanlab.accounting.repository;

import com.ayanlab.accounting.domain.SupplierContact;
import java.time.LocalDate;
import java.util.List;
import java.util.Optional;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;

public interface SupplierContactRepository extends JpaRepository<SupplierContact, Long> {
    List<SupplierContact> findBySupplierIdOrderByIdAsc(Long supplierId);

    void deleteBySupplierId(Long supplierId);
}
