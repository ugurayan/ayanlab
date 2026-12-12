package com.ayanlab.crm.backend.service;

import com.ayanlab.core.exception.ResourceNotFoundException;
import com.ayanlab.crm.backend.domain.Product;
import com.ayanlab.crm.backend.dto.CrmDtos.ProductRequest;
import com.ayanlab.crm.backend.repository.ProductRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.math.BigDecimal;
import java.util.List;
import java.util.UUID;

import static com.ayanlab.crm.backend.service.CrmValidation.*;

@Service
@RequiredArgsConstructor
public class ProductService {

    private final ProductRepository products;

    @Transactional(readOnly = true)
    public List<Product> list(CrmScope s, String q, Boolean activeOnly) {
        String needle = normalizeQuery(q);
        return products.findByOrgIdOrderByNameAsc(s.orgId()).stream()
                .filter(p -> !Boolean.TRUE.equals(activeOnly) || Boolean.TRUE.equals(p.getActive()))
                .filter(p -> needle.isEmpty() || contains(p.getName(), needle) || contains(p.getSku(), needle))
                .toList();
    }

    @Transactional(readOnly = true)
    public Product get(CrmScope s, UUID id) {
        return load(s, id);
    }

    @Transactional
    public Product create(CrmScope s, ProductRequest r) {
        Product p = new Product();
        p.setOrgId(s.orgId());
        p.setOwnerProfileId(s.profileId());
        p.setCreatedBy(s.profileId());
        p.setUpdatedBy(s.profileId());
        apply(p, r);
        return products.save(p);
    }

    @Transactional
    public Product update(CrmScope s, UUID id, ProductRequest r) {
        Product p = load(s, id);
        apply(p, r);
        p.setUpdatedBy(s.profileId());
        return products.save(p);
    }

    @Transactional
    public void delete(CrmScope s, UUID id) {
        products.delete(load(s, id));
    }

    Product load(CrmScope s, UUID id) {
        return products.findById(id).filter(p -> p.getOrgId().equals(s.orgId()))
                .orElseThrow(() -> new ResourceNotFoundException("Product", "id", id));
    }

    private void apply(Product p, ProductRequest r) {
        p.setName(required(r.name(), "Product name"));
        p.setSku(trimOrNull(r.sku()));
        p.setUnitPrice(nz(r.unitPrice(), BigDecimal.ZERO));
        p.setCurrency(trimOrNull(r.currency()) != null ? r.currency().trim().toUpperCase() : "USD");
        p.setTaxRate(nz(r.taxRate(), BigDecimal.ZERO));
        p.setDescription(trimOrNull(r.description()));
        p.setActive(r.active() == null || r.active());
    }
}
