package com.ayanlab.accounting.demo;

import com.ayanlab.accounting.domain.CashAccount;
import com.ayanlab.accounting.domain.DocumentTemplate;
import com.ayanlab.accounting.domain.Customer;
import com.ayanlab.accounting.domain.Invoice;
import com.ayanlab.accounting.domain.Product;
import com.ayanlab.accounting.domain.StockTransfer;
import com.ayanlab.accounting.domain.Warehouse;
import com.ayanlab.accounting.service.BusinessService;
import com.ayanlab.accounting.service.CashAccountService;
import com.ayanlab.accounting.service.DocumentTemplateService;
import com.ayanlab.accounting.service.QuoteService;
import com.ayanlab.accounting.service.CatalogService;
import com.ayanlab.accounting.service.InvoiceService;
import com.ayanlab.accounting.service.InvoiceService.LineInput;
import com.ayanlab.accounting.service.StockService;
import com.ayanlab.accounting.web.StockApi;
import jakarta.persistence.EntityManager;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.boot.ApplicationArguments;
import org.springframework.boot.ApplicationRunner;
import org.springframework.core.annotation.Order;
import org.springframework.stereotype.Component;
import org.springframework.transaction.annotation.Transactional;

import java.math.BigDecimal;
import java.time.LocalDate;
import java.util.List;
import java.util.Set;

/**
 * Rebuilds the accounting demo dataset on every backend start (same approach as the CRM demo seeder):
 * demo rows are wiped and recreated through the regular services, so totals, tax and invoice numbers are
 * computed by the real code paths. Tax rates and jurisdictions (Flyway seed) are never touched.
 *
 * <p>Set {@code accounting.demo.reset-on-startup=false} to keep existing data (e.g. when real data exists).
 */
@Slf4j
@Component
@Order(100)
@RequiredArgsConstructor
public class DemoDataSeeder implements ApplicationRunner {

    private final EntityManager em;
    private final BusinessService business;
    private final CatalogService catalog;
    private final InvoiceService invoices;
    private final CashAccountService cashAccounts;
    private final DocumentTemplateService templates;
    private final QuoteService quotes;
    private final StockService stock;

    @Value("${accounting.demo.reset-on-startup:true}")
    private boolean resetOnStartup;

    @Override
    @Transactional
    public void run(ApplicationArguments args) {
        if (!resetOnStartup) {
            log.info("[AccountingDemoDataSeeder] disabled by accounting.demo.reset-on-startup=false");
            return;
        }
        // Child rows first; tax_jurisdiction / tax_rate are reference data and stay as they are.
        em.createQuery("delete from QuoteLine").executeUpdate();
        em.createQuery("delete from Quote").executeUpdate();
        em.createQuery("delete from Payment").executeUpdate();
        em.createQuery("delete from CashAccount").executeUpdate();
        em.createQuery("delete from DocumentTemplate").executeUpdate();
        em.createQuery("delete from InvoiceLine").executeUpdate();
        em.createQuery("delete from Invoice").executeUpdate();
        em.createQuery("delete from PriceListLine").executeUpdate();
        em.createQuery("delete from PriceList").executeUpdate();
        em.createQuery("delete from StockTransferLine").executeUpdate();
        em.createQuery("delete from StockTransferEvent").executeUpdate();
        em.createQuery("delete from StockTransfer").executeUpdate();
        em.createQuery("delete from DeliveryNoteLine").executeUpdate();
        em.createQuery("delete from DeliveryNoteEvent").executeUpdate();
        em.createQuery("delete from DeliveryNote").executeUpdate();
        em.createQuery("delete from StockMovement").executeUpdate();
        em.createQuery("delete from Warehouse").executeUpdate();
        em.createQuery("delete from Product").executeUpdate();
        em.createQuery("delete from Customer").executeUpdate();
        em.flush();

        seed();
        log.info("[AccountingDemoDataSeeder] demo dataset recreated");
    }

