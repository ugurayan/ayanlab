package com.ayanlab.accounting.web;

import com.ayanlab.accounting.domain.ProductPriceHistory;
import com.ayanlab.accounting.service.ProductInsightsService;
import com.ayanlab.accounting.service.StockCountService;
import jakarta.validation.Valid;
import jakarta.validation.constraints.NotEmpty;
import jakarta.validation.constraints.NotNull;
import java.math.BigDecimal;
import java.util.List;
import java.util.Map;
import org.springframework.web.bind.annotation.*;

/** Stok sayımı ve ürün detay uçları (stok geçmişi, fiyat geçmişi, satış, alış). */
@RestController
@RequestMapping("/accounting/api")
public class InventoryController {

    public record CountLineRequest(@NotNull Long productId, @NotNull BigDecimal countedQuantity) {
    }

    public record CountRequest(@NotNull Long warehouseId, String note, @NotEmpty List<CountLineRequest> lines) {
    }

    private final StockCountService counts;
    private final ProductInsightsService insights;

    public InventoryController(StockCountService counts, ProductInsightsService insights) {
        this.counts = counts;
        this.insights = insights;
    }

    @GetMapping("/stock/counts")
    public List<Map<String, Object>> countGrid(@RequestParam Long warehouseId) {
        return counts.grid(warehouseId);
    }

    @PostMapping("/stock/counts")
    public Map<String, Object> applyCount(@Valid @RequestBody CountRequest req) {
        return counts.apply(req.warehouseId(), req.note(),
                req.lines().stream().map(l -> new StockCountService.CountLine(l.productId(), l.countedQuantity())).toList());
    }

    @GetMapping("/products/{id}/price-history")
    public List<Map<String, Object>> priceHistory(@PathVariable Long id) {
        return insights.priceHistory(id).stream().map(InventoryController::priceView).toList();
    }

    @GetMapping("/products/{id}/sales")
    public List<Map<String, Object>> sales(@PathVariable Long id) {
        return insights.salesFor(id);
    }

    @GetMapping("/products/{id}/purchases")
    public List<Map<String, Object>> purchases(@PathVariable Long id) {
        return insights.purchasesFor(id);
    }

    @GetMapping("/products/{id}/stock-history")
    public List<Map<String, Object>> stockHistory(@PathVariable Long id) {
        return insights.stockHistory(id);
    }

    private static Map<String, Object> priceView(ProductPriceHistory h) {
        return Map.of("unitPrice", h.getUnitPrice(), "purchasePrice", h.getPurchasePrice(),
                "changedAt", h.getChangedAt().toString(), "actor", h.getActor() == null ? "" : h.getActor());
    }
}
