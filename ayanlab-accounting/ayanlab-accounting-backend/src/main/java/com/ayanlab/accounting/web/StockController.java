package com.ayanlab.accounting.web;

import com.ayanlab.accounting.domain.DeliveryNote;
import com.ayanlab.accounting.domain.DeliveryNoteLine;
import com.ayanlab.accounting.domain.PriceList;
import com.ayanlab.accounting.domain.PriceListLine;
import com.ayanlab.accounting.domain.StockMovement;
import com.ayanlab.accounting.domain.StockTransfer;
import com.ayanlab.accounting.domain.StockTransferLine;
import com.ayanlab.accounting.domain.Warehouse;
import com.ayanlab.accounting.service.PlacesService;
import com.ayanlab.accounting.service.StockService;
import com.ayanlab.accounting.service.StockService.StockLevelRow;
import jakarta.validation.Valid;
import java.math.BigDecimal;
import java.util.ArrayList;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import org.springframework.web.bind.annotation.*;

@RestController
@RequestMapping("/accounting/api/stock")
public class StockController {

    private final StockService stock;
    private final PlacesService places;

    public StockController(StockService stock, PlacesService places) {
        this.stock = stock;
        this.places = places;
    }

    // ---- Depolar ----

    /** Depo listesi: görünen ad, adres ve güncel stok özeti. */
    @GetMapping("/warehouses")
    public List<Map<String, Object>> warehouses() {
        return stock.warehouseSummaries().stream().map(StockController::warehouseSummaryView).toList();
    }

    @PostMapping("/warehouses")
    public Map<String, Object> createWarehouse(@Valid @RequestBody StockApi.WarehouseRequest req) {
        return warehouseView(stock.saveWarehouse(toWarehouse(new Warehouse(), req)));
    }

    /** Depo detayı: kart bilgileri ve depodaki ürünler (stok miktarı sıfır olmayanlar). */
    @GetMapping("/warehouses/{id}")
    public Map<String, Object> warehouse(@PathVariable Long id) {
        Warehouse w = stock.warehouse(id);
        Map<String, Object> m = warehouseView(w);
        m.put("products", stock.warehouseProducts(id).stream().map(StockController::levelView).toList());
        return m;
    }

    @PutMapping("/warehouses/{id}")
    public Map<String, Object> updateWarehouse(@PathVariable Long id,
                                               @Valid @RequestBody StockApi.WarehouseRequest req) {
        return warehouseView(stock.saveWarehouse(toWarehouse(stock.warehouse(id), req)));
    }

    /** Depo stok geçmişi (bu depodaki hareketler, en yeni önce). */
    @GetMapping("/warehouses/{id}/movements")
    public List<Map<String, Object>> warehouseMovements(@PathVariable Long id) {
        stock.warehouse(id);
        return stock.warehouseMovements(id).stream().map(StockController::movementView).toList();
    }

    // ---- Adres arama (Google Places, platform üzerinden) ----

    @GetMapping("/places/autocomplete")
    public List<Map<String, Object>> placesAutocomplete(
            @RequestParam(name = "input", defaultValue = "") String input,
            @RequestParam(name = "lang", required = false) String lang,
            @RequestHeader(name = "Authorization", required = false) String authorization) {
        return places.autocomplete(input, lang, authorization);
    }

    @GetMapping("/places/details")
    public Map<String, Object> placesDetails(@RequestParam("placeId") String placeId,
                                             @RequestParam(name = "lang", required = false) String lang,
                                             @RequestHeader(name = "Authorization", required = false) String authorization) {
        return places.details(placeId, lang, authorization);
    }

    // ---- Stok defteri ve raporu ----

    @GetMapping("/movements")
    public List<Map<String, Object>> movements() {
        return stock.history().stream().map(StockController::movementView).toList();
    }

