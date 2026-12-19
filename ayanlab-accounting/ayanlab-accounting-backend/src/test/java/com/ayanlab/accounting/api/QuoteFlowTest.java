package com.ayanlab.accounting.api;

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

/** Teklif: oluşturma, gönderme, kabul, faturaya dönüştürme ve geçersiz geçişler. H2 (PostgreSQL modu). */
@SpringBootTest(properties = {
        "spring.datasource.url=jdbc:h2:mem:accounting_quotes;MODE=PostgreSQL;DATABASE_TO_LOWER=TRUE;DEFAULT_NULL_ORDERING=HIGH",
        "spring.datasource.username=sa",
        "spring.datasource.password=",
        "accounting.demo.reset-on-startup=false",
        "accounting.authz.publish.enabled=false"
})
@AutoConfigureMockMvc
class QuoteFlowTest {

    @Autowired
    MockMvc mvc;

    @Test
    void quoteLifecycleAndConversion() throws Exception {
        mvc.perform(put("/accounting/api/business").contentType("application/json").content("""
                {"name":"Quote Test Co","stateCode":"CA","nexusStates":["CA"]}"""))
                .andExpect(status().isOk());
        mvc.perform(post("/accounting/api/customers").contentType("application/json").content("""
                {"name":"Quote Customer","shipState":"CA"}"""))
                .andExpect(status().isOk());

        mvc.perform(post("/accounting/api/quotes").contentType("application/json").content("""
                {"customerId":1,"issueDate":"2026-12-01","validUntil":"2026-12-31","title":"Paket",
                 "lines":[{"description":"Danışmanlık","quantity":2,"unitPrice":100,"taxable":false}]}"""))
                .andExpect(status().isCreated())
                .andExpect(jsonPath("$.status").value("DRAFT"))
                .andExpect(jsonPath("$.number").value("TEK-2026-00001"))
                .andExpect(jsonPath("$.total").value(200.00))
                .andExpect(jsonPath("$.lines", hasSize(1)));

        // Taslak doğrudan kabul edilemez.
        mvc.perform(post("/accounting/api/quotes/1/accept")).andExpect(status().isConflict());

        mvc.perform(post("/accounting/api/quotes/1/send")).andExpect(status().isOk())
                .andExpect(jsonPath("$.status").value("SENT"));
        mvc.perform(post("/accounting/api/quotes/1/accept")).andExpect(status().isOk())
                .andExpect(jsonPath("$.status").value("ACCEPTED"));

        // Kabul edilen teklif faturaya dönüşür; teklif CONVERTED olur ve ikinci dönüşüm reddedilir.
        mvc.perform(post("/accounting/api/quotes/1/convert")).andExpect(status().isOk())
                .andExpect(jsonPath("$.quote.status").value("CONVERTED"))
                .andExpect(jsonPath("$.invoiceNumber").exists());
        mvc.perform(post("/accounting/api/quotes/1/convert")).andExpect(status().isConflict());

        // Reddedilen teklif faturaya çevrilemez değil, ama reddedilmiş olarak kalır.
        mvc.perform(post("/accounting/api/quotes").contentType("application/json").content("""
                {"customerId":1,"issueDate":"2026-12-02","lines":[{"description":"Ek iş","quantity":1,"unitPrice":50}]}"""))
                .andExpect(status().isCreated());
        mvc.perform(post("/accounting/api/quotes/2/send")).andExpect(status().isOk());
        mvc.perform(post("/accounting/api/quotes/2/reject")).andExpect(status().isOk())
                .andExpect(jsonPath("$.status").value("REJECTED"));

        mvc.perform(get("/accounting/api/quotes")).andExpect(status().isOk())
                .andExpect(jsonPath("$", hasSize(2)));
    }

    @Test
    void rejectsEmptyLinesAndBadValidity() throws Exception {
        mvc.perform(post("/accounting/api/quotes").contentType("application/json").content("""
                {"customerId":1,"issueDate":"2026-12-01","lines":[]}"""))
                .andExpect(status().isBadRequest());
        mvc.perform(post("/accounting/api/quotes").contentType("application/json").content("""
                {"customerId":1,"issueDate":"2026-12-10","validUntil":"2026-12-01",
                 "lines":[{"description":"X","quantity":1,"unitPrice":10}]}"""))
                .andExpect(status().isBadRequest());
    }
}
