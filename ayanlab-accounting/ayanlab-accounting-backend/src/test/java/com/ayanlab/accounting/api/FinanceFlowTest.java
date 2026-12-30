package com.ayanlab.accounting.api;

import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.get;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.post;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.put;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.jsonPath;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.status;

import org.junit.jupiter.api.Test;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.test.autoconfigure.web.servlet.AutoConfigureMockMvc;
import org.springframework.boot.test.context.SpringBootTest;
import org.springframework.test.web.servlet.MockMvc;
import org.springframework.test.web.servlet.MvcResult;

/** Tedarikçi, çalışan, gider + ödeme, kasa hareketi, çek, stok sayımı, fiyat geçmişi ve yetkiler. H2. */
@SpringBootTest(properties = {
        "spring.datasource.url=jdbc:h2:mem:finance_flow;MODE=PostgreSQL;DATABASE_TO_LOWER=TRUE;DEFAULT_NULL_ORDERING=HIGH",
        "spring.datasource.username=sa",
        "spring.datasource.password=",
        "accounting.demo.reset-on-startup=false",
        "accounting.authz.publish.enabled=false",
        "platform.api-url=http://127.0.0.1:9",
        "spring.jpa.hibernate.ddl-auto=none"
})
@AutoConfigureMockMvc
class FinanceFlowTest {

    @Autowired
    MockMvc mvc;

    private static long idOf(MvcResult r) throws Exception {
        return Long.parseLong(r.getResponse().getContentAsString().replaceAll(".*?\"id\":(\\d+).*", "$1"));
    }

