package com.ayanlab.accounting.web;

import com.ayanlab.accounting.domain.DeliveryNote;
import com.ayanlab.accounting.domain.DeliveryNoteLine;
import com.ayanlab.accounting.domain.PriceList;
import com.ayanlab.accounting.domain.PriceListLine;
import com.ayanlab.accounting.domain.StockMovement;
import com.ayanlab.accounting.domain.StockTransfer;
import com.ayanlab.accounting.domain.StockTransferLine;
import com.ayanlab.accounting.domain.Warehouse;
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

    public StockController(StockService stock) {
        this.stock = stock;
    }

    // ---- Depolar ----

    @GetMapping("/warehouses")
    public List<Map<String, Object>> warehouses() {
        return stock.listWarehouses().stream().map(StockController::warehouseView).toList();
    }

    @PostMapping("/warehouses")
    public Map<String, Object> createWarehouse(@Valid @RequestBody StockApi.WarehouseRequest req) {
        Warehouse w = new Warehouse();
        w.setName(req.name().trim());
        w.setAddress(req.address());
        w.setStateCode(req.stateCode());
        return warehouseView(stock.saveWarehouse(w));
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

    @GetMapping("/delivery-notes")
    public List<Map<String, Object>> notes(@RequestParam(required = false) String direction) {
        return stock.listNotes(direction).stream().map(n -> noteView(n, null)).toList();
    }

    @GetMapping("/delivery-notes/{id}")
    public Map<String, Object> note(@PathVariable Long id) {
        DeliveryNote n = stock.listNotes(null).stream().filter(x -> x.getId().equals(id)).findFirst()
                .orElseThrow(() -> com.ayanlab.accounting.service.ApiException.notFound("Delivery note"));
        return noteView(n, stock.noteLines(id));
    }

    @PostMapping("/delivery-notes")
    public Map<String, Object> createNote(@Valid @RequestBody StockApi.DeliveryNoteRequest req) {
        DeliveryNote n = stock.createNote(req);
        return noteView(n, stock.noteLines(n.getId()));
    }

    // ---- Depolar arası transfer ----

    @GetMapping("/transfers")
    public List<Map<String, Object>> transfers() {
        return stock.listTransfers().stream().map(t -> transferView(t, null)).toList();
    }

    @PostMapping("/transfers")
    public Map<String, Object> createTransfer(@Valid @RequestBody StockApi.TransferRequest req) {
        StockTransfer t = stock.createTransfer(req);
        return transferView(t, stock.transferLines(t.getId()));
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

    private static Map<String, Object> warehouseView(Warehouse w) {
        Map<String, Object> m = new LinkedHashMap<>();
        m.put("id", w.getId());
        m.put("name", w.getName());
        m.put("address", w.getAddress());
        m.put("stateCode", w.getStateCode());
        m.put("active", w.isActive());
        return m;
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
