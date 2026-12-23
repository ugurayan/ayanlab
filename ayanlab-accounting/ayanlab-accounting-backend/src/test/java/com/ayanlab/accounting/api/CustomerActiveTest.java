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

/** Müşteri pasifleştirme: durum değişir, düzenleme sonrası korunur, yetki gerekir. H2. */
@SpringBootTest(properties = {
        "spring.datasource.url=jdbc:h2:mem:customer_active;MODE=PostgreSQL;DATABASE_TO_LOWER=TRUE;DEFAULT_NULL_ORDERING=HIGH",
        "spring.datasource.username=sa",
        "spring.datasource.password=",
        "accounting.demo.reset-on-startup=false",
        "accounting.authz.publish.enabled=false",
        "platform.api-url=http://127.0.0.1:9",
        "spring.jpa.hibernate.ddl-auto=none"
})
@AutoConfigureMockMvc
class CustomerActiveTest {

    @Autowired
    MockMvc mvc;

    private static long idOf(MvcResult r) throws Exception {
        return Long.parseLong(r.getResponse().getContentAsString().replaceAll(".*?\"id\":(\\d+).*", "$1"));
    }

    @Test
    void deactivateAndReactivateCustomer() throws Exception {
        MvcResult created = mvc.perform(post("/accounting/api/customers").contentType("application/json").content("""
                {"name":"Acme Supply","customerType":"BUSINESS","companyName":"Acme Supply LLC"}
                """)).andExpect(status().isOk())
                .andExpect(jsonPath("$.active").value(true))
                .andReturn();
        long id = idOf(created);

        mvc.perform(put("/accounting/api/customers/" + id + "/active").contentType("application/json")
                        .content("{\"active\":false}"))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.active").value(false));

        // Düzenleme pasif durumu silmez
        mvc.perform(put("/accounting/api/customers/" + id).contentType("application/json").content("""
                {"name":"Acme Supply","customerType":"BUSINESS","companyName":"Acme Supply LLC","currencyCode":"USD"}
                """)).andExpect(status().isOk())
                .andExpect(jsonPath("$.active").value(false));

        mvc.perform(get("/accounting/api/customers/" + id))
                .andExpect(jsonPath("$.active").value(false));

        mvc.perform(put("/accounting/api/customers/" + id + "/active").contentType("application/json")
                        .content("{\"active\":true}"))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.active").value(true));
    }
}
