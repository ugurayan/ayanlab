package com.ayanlab.accounting.web;

import com.ayanlab.accounting.domain.Customer;
import com.ayanlab.accounting.domain.Product;
import com.ayanlab.accounting.service.CatalogService;
import com.ayanlab.accounting.service.StockService;
import jakarta.validation.Valid;
import java.util.List;
import org.springframework.web.bind.annotation.*;

@RestController
@RequestMapping("/accounting/api")
public class CatalogController {

    private final CatalogService service;
    private final StockService stock;
    private final com.ayanlab.accounting.service.ProductInsightsService insights;

    public CatalogController(CatalogService service, StockService stock,
                             com.ayanlab.accounting.service.ProductInsightsService insights) {
        this.service = service;
        this.stock = stock;
        this.insights = insights;
    }

    @GetMapping("/customers")
    public List<Customer> customers(@RequestParam(required = false) String q) {
        return service.searchCustomers(q);
    }

    @GetMapping("/customers/{id}")
    public Customer customer(@PathVariable Long id) {
        return service.getCustomer(id);
    }

    /** Müşteriyi pasifleştirir veya etkinleştirir. */
    @PutMapping("/customers/{id}/active")
    public Customer setCustomerActive(@PathVariable Long id, @RequestBody CustomerActiveRequest req) {
        return service.setCustomerActive(id, req.active());
    }

    public record CustomerActiveRequest(boolean active) {
    }

    @PostMapping("/customers")
    public Customer createCustomer(@Valid @RequestBody Api.CustomerRequest req) {
        return service.saveCustomer(toCustomer(new Customer(), req));
    }

    @PutMapping("/customers/{id}")
    public Customer updateCustomer(@PathVariable Long id, @Valid @RequestBody Api.CustomerRequest req) {
        return service.saveCustomer(toCustomer(service.getCustomer(id), req));
    }

    @GetMapping("/products")
    public List<Product> products() {
        return service.listProducts();
    }

    @PostMapping("/products")
    public Product createProduct(@Valid @RequestBody Api.ProductRequest req) {
        Product saved = service.saveProduct(toProduct(new Product(), req));
        insights.recordPrice(saved, null, null);
        stock.recordOpening(saved, req.openingStock(), req.openingWarehouseId());
        return saved;
    }

    @PutMapping("/products/{id}")
    public Product updateProduct(@PathVariable Long id, @Valid @RequestBody Api.ProductRequest req) {
        // Eski fiyatlar güncellemeden önce alınır (açık oturumda kayıt yerinde değişir).
        Product current = service.getProduct(id);
        java.math.BigDecimal oldUnit = current.getUnitPrice();
        java.math.BigDecimal oldPurchase = current.getPurchasePrice();
        Product saved = service.saveProduct(toProduct(current, req));
        insights.recordPrice(saved, oldUnit, oldPurchase);
        return saved;
    }

    private static Customer toCustomer(Customer c, Api.CustomerRequest r) {
        c.setName(r.name());
        c.setEmail(r.email());
        c.setShipState(r.shipState() == null || r.shipState().isBlank() ? null : r.shipState());
        c.setShipCity(r.shipCity());
        c.setShipZip(r.shipZip());
        c.setLocalityCode(r.localityCode() == null ? "" : r.localityCode());
        c.setExemptionCertificate(r.exemptionCertificate());
        c.setCustomerType(r.customerType() == null ? "BUSINESS" : r.customerType());
        c.setCompanyName(r.companyName());
        c.setTaxId(r.taxId());
        c.setPhone(r.phone());
        c.setAddressLine1(r.addressLine1());
        c.setForeignAddress(Boolean.TRUE.equals(r.foreignAddress()));
        c.setCurrencyCode(r.currencyCode() == null ? "USD" : r.currencyCode());
        c.setRateType(r.rateType() == null ? "SELL" : r.rateType());
        return c;
    }

    private static Product toProduct(Product p, Api.ProductRequest r) {
        p.setName(r.name());
        p.setUnitPrice(r.unitPrice());
        p.setTaxable(r.taxable() == null || r.taxable());
        p.setSku(r.sku());
        p.setBarcode(r.barcode());
        p.setCategory(r.category());
        p.setUnit(r.unit() == null || r.unit().isBlank() ? "Each" : r.unit());
        p.setTrackStock(r.trackStock() == null || r.trackStock());
        p.setPurchasePrice(r.purchasePrice() == null ? java.math.BigDecimal.ZERO : r.purchasePrice());
        p.setCriticalStock(r.criticalStock());
        p.setCriticalAlert(Boolean.TRUE.equals(r.criticalAlert()));
        return p;
    }
}