    @Test
    void financeFlowEndToEnd() throws Exception {
        long bank = idOf(mvc.perform(post("/accounting/api/cash-accounts").contentType("application/json").content("""
                {"name":"Operating Bank","accountType":"BANK","currency":"USD","openingBalance":1000,
                 "openingBalanceDate":"2026-01-01"}
                """)).andExpect(status().isCreated()).andReturn());

        // Tedarikçi: EIN 9 hane, hesap numarası maskeli döner, yetkili kişi kaydedilir
        MvcResult sup = mvc.perform(post("/accounting/api/suppliers").contentType("application/json").content("""
                {"name":"Acme Paper","supplierType":"BUSINESS","taxId":"12-3456789","routingNumber":"021000021",
                 "accountNumber":"123456789","currencyCode":"usd","contacts":[{"name":"Pat","email":"pat@example.com"}]}
                """)).andExpect(status().isOk())
                .andExpect(jsonPath("$.taxId").value("123456789"))
                .andExpect(jsonPath("$.accountNumber").value("••••6789"))
                .andExpect(jsonPath("$.contacts[0].name").value("Pat"))
                .andReturn();
        long supplier = idOf(sup);

        // Maskeli hesap numarası geri gönderilince mevcut değer korunur
        mvc.perform(put("/accounting/api/suppliers/" + supplier).contentType("application/json").content("""
                {"name":"Acme Paper Co","supplierType":"BUSINESS","taxId":"123456789","accountNumber":"••••6789"}
                """)).andExpect(status().isOk())
                .andExpect(jsonPath("$.name").value("Acme Paper Co"))
                .andExpect(jsonPath("$.accountNumber").value("••••6789"));

        // Çalışan: SSN yalnızca son 4 hane
        long employee = idOf(mvc.perform(post("/accounting/api/employees").contentType("application/json").content("""
                {"fullName":"Sam Lee","email":"sam@example.com","ssn":"123-45-6789","category":"Sales"}
                """)).andExpect(status().isOk())
                .andExpect(jsonPath("$.ssnMasked").value("***-**-6789"))
                .andReturn());

        // Gider: KDV dahil 108.25, %8.25 → matrah 100.00, vergi 8.25
        long expense = idOf(mvc.perform(post("/accounting/api/expenses").contentType("application/json").content("""
                {"title":"Printer paper","supplierId":%d,"category":"Office","expenseDate":"2026-12-01",
                 "dueDate":"2026-12-31","taxRatePercent":8.25,"totalIncludingTax":108.25,"paymentStatus":"UNPAID"}
                """.formatted(supplier)))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.subtotal").value(100.00))
                .andExpect(jsonPath("$.taxAmount").value(8.25))
                .andExpect(jsonPath("$.total").value(108.25))
                .andExpect(jsonPath("$.paymentStatus").value("UNPAID"))
                .andReturn());

        // Kısmi ödeme, kasa hesabından; fazla ödeme 400; kalan tutar ödenince PAID
        mvc.perform(post("/accounting/api/expenses/" + expense + "/payments").contentType("application/json").content("""
                {"amount":50,"paidOn":"2026-12-02","method":"CHECK","accountId":%d}
                """.formatted(bank))).andExpect(status().isOk())
                .andExpect(jsonPath("$.amountPaid").value(50.00))
                .andExpect(jsonPath("$.paymentStatus").value("UNPAID"));
        mvc.perform(post("/accounting/api/expenses/" + expense + "/payments").contentType("application/json").content("""
                {"amount":100,"paidOn":"2026-12-02","accountId":%d}
                """.formatted(bank))).andExpect(status().isBadRequest());
        mvc.perform(post("/accounting/api/expenses/" + expense + "/payments").contentType("application/json").content("""
                {"amount":58.25,"paidOn":"2026-12-03","accountId":%d}
                """.formatted(bank))).andExpect(status().isOk())
                .andExpect(jsonPath("$.paymentStatus").value("PAID"));

        // Çalışan cebinden ödenen gider: ödeme yok, kasaya etkisi yok
        mvc.perform(post("/accounting/api/expenses").contentType("application/json").content("""
                {"title":"Team lunch","employeeId":%d,"category":"Meals","expenseDate":"2026-12-04",
                 "totalIncludingTax":40,"paymentStatus":"EMPLOYEE_PAID"}
                """.formatted(employee))).andExpect(status().isOk())
                .andExpect(jsonPath("$.paymentStatus").value("EMPLOYEE_PAID"))
                .andExpect(jsonPath("$.amountPaid").value(0));

        // Manuel kasa hareketleri: +200, −30
        mvc.perform(post("/accounting/api/cash-accounts/" + bank + "/transactions").contentType("application/json")
                .content("{\"direction\":\"IN\",\"amount\":200,\"txnDate\":\"2026-12-05\",\"description\":\"Owner deposit\"}"))
                .andExpect(status().isOk());
        mvc.perform(post("/accounting/api/cash-accounts/" + bank + "/transactions").contentType("application/json")
                .content("{\"direction\":\"OUT\",\"amount\":30,\"txnDate\":\"2026-12-06\",\"description\":\"Bank fee\"}"))
                .andExpect(status().isOk());

        // Çekler: alınan 300 çek tahsil edilir (kasaya girer); ikinci tahsil 409; karşılıksız çek kasaya yazılmaz
        long received = idOf(mvc.perform(post("/accounting/api/checks").contentType("application/json").content("""
                {"direction":"RECEIVED","checkNumber":"1001","bankName":"City Bank","partyName":"Client","amount":300,
                 "dueDate":"2026-12-10"}
                """)).andExpect(status().isOk()).andReturn());
        mvc.perform(post("/accounting/api/checks/" + received + "/settle").contentType("application/json").content("""
                {"status":"CLEARED","clearedOn":"2026-12-10","accountId":%d}
                """.formatted(bank))).andExpect(status().isOk())
                .andExpect(jsonPath("$.status").value("CLEARED"));
        mvc.perform(post("/accounting/api/checks/" + received + "/settle").contentType("application/json").content("""
                {"status":"BOUNCED"}
                """)).andExpect(status().isConflict());
        long bounced = idOf(mvc.perform(post("/accounting/api/checks").contentType("application/json").content("""
                {"direction":"ISSUED","checkNumber":"2002","partyName":"Acme Paper","amount":500,"dueDate":"2026-12-11"}
                """)).andExpect(status().isOk()).andReturn());
        mvc.perform(post("/accounting/api/checks/" + bounced + "/settle").contentType("application/json").content("""
                {"status":"BOUNCED"}
                """)).andExpect(status().isOk()).andExpect(jsonPath("$.status").value("BOUNCED"));

        // Kasa bakiyesi: 1000 + 200 − 30 − 50 − 58.25 + 300 = 1361.75 (karşılıksız ve çalışan ödemesi dahil değil)
        mvc.perform(get("/accounting/api/reports/cash-bank?from=2026-01-01&to=2026-12-31"))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.rows[0].balance").value(1361.75))
                .andExpect(jsonPath("$.rows[0].inflow").value(500.00))
                .andExpect(jsonPath("$.rows[0].outflow").value(138.25));

        // Gider raporları: kategori toplamları ve ödeme yöntemi
        mvc.perform(get("/accounting/api/reports/expenses?from=2026-12-01&to=2026-12-31"))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.total").value(148.25));
        mvc.perform(get("/accounting/api/reports/payments?from=2026-12-01&to=2026-12-31"))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.total").value(108.25));

        mvc.perform(get("/accounting/api/reports/cash-flow?mode=WEEKS&today=2026-12-20"))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.buckets", org.hamcrest.Matchers.hasSize(12)));

        // Ürün: oluşturma, stok sayımı (10 → 7 = −3 ADJUSTMENT), fiyat değişikliği fiyat geçmişine yazılır
        long wh = idOf(mvc.perform(post("/accounting/api/stock/warehouses").contentType("application/json")
                .content("{\"name\":\"Main\",\"address\":\"1 Market St\",\"city\":\"Los Angeles\",\"stateCode\":\"CA\",\"postalCode\":\"90001\"}"))
                .andExpect(status().isOk()).andReturn());
        long product = idOf(mvc.perform(post("/accounting/api/products").contentType("application/json").content("""
                {"name":"A4 Paper Ream","unitPrice":12.50,"purchasePrice":8.00,"trackStock":true,
                 "openingStock":10,"openingWarehouseId":%d}
                """.formatted(wh))).andExpect(status().isOk()).andReturn());
        mvc.perform(post("/accounting/api/stock/counts").contentType("application/json").content("""
                {"warehouseId":%d,"note":"Month end","lines":[{"productId":%d,"countedQuantity":7}]}
                """.formatted(wh, product))).andExpect(status().isOk())
                .andExpect(jsonPath("$.adjustedLines").value(1))
                .andExpect(jsonPath("$.netChange").value(-3));
        mvc.perform(put("/accounting/api/products/" + product).contentType("application/json").content("""
                {"name":"A4 Paper Ream","unitPrice":13.00,"purchasePrice":8.00,"trackStock":true}
                """)).andExpect(status().isOk());
        mvc.perform(get("/accounting/api/products/" + product + "/price-history"))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$", org.hamcrest.Matchers.hasSize(2)))
                .andExpect(jsonPath("$[0].unitPrice").value(13.00));
        mvc.perform(get("/accounting/api/products/" + product + "/stock-history"))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$[0].type").value("ADJUSTMENT"));
    }

