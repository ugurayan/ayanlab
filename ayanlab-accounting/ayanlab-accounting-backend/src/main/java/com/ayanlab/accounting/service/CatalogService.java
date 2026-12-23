package com.ayanlab.accounting.service;

import com.ayanlab.accounting.domain.Customer;
import com.ayanlab.accounting.domain.Product;
import com.ayanlab.accounting.repository.CustomerRepository;
import com.ayanlab.accounting.repository.ProductRepository;
import java.util.List;
import org.springframework.data.domain.PageRequest;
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

    /** Müşteri arama: en fazla 20 sonuç. Boş sorgu için tüm liste döner. */
    @Transactional(readOnly = true)
    public List<Customer> searchCustomers(String q) {
        if (q == null || q.isBlank()) {
            return customers.findAll();
        }
        return customers.search(q.trim(), PageRequest.of(0, 20));
    }

    @Transactional
    public Customer setCustomerActive(Long id, boolean active) {
        Customer c = getCustomer(id);
        c.setActive(active);
        return customers.save(c);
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
        String type = c.getCustomerType() == null ? "BUSINESS" : c.getCustomerType().toUpperCase();
        c.setCustomerType(type);
        // Şirket unvanı boşsa görünen ad kullanılır (yalnızca ad gönderen eski istemciler için).
        c.setCompanyName(blankToNull(c.getCompanyName()));
        if ("BUSINESS".equals(type) && c.getCompanyName() == null) {
            c.setCompanyName(c.getName().trim());
        }
        // EIN/SSN: yalnızca rakam, 9 hane.
        String taxId = c.getTaxId() == null ? "" : c.getTaxId().replaceAll("\\D", "");
        if (taxId.isEmpty()) {
            c.setTaxId(null);
        } else if (taxId.length() == 9) {
            c.setTaxId(taxId);
        } else {
            throw ApiException.badRequest("Tax ID (EIN or SSN) must have 9 digits");
        }
        c.setPhone(blankToNull(c.getPhone()));
        c.setAddressLine1(blankToNull(c.getAddressLine1()));
        c.setCurrencyCode(Currencies.normalize(c.getCurrencyCode()));
        c.setRateType(c.getRateType() == null ? "SELL" : c.getRateType().toUpperCase());
        return customers.save(c);
    }

    private static String blankToNull(String s) {
        return s == null || s.isBlank() ? null : s.trim();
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
