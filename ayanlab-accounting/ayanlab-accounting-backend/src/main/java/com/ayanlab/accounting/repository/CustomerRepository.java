package com.ayanlab.accounting.repository;

import com.ayanlab.accounting.domain.Customer;
import java.util.List;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;

public interface CustomerRepository extends JpaRepository<Customer, Long> {

    /** Ad, şirket unvanı, e-posta veya vergi no içinde arama (büyük/küçük harf duyarsız). */
    @Query("select c from Customer c "
            + "where lower(c.name) like lower(concat('%', :q, '%')) "
            + "or lower(c.companyName) like lower(concat('%', :q, '%')) "
            + "or lower(c.email) like lower(concat('%', :q, '%')) "
            + "or c.taxId like concat('%', :q, '%') "
            + "order by c.name asc")
    List<Customer> search(@Param("q") String q, Pageable pageable);
}
