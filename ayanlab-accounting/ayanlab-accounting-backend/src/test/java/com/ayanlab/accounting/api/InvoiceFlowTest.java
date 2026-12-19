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
import org.springframework.boot.test.autoconfigure.web.servlet.AutoConfigureMockMvc;
import org.springframework.boot.test.context.SpringBootTest;
import org.springframework.test.web.servlet.MockMvc;

/** Uçtan uca: işletme -> müşteri -> ürün -> fatura (vergi) -> ödeme -> rapor. H2 (PostgreSQL modu). */
@SpringBootTest(properties = {
        "spring.datasource.url=jdbc:h2:mem:accounting;MODE=PostgreSQL;DATABASE_TO_LOWER=TRUE;DEFAULT_NULL_ORDERING=HIGH",
        "spring.datasource.username=sa",
        "spring.datasource.password=",
        "accounting.demo.reset-on-startup=false",
        "accounting.authz.publish.enabled=false"
})
@AutoConfigureMockMvc
class InvoiceFlowTest {

    @Autowired
    MockMvc mvc;

    @Test
    void endToEndCaliforniaInvoiceWithTaxAndPayment() throws Exception {
        mvc.perform(put("/accounting/api/business").contentType("application/json").content("""
                {"name":"Ayan Studio","stateCode":"CA","nexusStates":["CA","TX"]}
                """)).andExpect(status().isOk());

        String customer = mvc.perform(post("/accounting/api/customers").contentType("application/json").content("""
                {"name":"Acme LLC","email":"ap@acme.test","shipState":"ca","shipCity":"LA","shipZip":"90001"}
                """)).andExpect(status().isOk()).andReturn().getResponse().getContentAsString();
        long customerId = Long.parseLong(customer.replaceAll(".*\"id\":(\\d+).*", "$1"));

        mvc.perform(post("/accounting/api/products").contentType("application/json").content("""
                {"name":"Consulting hour","unitPrice":100.00,"taxable":true}
                """)).andExpect(status().isOk());

        String invoice = mvc.perform(post("/accounting/api/invoices").contentType("application/json").content("""
                {"customerId":%d,"issueDate":"2026-12-18","dueDate":"2027-01-17",
                 "lines":[{"description":"Consulting","quantity":2,"unitPrice":100.00,"taxable":true},
                          {"description":"Reimbursement","quantity":1,"unitPrice":50.00,"taxable":false}]}
                """.formatted(customerId)))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.status").value("DRAFT"))
                .andExpect(jsonPath("$.subtotal").value(250.00))
                .andExpect(jsonPath("$.stateTax").value(14.50))   // 200 * 7.25%
                .andExpect(jsonPath("$.total").value(264.50))
                .andReturn().getResponse().getContentAsString();
        long invoiceId = Long.parseLong(invoice.replaceAll(".*\"id\":(\\d+).*", "$1"));

        mvc.perform(post("/accounting/api/invoices/" + invoiceId + "/send"))
                .andExpect(jsonPath("$.status").value("SENT"));

        mvc.perform(post("/accounting/api/invoices/" + invoiceId + "/payments").contentType("application/json")
                        .content("""
                {"amount":100.00,"paidOn":"2026-12-20","method":"ACH"}
                """))
                .andExpect(jsonPath("$.status").value("PARTIALLY_PAID"))
                .andExpect(jsonPath("$.balanceDue").value(164.50));

        mvc.perform(post("/accounting/api/invoices/" + invoiceId + "/payments").contentType("application/json")
                        .content("""
                {"amount":164.50,"paidOn":"2026-12-28","method":"CARD"}
                """))
                .andExpect(jsonPath("$.status").value("PAID"));

        mvc.perform(get("/accounting/api/reports/sales-tax?from=2026-01-01&to=2026-12-31"))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.rows", hasSize(1)))
                .andExpect(jsonPath("$.rows[0].state").value("CA"))
                .andExpect(jsonPath("$.rows[0].taxTotal").value(closeTo(14.50, 0.001)));
    }

    @Test
    void nonNexusStateChargesNoTax() throws Exception {
        String customer = mvc.perform(post("/accounting/api/customers").contentType("application/json").content("""
                {"name":"NY Client","shipState":"NY"}
                """)).andReturn().getResponse().getContentAsString();
        long id = Long.parseLong(customer.replaceAll(".*\"id\":(\\d+).*", "$1"));

        mvc.perform(post("/accounting/api/invoices").contentType("application/json").content("""
                {"customerId":%d,"issueDate":"2026-12-18",
                 "lines":[{"description":"Work","quantity":1,"unitPrice":100.00}]}
                """.formatted(id)))
                .andExpect(jsonPath("$.taxTotal").value(0));
    }

    @Test
    void validationErrorReturns400() throws Exception {
        mvc.perform(post("/accounting/api/customers").contentType("application/json")
                        .content("{\"email\":\"x@y.z\"}"))
                .andExpect(status().isBadRequest());
    }
}
