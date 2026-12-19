package com.ayanlab.accounting.repository;

import com.ayanlab.accounting.domain.Customer;
import org.springframework.data.jpa.repository.JpaRepository;

public interface CustomerRepository extends JpaRepository<Customer, Long> {
}
