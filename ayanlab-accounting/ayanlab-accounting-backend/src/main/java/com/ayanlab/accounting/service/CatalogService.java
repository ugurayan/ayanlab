package com.ayanlab.accounting.service;

import com.ayanlab.accounting.domain.Customer;
import com.ayanlab.accounting.domain.Product;
import com.ayanlab.accounting.repository.CustomerRepository;
import com.ayanlab.accounting.repository.ProductRepository;
import java.util.List;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

@Service
public class CatalogService {

    private final CustomerRepository customers;
    private final ProductRepository products;

    public CatalogService(CustomerRepository customers, ProductRepository products) {
        this.customers = customers;
        this.products = products;
    }

    @Transactional(readOnly = true)
    public List<Customer> listCustomers() {
        return customers.findAll();
    }

    @Transactional(readOnly = true)
    public Customer getCustomer(Long id) {
        return customers.findById(id).orElseThrow(() -> ApiException.notFound("Müşteri"));
    }

    @Transactional
    public Customer saveCustomer(Customer c) {
        if (c.getShipState() != null) {
            c.setShipState(c.getShipState().toUpperCase());
        }
        return customers.save(c);
    }

    @Transactional(readOnly = true)
    public List<Product> listProducts() {
        return products.findByActiveTrueOrderByNameAsc();
    }

    @Transactional(readOnly = true)
    public Product getProduct(Long id) {
        return products.findById(id).orElseThrow(() -> ApiException.notFound("Ürün"));
    }

    @Transactional
    public Product saveProduct(Product p) {
        if (p.getSku() != null) {
            p.setSku(p.getSku().isBlank() ? null : p.getSku().trim());
        }
        if (p.getSku() != null) {
            products.findBySku(p.getSku())
                    .filter(other -> !other.getId().equals(p.getId()))
                    .ifPresent(other -> {
                        throw ApiException.badRequest("SKU already in use: " + p.getSku());
                    });
        }
        return products.save(p);
    }
}
