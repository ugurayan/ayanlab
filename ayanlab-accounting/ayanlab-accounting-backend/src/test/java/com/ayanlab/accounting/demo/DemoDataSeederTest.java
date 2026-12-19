package com.ayanlab.accounting.demo;

import com.ayanlab.accounting.domain.Business;
import com.ayanlab.accounting.domain.Customer;
import com.ayanlab.accounting.domain.Invoice;
import com.ayanlab.accounting.domain.InvoiceStatus;
import com.ayanlab.accounting.domain.Product;
import com.ayanlab.accounting.repository.BusinessRepository;
import com.ayanlab.accounting.repository.CustomerRepository;
import com.ayanlab.accounting.repository.InvoiceRepository;
import com.ayanlab.accounting.repository.ProductRepository;
import com.ayanlab.accounting.repository.PriceListRepository;
import com.ayanlab.accounting.repository.DeliveryNoteRepository;
import com.ayanlab.accounting.repository.StockTransferRepository;
import com.ayanlab.accounting.repository.WarehouseRepository;
import com.ayanlab.accounting.service.StockService;
import org.junit.jupiter.api.Test;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.test.context.SpringBootTest;
import org.springframework.transaction.annotation.Transactional;

import java.math.BigDecimal;
import java.util.List;

import static org.assertj.core.api.Assertions.assertThat;

/** Açılışta demo veri kurulumunu doğrular (CRM ile aynı yaklaşım). H2, ayrı bellek veritabanı. */
@SpringBootTest(properties = {
        "spring.datasource.url=jdbc:h2:mem:accounting_demo;MODE=PostgreSQL;DATABASE_TO_LOWER=TRUE;DEFAULT_NULL_ORDERING=HIGH",
        "spring.datasource.username=sa",
        "spring.datasource.password=",
        "accounting.demo.reset-on-startup=true",
        "accounting.authz.publish.enabled=false"
})
class DemoDataSeederTest {

    @Autowired BusinessRepository businesses;
    @Autowired CustomerRepository customers;
    @Autowired ProductRepository products;
    @Autowired InvoiceRepository invoices;
    @Autowired WarehouseRepository warehouses;
    @Autowired DeliveryNoteRepository deliveryNotes;
    @Autowired StockTransferRepository transfers;
    @Autowired PriceListRepository priceLists;
    @Autowired StockService stock;
    @Autowired DemoDataSeeder seeder;

    @Test
    @Transactional
    void startupCreatesDemoDataset() {
        Business b = businesses.findById(1L).orElseThrow();
        assertThat(b.getStateCode()).isEqualTo("CA");
        assertThat(b.getNexusStates()).containsExactlyInAnyOrder("CA", "TX", "WA", "NY");

        assertThat(customers.findAll()).hasSize(5);
        assertThat(products.findAll()).hasSize(3);

        List<Invoice> all = invoices.findAll();
        assertThat(all).hasSize(6);
        assertThat(all).extracting(Invoice::getStatus).contains(
                InvoiceStatus.DRAFT, InvoiceStatus.SENT, InvoiceStatus.PARTIALLY_PAID,
                InvoiceStatus.PAID, InvoiceStatus.VOID);

        // Stok akışı: Main 21 + Annex 5 = 26 adet kit
        Product kit = products.findBySku("HW-KIT-01").orElseThrow();
        assertThat(warehouses.findAll()).hasSize(2);
        assertThat(deliveryNotes.findAll()).hasSize(2);
        assertThat(transfers.findAll()).hasSize(1);
        assertThat(priceLists.findAll()).hasSize(1);
        assertThat(stock.onHand(kit.getId())).isEqualByComparingTo(new BigDecimal("26"));

        // Muafiyetli müşteri vergi ödemez: PAID fatura toplamı = 1200 (vergi yok)
        Invoice paid = all.stream().filter(i -> i.getStatus() == InvoiceStatus.PAID).findFirst().orElseThrow();
        assertThat(paid.getTotal()).isEqualByComparingTo(new BigDecimal("1200.00"));
    }

    /** A second start must replace the stock rows (they reference products) instead of failing. */
    @Test
    void reseedingReplacesStockRowsInsteadOfFailing() {
        seeder.run(null);
        Product kit = products.findBySku("HW-KIT-01").orElseThrow();
        assertThat(warehouses.findAll()).hasSize(2);
        assertThat(stock.onHand(kit.getId())).isEqualByComparingTo(new BigDecimal("26"));
    }
}
