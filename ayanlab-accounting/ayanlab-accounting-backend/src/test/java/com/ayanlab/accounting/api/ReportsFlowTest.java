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

/** Satış, tahsilat (yaşlandırma) ve gelir-gider raporları. H2 (PostgreSQL modu). */
@SpringBootTest(properties = {
        "spring.datasource.url=jdbc:h2:mem:accounting_reports;MODE=PostgreSQL;DATABASE_TO_LOWER=TRUE;DEFAULT_NULL_ORDERING=HIGH",
        "spring.datasource.username=sa",
        "spring.datasource.password=",
        "accounting.demo.reset-on-startup=false",
        "accounting.authz.publish.enabled=false"
})
@AutoConfigureMockMvc
class ReportsFlowTest {

    @Autowired
    MockMvc mvc;

    @Test
    void salesCollectionsAndIncomeReports() throws Exception {
        mvc.perform(put("/accounting/api/business").contentType("application/json").content("""
                {"name":"Report Co","stateCode":"CA","nexusStates":["CA"]}"""))
                .andExpect(status().isOk());
        mvc.perform(post("/accounting/api/customers").contentType("application/json").content("""
                {"name":"Report Customer","shipState":"CA"}"""))
                .andExpect(status().isOk());
        mvc.perform(post("/accounting/api/products").contentType("application/json").content("""
                {"name":"Service","unitPrice":100,"taxable":false}"""))
                .andExpect(status().isOk());

        // Vadeli, geçmiş tarihli (gecikmiş) fatura: 2026-01-01 düzenleme, 2026-01-31 vade.
        mvc.perform(post("/accounting/api/invoices").contentType("application/json").content("""
                {"customerId":1,"issueDate":"2026-01-01","dueDate":"2026-01-31","lines":[{"productId":1,"quantity":2}]}"""))
                .andExpect(status().isOk());
        mvc.perform(post("/accounting/api/invoices/1/send")).andExpect(status().isOk());
        // Vadesiz fatura (planlanmamış).
        mvc.perform(post("/accounting/api/invoices").contentType("application/json").content("""
                {"customerId":1,"issueDate":"2026-01-02","lines":[{"productId":1,"quantity":1}]}"""))
                .andExpect(status().isOk());
        mvc.perform(post("/accounting/api/invoices/2/send")).andExpect(status().isOk());
        // Taslak: hiçbir raporda görünmemeli.
        mvc.perform(post("/accounting/api/invoices").contentType("application/json").content("""
                {"customerId":1,"issueDate":"2026-01-03","lines":[{"productId":1,"quantity":1}]}"""))
                .andExpect(status().isOk());

        mvc.perform(get("/accounting/api/reports/sales").param("from", "2026-01-01").param("to", "2026-01-31"))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.rows", hasSize(2)))
                .andExpect(jsonPath("$.rows[0].customer").value("Report Customer"))
                .andExpect(jsonPath("$.totals.total").value(300.00));

        mvc.perform(get("/accounting/api/reports/collections").param("from", "2026-01-01").param("to", "2026-12-31"))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.unplanned").value(100.00))
                .andExpect(jsonPath("$.overdue").value(200.00))
                .andExpect(jsonPath("$.buckets", hasSize(7)));

        mvc.perform(get("/accounting/api/reports/income-expense").param("from", "2026-01-01").param("to", "2026-01-31"))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.income").value(300.00))
                .andExpect(jsonPath("$.expensesAvailable").value(false));
    }
}
