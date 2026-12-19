package com.ayanlab.accounting.repository;

import com.ayanlab.accounting.domain.Product;
import java.util.List;
import org.springframework.data.jpa.repository.JpaRepository;

public interface ProductRepository extends JpaRepository<Product, Long> {
    List<Product> findByActiveTrueOrderByNameAsc();

    java.util.Optional<Product> findBySku(String sku);
}
