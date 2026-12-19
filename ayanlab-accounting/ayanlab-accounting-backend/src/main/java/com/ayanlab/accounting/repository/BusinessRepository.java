package com.ayanlab.accounting.repository;

import com.ayanlab.accounting.domain.Business;
import org.springframework.data.jpa.repository.JpaRepository;

public interface BusinessRepository extends JpaRepository<Business, Long> {
}