    @GetMapping("/report")
    public Map<String, Object> report() {
        List<StockLevelRow> rows = stock.stockReport();
        BigDecimal cost = BigDecimal.ZERO;
        BigDecimal sale = BigDecimal.ZERO;
        List<Map<String, Object>> out = new ArrayList<>();
        for (StockLevelRow r : rows) {
            cost = cost.add(r.costValue());
            sale = sale.add(r.saleValue());
            Map<String, Object> m = new LinkedHashMap<>();
            m.put("productId", r.product().getId());
            m.put("name", r.product().getName());
            m.put("sku", r.product().getSku());
            m.put("unit", r.product().getUnit());
            m.put("onHand", r.onHand());
            m.put("purchasePrice", r.product().getPurchasePrice());
            m.put("unitPrice", r.product().getUnitPrice());
            m.put("costValue", r.costValue());
            m.put("saleValue", r.saleValue());
            m.put("potentialProfit", r.potentialProfit());
            out.add(m);
        }
        Map<String, Object> totals = new LinkedHashMap<>();
        totals.put("saleValue", sale);
        totals.put("costValue", cost);
        totals.put("potentialProfit", sale.subtract(cost));
        Map<String, Object> body = new LinkedHashMap<>();
        body.put("totals", totals);
        body.put("rows", out);
        return body;
    }

    // ---- İrsaliyeler ----

    /** İrsaliye listesi. direction: OUT / IN; status: IN_PROGRESS, CHANGES_REQUESTED, APPROVED, REJECTED, COMPLETED. */
    @GetMapping("/delivery-notes")
    public List<Map<String, Object>> notes(@RequestParam(required = false) String direction,
                                           @RequestParam(name = "status", required = false) String status) {
        return stock.listNotes(direction, status).stream().map(n -> noteView(n, null)).toList();
    }

    @GetMapping("/delivery-notes/{id}")
    public Map<String, Object> note(@PathVariable Long id) {
        return noteDetailView(stock.note(id));
    }

    /** Yeni irsaliye her zaman IN_PROGRESS açılır; stok tamamlanınca hareket eder. */
    @PostMapping("/delivery-notes")
    public Map<String, Object> createNote(@Valid @RequestBody StockApi.DeliveryNoteRequest req) {
        return noteDetailView(stock.createNote(req));
    }

    @PutMapping("/delivery-notes/{id}")
    public Map<String, Object> updateNote(@PathVariable Long id, @Valid @RequestBody StockApi.DeliveryNoteRequest req) {
        return noteDetailView(stock.updateNote(id, req));
    }

    @PostMapping("/delivery-notes/{id}/approve")
    public Map<String, Object> approveNote(@PathVariable Long id,
                                           @Valid @RequestBody(required = false) StockApi.StockStatusDecision req) {
        return noteDetailView(stock.approveNote(id, note(req)));
    }

    @PostMapping("/delivery-notes/{id}/reject")
    public Map<String, Object> rejectNote(@PathVariable Long id,
                                          @Valid @RequestBody(required = false) StockApi.StockStatusDecision req) {
        return noteDetailView(stock.rejectNote(id, note(req)));
    }

    @PostMapping("/delivery-notes/{id}/request-changes")
    public Map<String, Object> requestNoteChanges(@PathVariable Long id,
                                                  @Valid @RequestBody(required = false) StockApi.StockStatusDecision req) {
        return noteDetailView(stock.requestNoteChanges(id, note(req)));
    }

    /** Tamamlama: stok hareketleri yazılır. */
    @PostMapping("/delivery-notes/{id}/complete")
    public Map<String, Object> completeNote(@PathVariable Long id) {
        return noteDetailView(stock.completeNote(id));
    }

    private Map<String, Object> noteDetailView(DeliveryNote n) {
        Map<String, Object> m = noteView(n, stock.noteLines(n.getId()));
        m.put("events", stock.noteEvents(n.getId()).stream().map(e -> {
            Map<String, Object> ev = new LinkedHashMap<>();
            ev.put("action", e.getAction());
            ev.put("actor", e.getActor());
            ev.put("note", e.getNote());
            ev.put("createdAt", e.getCreatedAt());
            return ev;
        }).toList());
        return m;
    }

