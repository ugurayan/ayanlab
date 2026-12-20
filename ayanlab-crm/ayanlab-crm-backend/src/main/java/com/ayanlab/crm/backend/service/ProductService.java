package com.ayanlab.crm.backend.service;

import com.ayanlab.core.exception.BadRequestException;
import com.ayanlab.core.exception.ResourceNotFoundException;
import com.ayanlab.crm.backend.domain.CrmEnums.RecordType;
import com.ayanlab.crm.backend.domain.Product;
import com.ayanlab.crm.backend.domain.ProductCategory;
import com.ayanlab.crm.backend.dto.CrmDtos.ProductCategoryRequest;
import com.ayanlab.crm.backend.dto.CrmDtos.ProductRequest;
import com.ayanlab.crm.backend.repository.AttachmentRepository;
import com.ayanlab.crm.backend.repository.ProductCategoryRepository;
import com.ayanlab.crm.backend.repository.ProductRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.math.BigDecimal;
import java.util.List;
import java.util.Locale;
import java.util.UUID;

import static com.ayanlab.crm.backend.service.CrmValidation.*;

/** Products and their categories. Images are record attachments linked by id. */
@Service
@RequiredArgsConstructor
public class ProductService {

    private final ProductRepository products;
    private final ProductCategoryRepository categories;
    private final AttachmentRepository attachments;

    @Transactional(readOnly = true)
    public List<Product> list(CrmScope s, String q, Boolean activeOnly) {
        String needle = normalizeQuery(q);
        return products.findByOrgIdOrderByNameAsc(s.orgId()).stream()
                .filter(p -> !Boolean.TRUE.equals(activeOnly) || Boolean.TRUE.equals(p.getActive()))
                .filter(p -> needle.isEmpty() || contains(p.getName(), needle) || contains(p.getSku(), needle)
                        || contains(p.getBrand(), needle) || contains(p.getModel(), needle))
                .toList();
    }

    @Transactional(readOnly = true)
    public Product get(CrmScope s, UUID id) {
        return load(s, id);
    }

    @Transactional(readOnly = true)
    public List<ProductCategory> categories(CrmScope s) {
        return categories.findByOrgIdOrderByNameAsc(s.orgId());
    }

    @Transactional
    public ProductCategory createCategory(CrmScope s, ProductCategoryRequest r) {
        String name = required(r.name(), "Category name");
        boolean exists = categories.findByOrgIdOrderByNameAsc(s.orgId()).stream()
                .anyMatch(c -> c.getName().equalsIgnoreCase(name));
        if (exists) throw new BadRequestException("A category named " + name + " already exists");
        ProductCategory c = new ProductCategory();
        c.setOrgId(s.orgId());
        c.setOwnerProfileId(s.profileId());
        c.setCreatedBy(s.profileId());
        c.setUpdatedBy(s.profileId());
        c.setName(name);
        return categories.save(c);
    }

    @Transactional
    public Product create(CrmScope s, ProductRequest r) {
        Product p = new Product();
        p.setOrgId(s.orgId());
        p.setOwnerProfileId(s.profileId());
        p.setCreatedBy(s.profileId());
        p.setUpdatedBy(s.profileId());
        apply(p, r, s);
        return products.save(p);
    }

    @Transactional
    public Product update(CrmScope s, UUID id, ProductRequest r) {
        Product p = load(s, id);
        apply(p, r, s);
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

    private void apply(Product p, ProductRequest r, CrmScope s) {
        p.setName(required(r.name(), "Product name"));
        p.setSku(trimOrNull(r.sku()));
        p.setBrand(trimOrNull(r.brand()));
        p.setModel(trimOrNull(r.model()));
        p.setMeasurementUnit(trimOrNull(r.measurementUnit()));
        p.setUnitPrice(nz(r.unitPrice(), BigDecimal.ZERO));
        p.setUnitCost(nz(r.unitCost(), BigDecimal.ZERO));
        p.setCostCurrency(trimOrNull(r.costCurrency()) != null ? r.costCurrency().trim().toUpperCase() : "USD");
        if (p.getUnitPrice().signum() < 0) throw new BadRequestException("Unit price cannot be negative");
        p.setCurrency(trimOrNull(r.currency()) != null ? r.currency().trim().toUpperCase(Locale.ROOT) : "USD");
        BigDecimal tax = nz(r.taxRate(), BigDecimal.ZERO);
        if (tax.signum() < 0 || tax.compareTo(BigDecimal.valueOf(100)) > 0) {
            throw new BadRequestException("Tax rate must be between 0 and 100");
        }
        p.setTaxRate(tax);
        p.setDescription(trimOrNull(r.description()));
        p.setActive(r.active() == null || r.active());

        if (r.categoryId() == null) {
            p.setCategoryId(null);
        } else {
            categories.findById(r.categoryId()).filter(c -> c.getOrgId().equals(s.orgId()))
                    .orElseThrow(() -> new ResourceNotFoundException("Product category", "id", r.categoryId()));
            p.setCategoryId(r.categoryId());
        }

        if (r.imageAttachmentId() == null) {
            p.setImageAttachmentId(null);
        } else {
            // The image must be an attachment of this product, so one record cannot borrow another's file.
            var a = attachments.findById(r.imageAttachmentId()).filter(x -> x.getOrgId().equals(s.orgId()))
                    .orElseThrow(() -> new ResourceNotFoundException("Attachment", "id", r.imageAttachmentId()));
            if (a.getRecordType() != RecordType.PRODUCT || p.getId() == null || !p.getId().equals(a.getRecordId())) {
                throw new BadRequestException("The image must be uploaded to this product first");
            }
            if (a.getContentType() == null || !a.getContentType().startsWith("image/")) {
                throw new BadRequestException("The product image must be an image file");
            }
            p.setImageAttachmentId(r.imageAttachmentId());
        }
    }
}
