package com.ayanlab.accounting.api;

import static org.hamcrest.Matchers.containsString;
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

/** Depo kodu/tipi, negatif stok izni ve irsaliye onay yetkileri. H2. */
@SpringBootTest(properties = {
        "spring.datasource.url=jdbc:h2:mem:stock_workflow_rules;MODE=PostgreSQL;DATABASE_TO_LOWER=TRUE;DEFAULT_NULL_ORDERING=HIGH",
        "spring.datasource.username=sa",
        "spring.datasource.password=",
        "accounting.demo.reset-on-startup=false",
        "accounting.authz.publish.enabled=false",
        "spring.jpa.hibernate.ddl-auto=none"
})
@AutoConfigureMockMvc
class StockWorkflowRulesTest {

    @Autowired
    MockMvc mvc;

    private static long id(String body) {
        return Long.parseLong(body.replaceAll(".*\"id\":(\\d+).*", "$1"));
    }

    @Test
    void warehouseCodeTypeAndNegativeStock() throws Exception {
        String strict = mvc.perform(post("/accounting/api/stock/warehouses").contentType("application/json").content("""
                {"name":"Strict","code":"nyc-01","warehouseType":"THIRD_PARTY","contactName":"Dana Ortiz",
                 "contactPhone":"+1 212 555 0100","stateCode":"NY"}
                """)).andExpect(status().isOk())
                .andExpect(jsonPath("$.code").value("NYC-01"))
                .andExpect(jsonPath("$.warehouseType").value("THIRD_PARTY"))
                .andExpect(jsonPath("$.allowNegativeStock").value(false))
                .andReturn().getResponse().getContentAsString();
        long strictId = id(strict);

        // Kod benzersiz; geçersiz tip reddedilir
        mvc.perform(post("/accounting/api/stock/warehouses").contentType("application/json").content("""
                {"name":"Dup","code":"NYC-01"}
                """)).andExpect(status().isBadRequest()).andExpect(jsonPath("$.error").value(containsString("NYC-01")));
        mvc.perform(post("/accounting/api/stock/warehouses").contentType("application/json").content("""
                {"name":"Bad type","warehouseType":"SHED"}
                """)).andExpect(status().isBadRequest());

        // Kodsuz depo: WH-<id> atanır
        String loose = mvc.perform(post("/accounting/api/stock/warehouses").contentType("application/json").content("""
                {"name":"Loose","allowNegativeStock":true}
                """)).andExpect(status().isOk())
                .andExpect(jsonPath("$.code").value(containsString("WH-")))
                .andReturn().getResponse().getContentAsString();
        long looseId = id(loose);

        String product = mvc.perform(post("/accounting/api/products").contentType("application/json").content("""
                {"name":"Negative Test Item","unitPrice":5.00,"taxable":true,"sku":"NEG-1","trackStock":true}
                """)).andExpect(status().isOk()).andReturn().getResponse().getContentAsString();
        long productId = id(product);

        // Stok yok: sıfır stoklu, negatif izni olmayan depodan çıkış reddedilir
        mvc.perform(post("/accounting/api/stock/delivery-notes").contentType("application/json").content("""
                {"direction":"OUT","warehouseId":%d,"issueDate":"2026-12-20","lines":[{"productId":%d,"quantity":3}]}
                """.formatted(strictId, productId))).andExpect(status().isBadRequest());

        // Negatif izni olan depoda çıkış tamamlanabilir ve stok eksiye düşer
        String out = mvc.perform(post("/accounting/api/stock/delivery-notes").contentType("application/json").content("""
                {"direction":"OUT","warehouseId":%d,"issueDate":"2026-12-20","lines":[{"productId":%d,"quantity":3}]}
                """.formatted(looseId, productId))).andExpect(status().isOk())
                .andReturn().getResponse().getContentAsString();
        long outId = id(out);
        mvc.perform(post("/accounting/api/stock/delivery-notes/" + outId + "/approve")
                .header("X-Test-User", "00000000-0000-0000-0000-000000000002")).andExpect(status().isOk());
        mvc.perform(post("/accounting/api/stock/delivery-notes/" + outId + "/complete"))
                .andExpect(jsonPath("$.status").value("COMPLETED"));
        mvc.perform(get("/accounting/api/stock/warehouses/" + looseId)).andExpect(status().isOk())
                .andExpect(jsonPath("$.products[0].onHand").value(-3));

        // Düzenleme: tip ve irtibat güncellenir
        mvc.perform(put("/accounting/api/stock/warehouses/" + strictId).contentType("application/json").content("""
                {"name":"Strict","code":"NYC-01","warehouseType":"TRANSIT","contactName":"Riley Chen","stateCode":"NY"}
                """)).andExpect(status().isOk())
                .andExpect(jsonPath("$.warehouseType").value("TRANSIT"))
                .andExpect(jsonPath("$.contactName").value("Riley Chen"));
    }

    @Test
    void deliveryNotePermissionsAreSeparateFromStockRead() throws Exception {
        // Yalnızca stok okuma yetkisi: irsaliye oluşturma ve onay reddedilir, listeleme açık
        mvc.perform(post("/accounting/api/stock/delivery-notes").header("X-Test-Permissions", "accounting:stock:read")
                .contentType("application/json").content("""
                {"direction":"IN","warehouseId":1,"issueDate":"2026-12-20","lines":[{"productId":1,"quantity":1}]}
                """)).andExpect(status().isForbidden());
        mvc.perform(post("/accounting/api/stock/delivery-notes/1/approve").header("X-Test-Permissions", "accounting:stock:*"))
                .andExpect(status().isForbidden());
        mvc.perform(get("/accounting/api/stock/delivery-notes").header("X-Test-Permissions", "accounting:stock:read"))
                .andExpect(status().isOk());
        mvc.perform(get("/accounting/api/stock/delivery-notes").param("status", "IN_PROGRESS")
                .header("X-Test-Permissions", "accounting:stock:read")).andExpect(status().isOk());
    }
}
