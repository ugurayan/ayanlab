package com.ayanlab.accounting.api;

import static org.hamcrest.Matchers.hasSize;
import static org.hamcrest.Matchers.is;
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

/** Depo kartı: resmi ad/görünen ad, US adresi, tek varsayılan depo, adres arama proxy'si ve yetki eşlemesi. H2. */
@SpringBootTest(properties = {
        "spring.datasource.url=jdbc:h2:mem:warehouse_profile;MODE=PostgreSQL;DATABASE_TO_LOWER=TRUE;DEFAULT_NULL_ORDERING=HIGH",
        "spring.datasource.username=sa",
        "spring.datasource.password=",
        "accounting.demo.reset-on-startup=false",
        "accounting.authz.publish.enabled=false",
        "platform.api-url=http://127.0.0.1:9",
        "spring.jpa.hibernate.ddl-auto=none"
})
@AutoConfigureMockMvc
class WarehouseProfileTest {

    @Autowired
    MockMvc mvc;

    @Test
    void warehouseProfileAndDefaultFlag() throws Exception {
        // İlk depo otomatik varsayılan olur; görünen ad boşsa resmi ad kullanılır
        mvc.perform(post("/accounting/api/stock/warehouses").contentType("application/json").content("""
                {"name":"Main Warehouse Inc.","address":"1 Market St","addressLine2":"Floor 2","city":"Los Angeles",
                 "stateCode":"ca","postalCode":"90001","description":"Front store stock"}
                """))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.displayName").value("Main Warehouse Inc."))
                .andExpect(jsonPath("$.stateCode").value("CA"))
                .andExpect(jsonPath("$.countryCode").value("US"))
                .andExpect(jsonPath("$.defaultWarehouse").value(true));

        // İkinci depo varsayılan seçilirse ilki varsayılan olmaktan çıkar
        String annex = mvc.perform(post("/accounting/api/stock/warehouses").contentType("application/json").content("""
                {"name":"Annex","displayName":"Annex Depo","address":"9 Pine Rd","city":"Dallas","stateCode":"TX",
                 "postalCode":"75201-1234","defaultWarehouse":true}
                """))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.defaultWarehouse").value(true))
                .andReturn().getResponse().getContentAsString();
        long annexId = Long.parseLong(annex.replaceAll(".*\"id\":(\\d+).*", "$1"));

        mvc.perform(get("/accounting/api/stock/warehouses")).andExpect(status().isOk())
                .andExpect(jsonPath("$", hasSize(2)))
                .andExpect(jsonPath("$[0].name").value("Annex"))
                .andExpect(jsonPath("$[0].defaultWarehouse").value(true))
                .andExpect(jsonPath("$[1].defaultWarehouse").value(false))
                .andExpect(jsonPath("$[0].productCount").value(0));

        // Geçersiz posta kodu reddedilir
        mvc.perform(post("/accounting/api/stock/warehouses").contentType("application/json").content("""
                {"name":"Bad zip","postalCode":"ABCDE"}
                """)).andExpect(status().isBadRequest());

        // Güncelleme: adres 2 ve açıklama değişir, varsayılan kaldırılmaya çalışılırsa ilk depo yine varsayılan kalır
        mvc.perform(put("/accounting/api/stock/warehouses/" + annexId).contentType("application/json").content("""
                {"name":"Annex","address":"9 Pine Rd","addressLine2":"Suite 4","city":"Dallas","stateCode":"TX",
                 "postalCode":"75201","description":"Overflow","defaultWarehouse":false}
                """))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.addressLine2").value("Suite 4"))
                .andExpect(jsonPath("$.defaultWarehouse").value(true));

        mvc.perform(get("/accounting/api/stock/warehouses/" + annexId)).andExpect(status().isOk())
                .andExpect(jsonPath("$.description").value("Overflow"))
                .andExpect(jsonPath("$.products", hasSize(0)));
        mvc.perform(get("/accounting/api/stock/warehouses/" + annexId + "/movements")).andExpect(status().isOk());

        // Adres araması 3 karakterden kısa girdide platforma gitmeden boş döner
        mvc.perform(get("/accounting/api/stock/places/autocomplete").param("input", "ab"))
                .andExpect(status().isOk()).andExpect(jsonPath("$", hasSize(0)));
        // Platform erişilemezse arama boş döner ama uygulama hata vermez
        mvc.perform(get("/accounting/api/stock/places/autocomplete").param("input", "1 Market"))
                .andExpect(status().isOk()).andExpect(jsonPath("$", hasSize(0)));
        mvc.perform(get("/accounting/api/stock/places/details").param("placeId", "bad id!"))
                .andExpect(status().isOk()).andExpect(jsonPath("$.placeId").doesNotExist());
    }

    @Test
    void warehouseWritesRequireStockUpdatePermission() throws Exception {
        mvc.perform(put("/accounting/api/stock/warehouses/1").header("X-Test-Permissions", "accounting:stock:read")
                .contentType("application/json").content("{\"name\":\"X\"}"))
                .andExpect(status().isForbidden());
        mvc.perform(get("/accounting/api/stock/warehouses").header("X-Test-Permissions", "accounting:stock:read"))
                .andExpect(status().isOk());
    }
}
