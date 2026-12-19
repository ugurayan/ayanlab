package com.ayanlab.accounting.api;

import static org.hamcrest.Matchers.closeTo;
import static org.hamcrest.Matchers.hasSize;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.get;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.post;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.put;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.jsonPath;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.status;

import org.junit.jupiter.api.Test;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.test.context.SpringBootTest;
import org.springframework.boot.test.autoconfigure.web.servlet.AutoConfigureMockMvc;
import org.springframework.test.web.servlet.MockMvc;

/** Kasa/banka: hesap oluşturma, ödemenin hesaba yazılması, bakiye ve dönem raporu. H2 (PostgreSQL modu). */
@SpringBootTest(properties = {
        "spring.datasource.url=jdbc:h2:mem:accounting_cash;MODE=PostgreSQL;DATABASE_TO_LOWER=TRUE;DEFAULT_NULL_ORDERING=HIGH",
        "spring.datasource.username=sa",
        "spring.datasource.password=",
        "accounting.demo.reset-on-startup=false",
        "accounting.authz.publish.enabled=false"
})
@AutoConfigureMockMvc
class CashAccountFlowTest {

    @Autowired
    MockMvc mvc;

    @Test
    void accountPaymentAndReport() throws Exception {
        mvc.perform(put("/accounting/api/business").contentType("application/json").content("""
                {"name":"Cash Test Co","stateCode":"CA","nexusStates":["CA"]}"""))
                .andExpect(status().isOk());

        mvc.perform(post("/accounting/api/cash-accounts").contentType("application/json").content("""
                {"name":"Chase Checking","accountType":"BANK","currency":"usd",
                 "openingBalance":1000,"openingBalanceDate":"2026-12-01"}"""))
                .andExpect(status().isCreated())
                .andExpect(jsonPath("$.currency").value("USD"));

        mvc.perform(post("/accounting/api/cash-accounts").contentType("application/json").content("""
                {"name":"Till","accountType":"CASH","openingBalance":50,"openingBalanceDate":"2026-12-01"}"""))
                .andExpect(status().isCreated());

        mvc.perform(post("/accounting/api/cash-accounts").contentType("application/json").content("""
                {"name":"Bad","accountType":"CREDIT","openingBalanceDate":"2026-12-01"}"""))
                .andExpect(status().isBadRequest());

        mvc.perform(get("/accounting/api/cash-accounts")).andExpect(status().isOk()).andExpect(jsonPath("$", hasSize(2)));

        // Müşteri + ürün (H2, yeni veritabanı: ID'ler 1'den başlar)
        mvc.perform(post("/accounting/api/customers").contentType("application/json").content("""
                {"name":"Cash Test Customer","shipState":"CA"}"""))
                .andExpect(status().isOk());
        mvc.perform(post("/accounting/api/products").contentType("application/json").content("""
                {"name":"Service","unitPrice":100,"taxable":false}"""))
                .andExpect(status().isOk());

        mvc.perform(post("/accounting/api/invoices").contentType("application/json").content("""
                {"customerId":1,"issueDate":"2026-12-02","lines":[{"productId":1,"quantity":2}]}"""))
                .andExpect(status().isOk());
        mvc.perform(post("/accounting/api/invoices/1/send")).andExpect(status().isOk());

        // Hesap verilmeden ödeme: varsayılan kasa (ilk aktif hesap = Chase Checking, id 1)
        mvc.perform(post("/accounting/api/invoices/1/payments").contentType("application/json").content("""
                {"amount":120,"paidOn":"2026-12-10","method":"ACH"}"""))
                .andExpect(status().isOk());

        // Açıkça Till (id 2) hesabına ödeme: yeni fatura gerekmez, sadece hesap doğrulaması
        mvc.perform(post("/accounting/api/invoices").contentType("application/json").content("""
                {"customerId":1,"issueDate":"2026-12-02","lines":[{"productId":1,"quantity":1}]}"""))
                .andExpect(status().isOk());
        mvc.perform(post("/accounting/api/invoices/2/send")).andExpect(status().isOk());
        mvc.perform(post("/accounting/api/invoices/2/payments").contentType("application/json").content("""
                {"amount":30,"paidOn":"2026-12-11","method":"CASH","accountId":2}"""))
                .andExpect(status().isOk());

        // Pasif hesaba ödeme yasak (Till pasife alınır, aynı hesaba ödeme 400 döner)
        mvc.perform(put("/accounting/api/cash-accounts/2").contentType("application/json").content("""
                {"name":"Till","accountType":"CASH","openingBalance":50,"openingBalanceDate":"2026-12-01","active":false}"""))
                .andExpect(status().isOk());
        mvc.perform(post("/accounting/api/invoices/2/payments").contentType("application/json").content("""
                {"amount":10,"paidOn":"2026-12-12","method":"CASH","accountId":2}"""))
                .andExpect(status().isBadRequest());

        mvc.perform(get("/accounting/api/reports/cash").param("from", "2026-12-01").param("to", "2026-12-31"))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.rows[0].inflow", closeTo(120, 0.001)))
                .andExpect(jsonPath("$.rows[0].balance", closeTo(1120, 0.001)))
                .andExpect(jsonPath("$.rows[1].inflow", closeTo(30, 0.001)))
                .andExpect(jsonPath("$.rows[1].balance", closeTo(80, 0.001)))
                .andExpect(jsonPath("$.totalInflow", closeTo(150, 0.001)));
    }
}
