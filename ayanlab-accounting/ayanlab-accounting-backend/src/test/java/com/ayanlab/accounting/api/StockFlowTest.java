package com.ayanlab.accounting.api;

import static org.hamcrest.Matchers.closeTo;
import static org.hamcrest.Matchers.containsString;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.get;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.post;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.put;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.content;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.jsonPath;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.status;

import org.junit.jupiter.api.Test;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.test.context.SpringBootTest;
import org.springframework.boot.test.autoconfigure.web.servlet.AutoConfigureMockMvc;
import org.springframework.test.web.servlet.MockMvc;

/** Stok akışı: depo, başlangıç stoku, irsaliye, yetersiz stok kuralı, transfer, fiyat listesi, rapor. H2. */
@SpringBootTest(properties = {
        "spring.datasource.url=jdbc:h2:mem:stock;MODE=PostgreSQL;DATABASE_TO_LOWER=TRUE;DEFAULT_NULL_ORDERING=HIGH",
        "spring.datasource.username=sa",
        "spring.datasource.password=",
        "accounting.demo.reset-on-startup=false",
        "accounting.authz.publish.enabled=false",
        "spring.jpa.hibernate.ddl-auto=none"
})
@AutoConfigureMockMvc
class StockFlowTest {

    @Autowired
    MockMvc mvc;

    private long id(String body) {
        return Long.parseLong(body.replaceAll(".*\"id\":(\\d+).*", "$1"));
    }