    private void seed() {
        // Belge şablonları: fatura ve teklif için varsayılan şablon + bir alternatif fatura şablonu.
        templates.create(DocumentTemplate.INVOICE, "Standart fatura (Demo)", "Fatura", null,
                "Thank you for your business.", true, true);
        templates.create(DocumentTemplate.INVOICE, "Fatura - kısa (Demo)", "Invoice", null, null, false, false);
        templates.create(DocumentTemplate.QUOTE, "Standart teklif (Demo)", "Teklif", "Offer valid for 30 days.",
                null, true, true);

        // Kasa ve bankalar: ilk aktif hesap (banka) ödemelerin varsayılan hedefi olur.
        cashAccounts.create("Operating checking (Demo)", CashAccount.BANK, "USD", new BigDecimal("5000.00"),
                LocalDate.now().minusDays(60));
        cashAccounts.create("Petty cash (Demo)", CashAccount.CASH, "USD", new BigDecimal("200.00"),
                LocalDate.now().minusDays(60));

        // Business: CA-based, economic nexus in CA, TX, WA, NY (OR is outside nexus on purpose).
        business.upsert("Ayan Demo Studio", "CA", "America/Los_Angeles", Set.of("CA", "TX", "WA", "NY"));

        Customer acme = customer("Acme Demo LLC", "ap@acme-demo.test", "CA", "Los Angeles", "90001", null);
        Customer lonestar = customer("Lone Star Retail (Demo)", "ops@lonestar-demo.test", "TX", "Austin", "73301", null);
        Customer puget = customer("Puget Goods (Demo)", "buy@puget-demo.test", "WA", "Seattle", "98101", null);
        Customer coop = customer("Nonprofit Co-op (Demo)", "admin@coop-demo.test", "CA", "Oakland", "94601",
                "CA-RESALE-DEMO-001");
        Customer oregon = customer("Oregon Client (Demo)", "hi@oregon-demo.test", "OR", "Portland", "97201", null);

        Product consult = product("Consulting hour", "150.00", false, "SVC-CONSULT", "Services", "0.00", false, "Hour");
        Product license = product("Software license (annual)", "1200.00", true, "SW-LIC-ANNUAL", "Software", "0.00", false, "Each");
        Product hardware = product("Hardware kit", "89.99", true, "HW-KIT-01", "Hardware", "55.00", true, "Each");

        LocalDate today = LocalDate.now();
        LocalDate due = today.plusDays(30);

        // DRAFT: created and left unsent
        invoices.create(lonestar.getId(), today, due,
                List.of(line(hardware.getId(), null, "3", null, null)));

        Invoice sent = invoices.create(acme.getId(), today, due, List.of(
                line(license.getId(), null, "2", null, null),
                line(consult.getId(), null, "4", null, null)));
        invoices.send(sent.getId());

        Invoice partial = invoices.create(puget.getId(), today, due,
                List.of(line(hardware.getId(), null, "10", null, null)));
        invoices.send(partial.getId());
        invoices.recordPayment(partial.getId(), new BigDecimal("300.00"), today, "ACH");

        Invoice paid = invoices.create(coop.getId(), today, due,
                List.of(line(license.getId(), null, "1", null, null)));
        invoices.send(paid.getId());
        invoices.recordPayment(paid.getId(), new BigDecimal("1200.00"), today, "CARD");

        Invoice out = invoices.create(oregon.getId(), today, due, List.of(
                line(null, "Consulting", "5", "150", false)));
        invoices.send(out.getId());

        Invoice voided = invoices.create(lonestar.getId(), today, due,
                List.of(line(consult.getId(), null, "1", null, null)));
        invoices.voidInvoice(voided.getId());

        // Teklifler: biri gönderilmiş (Acme), biri kabul edilmiş (Lone Star, henüz faturaya çevrilmemiş).
        var sentQuote = quotes.create(acme.getId(), today, today.plusDays(30), "Yıllık lisans teklifi",
                "Ödeme: fatura tarihinden itibaren 30 gün.", null, null, List.of(
                        line(license.getId(), null, "1", null, null),
                        line(consult.getId(), null, "6", null, null)));
        quotes.send(sentQuote.getId());
        var acceptedQuote = quotes.create(lonestar.getId(), today, today.plusDays(14), "Danışmanlık paketi",
                null, null, null, List.of(line(consult.getId(), null, "10", null, null)));
        quotes.send(acceptedQuote.getId());
        quotes.accept(acceptedQuote.getId());

        seedStock(hardware, acme, today);

        log.info("[AccountingDemoDataSeeder] business=1, customers=5, products=3, invoices=6, warehouses=2, deliveries=2, transfers=1, price lists=1 (draft, sent, partial, paid, out-of-nexus, void)");
    }

