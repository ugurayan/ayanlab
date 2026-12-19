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

/** Fatura ve teklif şablonları: oluşturma, listeleme, tek varsayılan kuralı, geçersiz tür. H2 (PostgreSQL modu). */
@SpringBootTest(properties = {
        "spring.datasource.url=jdbc:h2:mem:accounting_templates;MODE=PostgreSQL;DATABASE_TO_LOWER=TRUE;DEFAULT_NULL_ORDERING=HIGH",
        "spring.datasource.username=sa",
        "spring.datasource.password=",
        "accounting.demo.reset-on-startup=false",
        "accounting.authz.publish.enabled=false"
})
@AutoConfigureMockMvc
class DocumentTemplateFlowTest {

    @Autowired
    MockMvc mvc;

    @Test
    void createListAndSingleDefault() throws Exception {
        mvc.perform(post("/accounting/api/document-templates").contentType("application/json").content("""
                {"docType":"INVOICE","name":"Standart","documentTitle":"Fatura","footerNote":"Teşekkürler"}"""))
                .andExpect(status().isCreated())
                .andExpect(jsonPath("$.defaultTemplate").value(true))
                .andExpect(jsonPath("$.showTaxBreakdown").value(true));

        // İkinci şablon varsayılan istenmezse varsayılan olmaz.
        mvc.perform(post("/accounting/api/document-templates").contentType("application/json").content("""
                {"docType":"INVOICE","name":"Kısa","documentTitle":"Invoice","showTaxBreakdown":false}"""))
                .andExpect(status().isCreated())
                .andExpect(jsonPath("$.defaultTemplate").value(false));

        // Varsayılan devredilince öncekinin varsayılanlığı kalkar.
        mvc.perform(put("/accounting/api/document-templates/2").contentType("application/json").content("""
                {"docType":"INVOICE","name":"Kısa","documentTitle":"Invoice","showTaxBreakdown":false,"defaultTemplate":true}"""))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.defaultTemplate").value(true));
        mvc.perform(get("/accounting/api/document-templates/1"))
                .andExpect(jsonPath("$.defaultTemplate").value(false));

        mvc.perform(get("/accounting/api/document-templates").param("type", "INVOICE"))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$", hasSize(2)));

        // Teklif türü ayrı listelenir; ilk kayıt otomatik varsayılan olur.
        mvc.perform(post("/accounting/api/document-templates").contentType("application/json").content("""
                {"docType":"QUOTE","name":"Teklif","documentTitle":"Teklif","headerNote":"30 gün geçerli"}"""))
                .andExpect(status().isCreated())
                .andExpect(jsonPath("$.defaultTemplate").value(true));
        mvc.perform(get("/accounting/api/document-templates").param("type", "QUOTE"))
                .andExpect(jsonPath("$", hasSize(1)));
    }

    @Test
    void rejectsUnknownTypeAndBlankTitle() throws Exception {
        mvc.perform(post("/accounting/api/document-templates").contentType("application/json").content("""
                {"docType":"RECEIPT","name":"X","documentTitle":"X"}"""))
                .andExpect(status().isBadRequest());
        mvc.perform(post("/accounting/api/document-templates").contentType("application/json").content("""
                {"docType":"INVOICE","name":"X","documentTitle":" "}"""))
                .andExpect(status().isBadRequest());
    }
}
