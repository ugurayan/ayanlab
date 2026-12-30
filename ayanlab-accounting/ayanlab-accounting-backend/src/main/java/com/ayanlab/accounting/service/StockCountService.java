package com.ayanlab.accounting.service;

import com.ayanlab.accounting.domain.Product;
import com.ayanlab.accounting.domain.StockMovement;
import com.ayanlab.accounting.domain.Warehouse;
import com.ayanlab.accounting.repository.ProductRepository;
import com.ayanlab.accounting.repository.StockMovementRepository;
import com.ayanlab.accounting.repository.WarehouseRepository;
import java.math.BigDecimal;
import java.time.LocalDateTime;
import java.util.ArrayList;
import java.util.List;
import java.util.Map;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

/** Fiziksel sayım: ürün × depo tablosu. Sayılan miktar ile sistem miktarı farkı ADJUSTMENT hareketi olarak yazılır. */
@Service
public class StockCountService {

    public record CountLine(Long productId, BigDecimal countedQuantity) {
    }

    private final ProductRepository products;
    private final WarehouseRepository warehouses;
    private final StockMovementRepository movements;
    private final StockService stock;

    public StockCountService(ProductRepository products, WarehouseRepository warehouses,
                             StockMovementRepository movements, StockService stock) {
        this.products = products;
        this.warehouses = warehouses;
        this.movements = movements;
        this.stock = stock;
    }

    @Transactional(readOnly = true)
    public List<Map<String, Object>> grid(Long warehouseId) {
        Warehouse w = warehouses.findById(warehouseId).orElseThrow(() -> ApiException.notFound("Warehouse"));
        List<Map<String, Object>> rows = new ArrayList<>();
        for (Product p : products.findAll()) {
            if (!p.isActive() || !p.isTrackStock()) {
                continue;
            }
            rows.add(Map.of(
                    "productId", p.getId(),
                    "sku", p.getSku() == null ? "" : p.getSku(),
                    "name", p.getName(),
                    "unit", p.getUnit() == null ? "" : p.getUnit(),
                    "systemQuantity", stock.onHand(p.getId(), w.getId())));
        }
        return rows;
    }

    /** Sayımı uygular. Fark sıfır olan satırlar hareket üretmez. */
    @Transactional
    public Map<String, Object> apply(Long warehouseId, String note, List<CountLine> lines) {
        Warehouse w = warehouses.findById(warehouseId).orElseThrow(() -> ApiException.notFound("Warehouse"));
        if (lines == null || lines.isEmpty()) {
            throw ApiException.badRequest("At least one counted line is required");
        }
        String reference = "COUNT-" + LocalDateTime.now().toLocalDate() + (note == null || note.isBlank() ? "" : " " + note.trim());
        int adjusted = 0;
        BigDecimal netChange = BigDecimal.ZERO;
        for (CountLine line : lines) {
            if (line.countedQuantity() == null || line.countedQuantity().signum() < 0) {
                throw ApiException.badRequest("Counted quantity must be zero or positive");
            }
            Product p = products.findById(line.productId()).orElseThrow(() -> ApiException.notFound("Product"));
            BigDecimal system = stock.onHand(p.getId(), w.getId());
            BigDecimal diff = line.countedQuantity().subtract(system);
            if (diff.signum() == 0) {
                continue;
            }
            StockMovement m = new StockMovement();
            m.setProductId(p.getId());
            m.setWarehouseId(w.getId());
            m.setQuantity(diff);
            m.setMovementType("ADJUSTMENT");
            m.setReference(reference);
            m.setCounterparty(null);
            m.setMovedAt(LocalDateTime.now());
            movements.save(m);
            adjusted++;
            netChange = netChange.add(diff);
        }
        return Map.of("warehouseId", w.getId(), "adjustedLines", adjusted, "netChange", netChange,
                "reference", reference);
    }
}