    private Customer customer(String name, String email, String state, String city, String zip, String exemption) {
        Customer c = new Customer();
        c.setName(name);
        c.setCompanyName(name);
        c.setEmail(email);
        c.setShipState(state);
        c.setShipCity(city);
        c.setShipZip(zip);
        c.setExemptionCertificate(exemption);
        return catalog.saveCustomer(c);
    }

    private Product product(String name, String unitPrice, boolean taxable, String sku, String category,
                            String purchasePrice, boolean trackStock, String unit) {
        Product p = new Product();
        p.setName(name);
        p.setUnitPrice(new BigDecimal(unitPrice));
        p.setTaxable(taxable);
        p.setSku(sku);
        p.setCategory(category);
        p.setUnit(unit);
        p.setPurchasePrice(new BigDecimal(purchasePrice));
        p.setTrackStock(trackStock);
        return catalog.saveProduct(p);
    }

    /**
     * Stock flow on the demo data: opening stock, supplier restock, outgoing delivery, transfer between
     * warehouses and a category price list. Every quantity goes through {@link StockService}, so the
     * ledger, the "not enough stock" rule and the document numbers are the real ones.
     * Hardware on hand after the flow: Main 21 + Annex 5 = 26.
     */
    private void seedStock(Product hardware, Customer acme, LocalDate today) {
        Warehouse main = warehouse("Main warehouse (Demo)", "1 Market St, Los Angeles", "CA");
        Warehouse annex = warehouse("Annex (Demo)", "400 Congress Ave, Austin", "TX");
        stock.saveWarehouse(main);
        stock.saveWarehouse(annex);

        stock.recordOpening(hardware, new BigDecimal("20"), main.getId());

        // Incoming: supplier restock into Main
        completeNote(stock, new StockApi.DeliveryNoteRequest("IN", "Restock", main.getId(), null,
                "Pacific Supply (Demo)", null, null, null, null, "CARRIER", "Dana Ortiz", "6XYZ321",
                today.minusDays(20), null, List.of(new StockApi.StockLine(hardware.getId(), new BigDecimal("10")))));

        // Outgoing: kit shipped from Main to Acme
        completeNote(stock, new StockApi.DeliveryNoteRequest("OUT", "Ship kit to Acme", main.getId(), acme.getId(),
                null, "1200 Sunset Blvd", "Los Angeles", "90001", "CA", "COURIER", "Sam Lee", "7ABC123",
                today.minusDays(5), null, List.of(new StockApi.StockLine(hardware.getId(), new BigDecimal("4")))));

        // Transfer: Main → Annex
        // Demo: one completed transfer (created, approved, shipped) and one still waiting for approval
        StockTransfer done = stock.createTransfer(new StockApi.TransferRequest(main.getId(), annex.getId(),
                "Sam Lee", "Riley Chen", today.minusDays(2), null,
                List.of(new StockApi.StockLine(hardware.getId(), new BigDecimal("5"))), "Main to Annex restock"));
        stock.approveTransfer(done.getId(), "Approved for restock");
        stock.completeTransfer(done.getId());
        stock.createTransfer(new StockApi.TransferRequest(annex.getId(), main.getId(),
                "Riley Chen", "Sam Lee", today, null,
                List.of(new StockApi.StockLine(hardware.getId(), new BigDecimal("1"))), "Return one unit"));

        stock.createPriceList(new StockApi.PriceListRequest("Hardware spring discount", "CATEGORY", "Hardware",
                new BigDecimal("10"), null));
    }

    /** Demo irsaliyeleri onaylanıp tamamlanmış olarak yazılır (stok hareketi oluşur). */
    private static void completeNote(StockService stock, StockApi.DeliveryNoteRequest req) {
        var note = stock.createNote(req);
        stock.approveNote(note.getId(), "Demo approval");
        stock.completeNote(note.getId());
    }

    private static Warehouse warehouse(String name, String address, String stateCode) {
        Warehouse w = new Warehouse();
        w.setName(name);
        w.setAddress(address);
        w.setStateCode(stateCode);
        w.setActive(true);
        return w;
    }

    /** productId set → product defaults; otherwise description + unitPrice + taxable are used. */
    private LineInput line(Long productId, String description, String qty, String unitPrice, Boolean taxable) {
        return new LineInput(productId, description, new BigDecimal(qty),
                unitPrice == null ? null : new BigDecimal(unitPrice), taxable);
    }
}
