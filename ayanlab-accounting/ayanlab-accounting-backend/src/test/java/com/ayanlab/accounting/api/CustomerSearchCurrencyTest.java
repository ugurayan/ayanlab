package com.ayanlab.accounting.api;

import static org.hamcrest.Matchers.hasSize;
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

/** Müşteri arama, kişi/şirket alanları, EIN doğrulaması ve çoklu para birimi teklifleri. H2 (PostgreSQL modu). */
@SpringBootTest(properties = {
        "spring.datasource.url=jdbc:h2:mem:accounting_customer_currency;MODE=PostgreSQL;DATABASE_TO_LOWER=TRUE;DEFAULT_NULL_ORDERING=HIGH",
        "spring.datasource.username=sa",
        "spring.datasource.password=",
        "accounting.demo.reset-on-startup=false",
        "accounting.authz.publish.enabled=false"
})
@AutoConfigureMockMvc
class CustomerSearchCurrencyTest {

    @Autowired
    MockMvc mvc;

    @Autowired
    com.fasterxml.jackson.databind.ObjectMapper json;

    @Test
    void searchMatchesNameCompanyAndTaxId() throws Exception {
        mvc.perform(put("/accounting/api/business").contentType("application/json").content("""
                {"name":"Search Co","stateCode":"CA","nexusStates":["CA"]}"""))
                .andExpect(status().isOk());
        mvc.perform(post("/accounting/api/customers").contentType("application/json").content("""
                {"name":"Acme Supply","companyName":"Acme Supply LLC","taxId":"12-3456789","customerType":"BUSINESS","shipState":"CA"}"""))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.taxId").value("123456789"))
                .andExpect(jsonPath("$.currencyCode").value("USD"));
        mvc.perform(post("/accounting/api/customers").contentType("application/json").content("""
                {"name":"Jane Doe","customerType":"INDIVIDUAL","taxId":"987-65-4321","currencyCode":"EUR","rateType":"BUY"}"""))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.customerType").value("INDIVIDUAL"))
                .andExpect(jsonPath("$.rateType").value("BUY"));

        // Ad, şirket unvanı ve vergi no ile arama; büyük/küçük harf duyarsız.
        mvc.perform(get("/accounting/api/customers").param("q", "acme")).andExpect(status().isOk())
                .andExpect(jsonPath("$", hasSize(1)));
        mvc.perform(get("/accounting/api/customers").param("q", "456789")).andExpect(status().isOk())
                .andExpect(jsonPath("$", hasSize(1)));
        mvc.perform(get("/accounting/api/customers").param("q", "xyz")).andExpect(status().isOk())
                .andExpect(jsonPath("$", hasSize(0)));
    }

    @Test
    void rejectsMalformedTaxIdAndUnknownCurrency() throws Exception {
        mvc.perform(post("/accounting/api/customers").contentType("application/json").content("""
                {"name":"Bad Tax","taxId":"12345"}"""))
                .andExpect(status().isBadRequest());
        mvc.perform(post("/accounting/api/customers").contentType("application/json").content("""
                {"name":"Bad Currency","currencyCode":"ZZZ"}"""))
                .andExpect(status().isBadRequest());
    }

    @Test
    void foreignCurrencyQuoteNeedsRateAndCannotBeConvertedYet() throws Exception {
        mvc.perform(put("/accounting/api/business").contentType("application/json").content("""
                {"name":"Search Co","stateCode":"CA","nexusStates":["CA"]}"""))
                .andExpect(status().isOk());
        var created = mvc.perform(post("/accounting/api/customers").contentType("application/json").content("""
                {"name":"Euro Client","customerType":"BUSINESS","currencyCode":"EUR"}"""))
                .andExpect(status().isOk()).andReturn();
        long customerId = json.readTree(created.getResponse().getContentAsString()).get("id").asLong();

        mvc.perform(post("/accounting/api/quotes").contentType("application/json").content("""
                {"customerId":%d,"issueDate":"2026-12-01","currencyCode":"EUR",
                 "lines":[{"description":"Paket","quantity":2,"unitPrice":100}]}""".formatted(customerId)))
                .andExpect(status().isBadRequest());

        mvc.perform(post("/accounting/api/quotes").contentType("application/json").content("""
                {"customerId":%d,"issueDate":"2026-12-01","currencyCode":"EUR","exchangeRate":1.1,
                 "lines":[{"description":"Paket","quantity":2,"unitPrice":100,"taxable":false}]}""".formatted(customerId)))
                .andExpect(status().isCreated())
                .andExpect(jsonPath("$.currencyCode").value("EUR"))
                .andExpect(jsonPath("$.total").value(200.00))
                .andExpect(jsonPath("$.totalUsd").value(220.00));

        mvc.perform(post("/accounting/api/quotes/" + quoteId(customerId) + "/send")).andExpect(status().isOk());
        mvc.perform(post("/accounting/api/quotes/" + quoteId(customerId) + "/accept")).andExpect(status().isOk());
        mvc.perform(post("/accounting/api/quotes/" + quoteId(customerId) + "/convert")).andExpect(status().isConflict());
    }

    private long quoteId(long customerId) throws Exception {
        var list = mvc.perform(get("/accounting/api/quotes")).andReturn();
        var quotes = json.readTree(list.getResponse().getContentAsString());
        for (var q : quotes) {
            if (q.get("customerId").asLong() == customerId) {
                return q.get("id").asLong();
            }
        }
        throw new IllegalStateException("quote not found");
    }
}
