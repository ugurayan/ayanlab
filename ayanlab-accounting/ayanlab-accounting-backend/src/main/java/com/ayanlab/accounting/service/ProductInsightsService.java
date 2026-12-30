package com.ayanlab.accounting.service;

import com.ayanlab.accounting.domain.Product;
import com.ayanlab.accounting.domain.ProductPriceHistory;
import com.ayanlab.accounting.repository.DeliveryNoteLineRepository;
import com.ayanlab.accounting.repository.DeliveryNoteRepository;
import com.ayanlab.accounting.repository.InvoiceLineRepository;
import com.ayanlab.accounting.repository.ProductPriceHistoryRepository;
import com.ayanlab.accounting.repository.StockMovementRepository;
import com.ayanlab.accounting.repository.WarehouseRepository;
import com.ayanlab.core.provider.AuthorizationSnapshots;
import java.math.BigDecimal;
import java.util.List;
import java.util.Map;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

/** Ürün fiyat geçmişi ve ürün detay görünümü (stok, fiyat, satış, alış). */
@Service
public class ProductInsightsService {

    private final ProductPriceHistoryRepository priceHistory;
    private final InvoiceLineRepository invoiceLines;
    private final DeliveryNoteLineRepository deliveryLines;
    private final DeliveryNoteRepository deliveryNotes;
    private final StockMovementRepository movements;
    private final WarehouseRepository warehouses;

    public ProductInsightsService(ProductPriceHistoryRepository priceHistory, InvoiceLineRepository invoiceLines,
                                  DeliveryNoteLineRepository deliveryLines, DeliveryNoteRepository deliveryNotes,
                                  StockMovementRepository movements, WarehouseRepository warehouses) {
        this.priceHistory = priceHistory;
        this.invoiceLines = invoiceLines;
        this.deliveryLines = deliveryLines;
        this.deliveryNotes = deliveryNotes;
        this.movements = movements;
        this.warehouses = warehouses;
    }

    /** Fiyat değiştiyse (ya da yeni üründe) geçmişe bir kayıt yazar. */
    @Transactional
    public void recordPrice(Product p, BigDecimal oldUnit, BigDecimal oldPurchase) {
        boolean changed = oldUnit == null || oldPurchase == null
                || oldUnit.compareTo(p.getUnitPrice()) != 0
                || oldPurchase.compareTo(p.getPurchasePrice()) != 0;
        if (!changed) {
            return;
        }
        ProductPriceHistory h = new ProductPriceHistory();
        h.setProductId(p.getId());
        h.setUnitPrice(p.getUnitPrice());
        h.setPurchasePrice(p.getPurchasePrice());
        h.setActor(actor());
        priceHistory.save(h);
    }

    @Transactional(readOnly = true)
    public List<ProductPriceHistory> priceHistory(Long productId) {
        return priceHistory.findByProductIdOrderByChangedAtDescIdDesc(productId);
    }

    @Transactional(readOnly = true)
    public List<Map<String, Object>> salesFor(Long productId) {
        return invoiceLines.salesForProduct(productId).stream().map(l -> Map.<String, Object>of(
                "invoiceId", l.getInvoice().getId(),
                "invoiceNumber", l.getInvoice().getNumber(),
                "issueDate", l.getInvoice().getIssueDate(),
                "status", l.getInvoice().getStatus().name(),
                "quantity", l.getQuantity(),
                "unitPrice", l.getUnitPrice(),
                "amount", l.getAmount())).toList();
    }

    @Transactional(readOnly = true)
    public List<Map<String, Object>> purchasesFor(Long productId) {
        return deliveryLines.purchasesForProduct(productId).stream().map(l -> {
            var n = deliveryNotes.findById(l.getDeliveryNoteId()).orElse(null);
            return Map.<String, Object>of(
                    "deliveryNoteId", l.getDeliveryNoteId(),
                    "number", n == null ? "" : n.getNumber(),
                    "issueDate", n == null || n.getIssueDate() == null ? "" : n.getIssueDate().toString(),
                    "quantity", l.getQuantity(),
                    "counterparty", n == null || n.getCounterparty() == null ? "" : n.getCounterparty());
        }).toList();
    }

    /** Ürünün stok hareketleri, depo bazında ve son hareketler. */
    @Transactional(readOnly = true)
    public List<Map<String, Object>> stockHistory(Long productId) {
        return movements.findAllByOrderByMovedAtDescIdDesc().stream()
                .filter(m -> productId.equals(m.getProductId()))
                .limit(200)
                .map(m -> {
                    String wh = warehouses.findById(m.getWarehouseId()).map(w -> w.getName()).orElse("");
                    return Map.<String, Object>of(
                            "movedAt", m.getMovedAt().toString(),
                            "warehouse", wh,
                            "type", m.getMovementType(),
                            "quantity", m.getQuantity(),
                            "reference", m.getReference() == null ? "" : m.getReference());
                }).toList();
    }

    private static String actor() {
        Object id = AuthorizationSnapshots.currentPrincipal().get("userId");
        return id == null ? "system" : "user:" + id;
    }
}