    private static String note(StockApi.StockStatusDecision req) {
        return req == null ? null : req.note();
    }

    // ---- Depolar arası transfer ----

    /** Transfer listesi. status: IN_PROGRESS, CHANGES_REQUESTED, APPROVED, REJECTED, COMPLETED (boş = hepsi). */
    @GetMapping("/transfers")
    public List<Map<String, Object>> transfers(@RequestParam(name = "status", required = false) String status) {
        return stock.listTransfers(status).stream().map(t -> transferView(t, null)).toList();
    }

    /** Yeni transfer her zaman IN_PROGRESS olarak açılır. */
    @PostMapping("/transfers")
    public Map<String, Object> createTransfer(@Valid @RequestBody StockApi.TransferRequest req) {
        StockTransfer t = stock.createTransfer(req);
        return transferDetailView(t);
    }

    @GetMapping("/transfers/{id}")
    public Map<String, Object> transfer(@PathVariable Long id) {
        return transferDetailView(stock.transfer(id));
    }

    @PutMapping("/transfers/{id}")
    public Map<String, Object> updateTransfer(@PathVariable Long id,
                                              @Valid @RequestBody StockApi.TransferRequest req) {
        return transferDetailView(stock.updateTransfer(id, req));
    }

    @PostMapping("/transfers/{id}/approve")
    public Map<String, Object> approveTransfer(@PathVariable Long id,
                                               @Valid @RequestBody(required = false) StockApi.TransferDecision req) {
        return transferDetailView(stock.approveTransfer(id, note(req)));
    }

    @PostMapping("/transfers/{id}/reject")
    public Map<String, Object> rejectTransfer(@PathVariable Long id,
                                              @Valid @RequestBody(required = false) StockApi.TransferDecision req) {
        return transferDetailView(stock.rejectTransfer(id, note(req)));
    }

    @PostMapping("/transfers/{id}/request-changes")
    public Map<String, Object> requestTransferChanges(@PathVariable Long id,
                                                      @Valid @RequestBody(required = false) StockApi.TransferDecision req) {
        return transferDetailView(stock.requestTransferChanges(id, note(req)));
    }

    /** Sevk tamamlanınca stok hareketleri yazılır ve transfer COMPLETED olur. */
    @PostMapping("/transfers/{id}/complete")
    public Map<String, Object> completeTransfer(@PathVariable Long id) {
        return transferDetailView(stock.completeTransfer(id));
    }

    private Map<String, Object> transferDetailView(StockTransfer t) {
        Map<String, Object> m = transferView(t, stock.transferLines(t.getId()));
        m.put("events", stock.transferEvents(t.getId()).stream().map(e -> {
            Map<String, Object> ev = new LinkedHashMap<>();
            ev.put("action", e.getAction());
            ev.put("actor", e.getActor());
            ev.put("note", e.getNote());
            ev.put("createdAt", e.getCreatedAt());
            return ev;
        }).toList());
        return m;
    }

    private static String note(StockApi.TransferDecision req) {
        return req == null ? null : req.note();
    }

    // ---- Fiyat listeleri ----

    @GetMapping("/price-lists")
    public List<Map<String, Object>> priceLists() {
        return stock.listPriceLists().stream().map(p -> priceListView(p, null)).toList();
    }

    @PostMapping("/price-lists")
    public Map<String, Object> createPriceList(@Valid @RequestBody StockApi.PriceListRequest req) {
        PriceList p = stock.createPriceList(req);
        return priceListView(p, stock.priceLines(p.getId()));
    }

    // ---- Görünümler ----