    @Test
    void individualSupplierStoresOnlyLastFourOfSsn() throws Exception {
        MvcResult r = mvc.perform(post("/accounting/api/suppliers").contentType("application/json").content("""
                {"name":"Jane Freelance","supplierType":"INDIVIDUAL","taxId":"123-45-6789"}
                """)).andExpect(status().isOk())
                .andExpect(jsonPath("$.taxId").value(""))
                .andExpect(jsonPath("$.taxIdMasked").value("***-**-6789"))
                .andReturn();
        org.junit.jupiter.api.Assertions.assertFalse(r.getResponse().getContentAsString().contains("123456789"));
        long id = idOf(r);
        // Maskeli değer geri gönderilince son 4 hane korunur
        mvc.perform(put("/accounting/api/suppliers/" + id).contentType("application/json").content("""
                {"name":"Jane Freelance","supplierType":"INDIVIDUAL","taxId":"***-**-6789"}
                """)).andExpect(status().isOk())
                .andExpect(jsonPath("$.taxIdMasked").value("***-**-6789"));
    }

    @Test
    void financePermissionsAreEnforced() throws Exception {
        // Yalnızca okuma yetkisi: gider oluşturma ve tedarikçi kaydı yasak
        mvc.perform(post("/accounting/api/expenses").header("X-Test-Permissions", "accounting:expenses:read")
                .contentType("application/json")
                .content("{\"title\":\"x\",\"expenseDate\":\"2026-12-01\",\"totalIncludingTax\":1}"))
                .andExpect(status().isForbidden());
        mvc.perform(get("/accounting/api/expenses").header("X-Test-Permissions", "accounting:expenses:read"))
                .andExpect(status().isOk());
        mvc.perform(post("/accounting/api/suppliers").header("X-Test-Permissions", "accounting:expenses:read")
                .contentType("application/json").content("{\"name\":\"x\"}"))
                .andExpect(status().isForbidden());
        // Stok okuma yetkisi sayım yapamaz
        mvc.perform(post("/accounting/api/stock/counts").header("X-Test-Permissions", "accounting:stock:read")
                .contentType("application/json").content("{\"warehouseId\":1,\"lines\":[{\"productId\":1,\"countedQuantity\":1}]}"))
                .andExpect(status().isForbidden());
    }
}