    @Test
    void stockRulesEndToEnd() throws Exception {
        String main = mvc.perform(post("/accounting/api/stock/warehouses").contentType("application/json")
                .content("""
                        {"name":"Main warehouse","address":"1 Market St","stateCode":"ca"}
                        """)).andExpect(status().isOk()).andReturn().getResponse().getContentAsString();
        String annex = mvc.perform(post("/accounting/api/stock/warehouses").contentType("application/json")
                .content("""
                        {"name":"Annex","stateCode":"TX"}
                        """)).andExpect(status().isOk()).andReturn().getResponse().getContentAsString();
        long mainId = id(main);
        long annexId = id(annex);

        String product = mvc.perform(post("/accounting/api/products").contentType("application/json").content("""
                {"name":"Widget","unitPrice":10.00,"taxable":true,"sku":"WID-1","category":"Widgets",
                 "purchasePrice":4.00,"trackStock":true,"openingStock":10,"openingWarehouseId":%d}
                """.formatted(mainId))).andExpect(status().isOk())
                .andExpect(jsonPath("$.sku").value("WID-1"))
                .andReturn().getResponse().getContentAsString();
        long productId = id(product);

        // SKU tekrarı açık bir hata olarak reddedilmeli
        mvc.perform(post("/accounting/api/products").contentType("application/json").content("""
                {"name":"Copy","unitPrice":1.00,"sku":"WID-1"}
                """)).andExpect(status().isBadRequest())
                .andExpect(jsonPath("$.error").value(containsString("WID-1")));

        // Giden irsaliye: IN_PROGRESS açılır, stok tamamlanana kadar düşmez
        String deliveryOut = mvc.perform(post("/accounting/api/stock/delivery-notes").contentType("application/json").content("""
                {"direction":"OUT","warehouseId":%d,"counterparty":"Acme LLC","deliveryMethod":"CARRIER",
                 "driverName":"Sam","vehiclePlate":"7ABC123","issueDate":"2026-12-18",
                 "lines":[{"productId":%d,"quantity":4}]}
                """.formatted(mainId, productId))).andExpect(status().isOk())
                .andExpect(jsonPath("$.number").value(org.hamcrest.Matchers.startsWith("GI-")))
                .andExpect(jsonPath("$.status").value("IN_PROGRESS"))
                .andExpect(jsonPath("$.lines[0].quantity").value(4))
                .andReturn().getResponse().getContentAsString();
        long noteId = id(deliveryOut);
        // Tamamlanmadan önce stok hâlâ 10: rapor değişmez (kontrol aşağıda)
        mvc.perform(post("/accounting/api/stock/delivery-notes/" + noteId + "/complete")).andExpect(status().isConflict());
        mvc.perform(post("/accounting/api/stock/delivery-notes/" + noteId + "/approve")).andExpect(status().isForbidden());
        mvc.perform(post("/accounting/api/stock/delivery-notes/" + noteId + "/approve")
                .header("X-Test-User", "00000000-0000-0000-0000-000000000002")
                .contentType("application/json").content("{\"note\":\"ok\"}"))
                .andExpect(jsonPath("$.status").value("APPROVED"));
        mvc.perform(post("/accounting/api/stock/delivery-notes/" + noteId + "/complete"))
                .andExpect(jsonPath("$.status").value("COMPLETED"));

        // Stoktan fazla çıkış reddedilir (kalan 6)
        mvc.perform(post("/accounting/api/stock/delivery-notes").contentType("application/json").content("""
                {"direction":"OUT","warehouseId":%d,"issueDate":"2026-12-18",
                 "lines":[{"productId":%d,"quantity":9}]}
                """.formatted(mainId, productId))).andExpect(status().isBadRequest())
                .andExpect(jsonPath("$.error").value(containsString("Not enough stock")));

        // Depolar arası transfer: yeni transfer IN_PROGRESS açılır, stok henüz hareket etmez
        String transfer = mvc.perform(post("/accounting/api/stock/transfers").contentType("application/json").content("""
                {"fromWarehouseId":%d,"toWarehouseId":%d,"deliveredBy":"Ann","receivedBy":"Ben",
                 "issueDate":"2026-12-18","lines":[{"productId":%d,"quantity":2}],"title":"Restock"}
                """.formatted(mainId, annexId, productId))).andExpect(status().isOk())
                .andExpect(jsonPath("$.number").value(org.hamcrest.Matchers.startsWith("TRF-")))
                .andExpect(jsonPath("$.status").value("IN_PROGRESS"))
                .andExpect(jsonPath("$.events[0].action").value("CREATED"))
                .andReturn().getResponse().getContentAsString();
        long transferId = id(transfer);

        // Tamamlama onaydan önce reddedilir
        mvc.perform(post("/accounting/api/stock/transfers/" + transferId + "/complete")).andExpect(status().isConflict());

        // Onay yetkisi olmayan kullanıcı onaylayamaz
        mvc.perform(post("/accounting/api/stock/transfers/" + transferId + "/approve")
                .header("X-Test-Permissions", "accounting:stock:*")).andExpect(status().isForbidden());

        // Dört göz: oluşturan kişi kendi transferini onaylayamaz
        mvc.perform(post("/accounting/api/stock/transfers/" + transferId + "/approve")
                .contentType("application/json").content("{\"note\":\"self\"}")).andExpect(status().isForbidden());

        // Onay ve tamamlama (başka kullanıcı): stok hareketi yalnızca tamamlanınca yazılır
        mvc.perform(post("/accounting/api/stock/transfers/" + transferId + "/approve")
                .header("X-Test-User", "00000000-0000-0000-0000-000000000002")
                .contentType("application/json").content("{\"note\":\"ok\"}"))
                .andExpect(jsonPath("$.status").value("APPROVED"))
                .andExpect(jsonPath("$.approvedBy").value("user:00000000-0000-0000-0000-000000000002"));
        mvc.perform(post("/accounting/api/stock/transfers/" + transferId + "/complete"))
                .andExpect(jsonPath("$.status").value("COMPLETED"))
                .andExpect(jsonPath("$.events[-1:].action").value("COMPLETED"));
        // Tamamlanmış transfer tekrar tamamlanamaz
        mvc.perform(post("/accounting/api/stock/transfers/" + transferId + "/complete")).andExpect(status().isConflict());

        // Düzeltme isteği ve yeniden gönderim; ret son durumdur
        String second = mvc.perform(post("/accounting/api/stock/transfers").contentType("application/json").content("""
                {"fromWarehouseId":%d,"toWarehouseId":%d,"issueDate":"2026-12-18",
                 "lines":[{"productId":%d,"quantity":1}]}
                """.formatted(mainId, annexId, productId))).andExpect(status().isOk())
                .andReturn().getResponse().getContentAsString();
        long secondId = id(second);
        mvc.perform(post("/accounting/api/stock/transfers/" + secondId + "/request-changes")
                .contentType("application/json").content("{\"note\":\"Quantity is wrong\"}"))
                .andExpect(jsonPath("$.status").value("CHANGES_REQUESTED"));
        mvc.perform(put("/accounting/api/stock/transfers/" + secondId).contentType("application/json").content("""
                {"fromWarehouseId":%d,"toWarehouseId":%d,"issueDate":"2026-12-18",
                 "lines":[{"productId":%d,"quantity":1}]}
                """.formatted(mainId, annexId, productId))).andExpect(jsonPath("$.status").value("IN_PROGRESS"));
        mvc.perform(post("/accounting/api/stock/transfers/" + secondId + "/reject")
                .contentType("application/json").content("{\"note\":\"Not needed\"}"))
                .andExpect(jsonPath("$.status").value("REJECTED"));
        mvc.perform(post("/accounting/api/stock/transfers/" + secondId + "/approve")).andExpect(status().isConflict());

        mvc.perform(get("/accounting/api/stock/transfers").param("status", "COMPLETED"))
                .andExpect(jsonPath("$[0].status").value("COMPLETED"));

        // Aynı depoya transfer reddedilir
        mvc.perform(post("/accounting/api/stock/transfers").contentType("application/json").content("""
                {"fromWarehouseId":%d,"toWarehouseId":%d,"issueDate":"2026-12-18",
                 "lines":[{"productId":%d,"quantity":1}]}
                """.formatted(mainId, mainId, productId))).andExpect(status().isBadRequest());

        // Rapor: toplam 6 adet (10 - 4 çıkış), satış değeri 60, maliyet 24, potansiyel kâr 36
        mvc.perform(get("/accounting/api/stock/report")).andExpect(status().isOk())
                .andExpect(jsonPath("$.totals.saleValue").value(closeTo(60.0, 0.001)))
                .andExpect(jsonPath("$.totals.costValue").value(closeTo(24.0, 0.001)))
                .andExpect(jsonPath("$.totals.potentialProfit").value(closeTo(36.0, 0.001)));

        // Fiyat listesi: tüm ürünlere %10 indirim
        mvc.perform(post("/accounting/api/stock/price-lists").contentType("application/json").content("""
                {"name":"Spring sale","scope":"ALL","bulkDiscountPercent":10}
                """)).andExpect(status().isOk())
                .andExpect(jsonPath("$.lines[0].newPrice").value(closeTo(9.0, 0.001)));

        // Depo listesi: görünen ad ve güncel stok özeti
        mvc.perform(get("/accounting/api/stock/warehouses")).andExpect(status().isOk())
                .andExpect(jsonPath("$[0].displayName").exists())
                .andExpect(jsonPath("$[0].productCount").exists());

        mvc.perform(get("/accounting/api/stock/movements")).andExpect(status().isOk())
                .andExpect(jsonPath("$[0].movementType").exists());
    }
}