    private static Warehouse toWarehouse(Warehouse w, StockApi.WarehouseRequest r) {
        w.setName(r.name());
        w.setDisplayName(r.displayName());
        w.setAddress(r.address());
        w.setAddressLine2(r.addressLine2());
        w.setCity(r.city());
        w.setStateCode(r.stateCode());
        w.setPostalCode(r.postalCode());
        w.setCountryCode(r.countryCode());
        w.setForeignAddress(Boolean.TRUE.equals(r.foreignAddress()));
        w.setLatitude(r.latitude());
        w.setLongitude(r.longitude());
        w.setPlaceId(r.placeId());
        w.setDescription(r.description());
        if (r.defaultWarehouse() != null) {
            w.setDefaultWarehouse(r.defaultWarehouse());
        }
        if (r.active() != null) {
            w.setActive(r.active());
        }
        w.setCode(r.code() == null || r.code().isBlank() ? null : r.code().trim().toUpperCase(java.util.Locale.ROOT));
        w.setWarehouseType(r.warehouseType() == null || r.warehouseType().isBlank() ? "OWN" : r.warehouseType());
        w.setContactName(r.contactName());
        w.setContactPhone(r.contactPhone());
        w.setAllowNegativeStock(Boolean.TRUE.equals(r.allowNegativeStock()));
        return w;
    }

    private static Map<String, Object> warehouseView(Warehouse w) {
        Map<String, Object> m = new LinkedHashMap<>();
        m.put("id", w.getId());
        m.put("name", w.getName());
        m.put("displayName", w.getDisplayName() == null ? w.getName() : w.getDisplayName());
        m.put("address", nullToEmpty(w.getAddress()));
        m.put("addressLine2", nullToEmpty(w.getAddressLine2()));
        m.put("city", nullToEmpty(w.getCity()));
        m.put("stateCode", nullToEmpty(w.getStateCode()));
        m.put("postalCode", nullToEmpty(w.getPostalCode()));
        m.put("countryCode", w.getCountryCode());
        m.put("foreignAddress", w.isForeignAddress());
        m.put("latitude", w.getLatitude());
        m.put("longitude", w.getLongitude());
        m.put("placeId", nullToEmpty(w.getPlaceId()));
        m.put("description", nullToEmpty(w.getDescription()));
        m.put("defaultWarehouse", w.isDefaultWarehouse());
        m.put("active", w.isActive());
        m.put("code", nullToEmpty(w.getCode()));
        m.put("warehouseType", w.getWarehouseType());
        m.put("contactName", nullToEmpty(w.getContactName()));
        m.put("contactPhone", nullToEmpty(w.getContactPhone()));
        m.put("allowNegativeStock", w.isAllowNegativeStock());
        return m;
    }

    private static Map<String, Object> warehouseSummaryView(StockService.WarehouseSummary s) {
        Map<String, Object> m = warehouseView(s.warehouse());
        m.put("productCount", s.productCount());
        m.put("units", s.units());
        m.put("costValue", s.costValue());
        m.put("saleValue", s.saleValue());
        return m;
    }

    private static Map<String, Object> levelView(StockLevelRow r) {
        Map<String, Object> m = new LinkedHashMap<>();
        m.put("productId", r.product().getId());
        m.put("name", r.product().getName());
        m.put("sku", r.product().getSku());
        m.put("unit", r.product().getUnit());
        m.put("onHand", r.onHand());
        m.put("purchasePrice", r.product().getPurchasePrice());
        m.put("unitPrice", r.product().getUnitPrice());
        m.put("costValue", r.costValue());
        m.put("saleValue", r.saleValue());
        return m;
    }

    private static String nullToEmpty(String v) {
        return v == null ? "" : v;
    }

    private static Map<String, Object> movementView(StockMovement s) {
        Map<String, Object> m = new LinkedHashMap<>();
        m.put("id", s.getId());
        m.put("productId", s.getProductId());
        m.put("warehouseId", s.getWarehouseId());
        m.put("quantity", s.getQuantity());
        m.put("movementType", s.getMovementType());
        m.put("reference", s.getReference());
        m.put("counterparty", s.getCounterparty());
        m.put("movedAt", s.getMovedAt());
        return m;
    }

    private static Map<String, Object> noteView(DeliveryNote n, List<DeliveryNoteLine> lines) {
        Map<String, Object> m = new LinkedHashMap<>();
        m.put("id", n.getId());
        m.put("number", n.getNumber());
        m.put("direction", n.getDirection());
        m.put("title", n.getTitle());
        m.put("warehouseId", n.getWarehouseId());
        m.put("customerId", n.getCustomerId());
        m.put("counterparty", n.getCounterparty());
        m.put("shipAddress", n.getShipAddress());
        m.put("shipCity", n.getShipCity());
        m.put("shipZip", n.getShipZip());
        m.put("shipState", n.getShipState());
        m.put("deliveryMethod", n.getDeliveryMethod());
        m.put("driverName", n.getDriverName());
        m.put("vehiclePlate", n.getVehiclePlate());
        m.put("issueDate", n.getIssueDate());
        m.put("shipAt", n.getShipAt());
        m.put("status", n.getStatus());
        m.put("statusNote", nullToEmpty(n.getStatusNote()));
        m.put("createdBy", nullToEmpty(n.getCreatedBy()));
        m.put("approvedBy", nullToEmpty(n.getApprovedBy()));
        m.put("approvedAt", n.getApprovedAt());
        m.put("completedBy", nullToEmpty(n.getCompletedBy()));
        m.put("completedAt", n.getCompletedAt());
        if (lines != null) {
            m.put("lines", lines.stream().map(l -> {
                Map<String, Object> lm = new LinkedHashMap<>();
                lm.put("productId", l.getProductId());
                lm.put("quantity", l.getQuantity());
                lm.put("unit", l.getUnit());
                return lm;
            }).toList());
        }
        return m;
    }

    private static Map<String, Object> transferView(StockTransfer t, List<StockTransferLine> lines) {
        Map<String, Object> m = new LinkedHashMap<>();
        m.put("id", t.getId());
        m.put("number", t.getNumber());
        m.put("fromWarehouseId", t.getFromWarehouseId());
        m.put("toWarehouseId", t.getToWarehouseId());
        m.put("deliveredBy", t.getDeliveredBy());
        m.put("receivedBy", t.getReceivedBy());
        m.put("issueDate", t.getIssueDate());
        m.put("shipAt", t.getShipAt());
        m.put("title", nullToEmpty(t.getTitle()));
        m.put("status", t.getStatus());
        m.put("statusNote", nullToEmpty(t.getStatusNote()));
        m.put("createdBy", nullToEmpty(t.getCreatedBy()));
        m.put("approvedBy", nullToEmpty(t.getApprovedBy()));
        m.put("approvedAt", t.getApprovedAt());
        m.put("completedBy", nullToEmpty(t.getCompletedBy()));
        m.put("completedAt", t.getCompletedAt());
        if (lines != null) {
            m.put("lines", lines.stream().map(l -> Map.<String, Object>of(
                    "productId", l.getProductId(), "quantity", l.getQuantity())).toList());
        }
        return m;
    }

    private static Map<String, Object> priceListView(PriceList p, List<PriceListLine> lines) {
        Map<String, Object> m = new LinkedHashMap<>();
        m.put("id", p.getId());
        m.put("name", p.getName());
        m.put("scope", p.getScope());
        m.put("category", p.getCategory());
        m.put("bulkDiscountPercent", p.getBulkDiscountPercent());
        if (lines != null) {
            m.put("lines", lines.stream().map(l -> {
                Map<String, Object> lm = new LinkedHashMap<>();
                lm.put("productId", l.getProductId());
                lm.put("basePrice", l.getBasePrice());
                lm.put("discountPercent", l.getDiscountPercent());
                lm.put("newPrice", l.getNewPrice());
                return lm;
            }).toList());
        }
        return m;
    }
}
