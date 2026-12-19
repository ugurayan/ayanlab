package com.ayanlab.accounting.service;

import com.ayanlab.accounting.domain.Customer;
import com.ayanlab.accounting.domain.DeliveryNote;
import com.ayanlab.accounting.domain.DeliveryNoteLine;
import com.ayanlab.accounting.domain.PriceList;
import com.ayanlab.accounting.domain.PriceListLine;
import com.ayanlab.accounting.domain.Product;
import com.ayanlab.accounting.domain.StockMovement;
import com.ayanlab.accounting.domain.StockTransfer;
import com.ayanlab.accounting.domain.StockTransferLine;
import com.ayanlab.accounting.domain.Warehouse;
import com.ayanlab.accounting.repository.CustomerRepository;
import com.ayanlab.accounting.repository.DeliveryNoteLineRepository;
import com.ayanlab.accounting.repository.DeliveryNoteRepository;
import com.ayanlab.accounting.repository.PriceListLineRepository;
import com.ayanlab.accounting.repository.PriceListRepository;
import com.ayanlab.accounting.repository.ProductRepository;
import com.ayanlab.accounting.repository.StockMovementRepository;
import com.ayanlab.accounting.repository.StockTransferLineRepository;
import com.ayanlab.accounting.repository.StockTransferRepository;
import com.ayanlab.accounting.repository.WarehouseRepository;
import com.ayanlab.accounting.web.StockApi;
import java.math.BigDecimal;
import java.math.RoundingMode;
import java.time.LocalDateTime;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.Set;
import java.util.UUID;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

/**
 * Stok kuralları. Stok seviyesi her zaman {@link StockMovement} defterinin toplamıdır; çıkış ve transfer,
 * yeterli stok yoksa reddedilir.
 */
@Service
public class StockService {

    public static final String OUT = "OUT";
    public static final String IN = "IN";
    private static final BigDecimal HUNDRED = new BigDecimal("100");

    public record StockLevelRow(Product product, BigDecimal onHand, BigDecimal costValue,
                                BigDecimal saleValue, BigDecimal potentialProfit) {
    }

    private final WarehouseRepository warehouses;
    private final DeliveryNoteRepository notes;
    private final DeliveryNoteLineRepository noteLines;
    private final StockTransferRepository transfers;
    private final StockTransferLineRepository transferLines;
    private final StockMovementRepository movements;
    private final PriceListRepository priceLists;
    private final PriceListLineRepository priceListLines;
    private final ProductRepository products;
    private final CustomerRepository customers;

    public StockService(WarehouseRepository warehouses, DeliveryNoteRepository notes,
                        DeliveryNoteLineRepository noteLines, StockTransferRepository transfers,
                        StockTransferLineRepository transferLines, StockMovementRepository movements,
                        PriceListRepository priceLists, PriceListLineRepository priceListLines,
                        ProductRepository products, CustomerRepository customers) {
        this.warehouses = warehouses;
        this.notes = notes;
        this.noteLines = noteLines;
        this.transfers = transfers;
        this.transferLines = transferLines;
        this.movements = movements;
        this.priceLists = priceLists;
        this.priceListLines = priceListLines;
        this.products = products;
        this.customers = customers;
    }

    // ---------- Depolar ----------

    @Transactional(readOnly = true)
    public List<Warehouse> listWarehouses() {
        return warehouses.findAllByOrderByNameAsc();
    }

    @Transactional(readOnly = true)
    public Warehouse warehouse(Long id) {
        if (id == null) {
            throw ApiException.badRequest("Warehouse is required");
        }
        return warehouses.findById(id).orElseThrow(() -> ApiException.notFound("Warehouse"));
    }

    @Transactional
    public Warehouse saveWarehouse(Warehouse w) {
        if (w.getStateCode() != null) {
            w.setStateCode(w.getStateCode().isBlank() ? null : w.getStateCode().toUpperCase(Locale.ROOT));
        }
        return warehouses.save(w);
    }

    // ---------- Stok seviyesi ----------

    @Transactional(readOnly = true)
    public BigDecimal onHand(Long productId) {
        return nz(movements.sumForProduct(productId));
    }

    @Transactional(readOnly = true)
    public BigDecimal onHand(Long productId, Long warehouseId) {
        return nz(movements.sumForProductInWarehouse(productId, warehouseId));
    }

    /** Başlangıç stoku: ürün oluşturulurken seçilen depoya OPENING hareketi yazılır. */
    @Transactional
    public void recordOpening(Product p, BigDecimal qty, Long warehouseId) {
        if (qty == null || qty.signum() <= 0) {
            return;
        }
        if (!p.isTrackStock()) {
            throw ApiException.badRequest("Opening stock needs stock tracking turned on for this product");
        }
        Warehouse w = warehouse(warehouseId);
        movements.save(move(p.getId(), w.getId(), qty, "OPENING", "OPENING-" + p.getId(), null));
    }

    @Transactional(readOnly = true)
    public List<StockMovement> history() {
        return movements.findAllByOrderByMovedAtDescIdDesc();
    }

    /** Ürün kartı + stok değeri. Değerler yalnızca stokta olan miktara göre hesaplanır. */
    @Transactional(readOnly = true)
    public List<StockLevelRow> stockReport() {
        Map<Long, BigDecimal> levels = new HashMap<>();
        for (Object[] row : movements.levelsByProduct()) {
            levels.put((Long) row[0], toDecimal(row[1]));
        }
        List<StockLevelRow> rows = new ArrayList<>();
        for (Product p : products.findByActiveTrueOrderByNameAsc()) {
            BigDecimal qty = levels.getOrDefault(p.getId(), BigDecimal.ZERO);
            BigDecimal cost = qty.multiply(p.getPurchasePrice()).setScale(2, RoundingMode.HALF_UP);
            BigDecimal sale = qty.multiply(p.getUnitPrice()).setScale(2, RoundingMode.HALF_UP);
            rows.add(new StockLevelRow(p, qty, cost, sale, sale.subtract(cost)));
        }
        return rows;
    }

    // ---------- İrsaliyeler (giden / gelen) ----------

    @Transactional(readOnly = true)
    public List<DeliveryNote> listNotes(String direction) {
        if (direction == null || direction.isBlank()) {
            return notes.findAll();
        }
        return notes.findByDirectionOrderByIssueDateDescIdDesc(normalizeDirection(direction));
    }

    @Transactional(readOnly = true)
    public List<DeliveryNoteLine> noteLines(Long noteId) {
        return noteLines.findByDeliveryNoteId(noteId);
    }

    @Transactional
    public DeliveryNote createNote(StockApi.DeliveryNoteRequest r) {
        String dir = normalizeDirection(r.direction());
        Warehouse w = warehouse(r.warehouseId());
        String counterparty = blankToNull(r.counterparty());
        if (r.customerId() != null) {
            Customer c = customers.findById(r.customerId()).orElseThrow(() -> ApiException.notFound("Customer"));
            if (counterparty == null) {
                counterparty = c.getName();
            }
        }
        Map<Long, BigDecimal> needed = aggregate(r.lines());
        Map<Long, Product> prods = loadProducts(needed.keySet());
        if (OUT.equals(dir)) {
            ensureStock(prods, needed, w.getId());
        }

        DeliveryNote n = new DeliveryNote();
        n.setDirection(dir);
        n.setTitle(blankToNull(r.title()));
        n.setWarehouseId(w.getId());
        n.setCustomerId(r.customerId());
        n.setCounterparty(counterparty);
        n.setShipAddress(blankToNull(r.shipAddress()));
        n.setShipCity(blankToNull(r.shipCity()));
        n.setShipZip(blankToNull(r.shipZip()));
        n.setShipState(blankToNull(r.shipState()) == null ? null : r.shipState().toUpperCase(Locale.ROOT));
        n.setDeliveryMethod(blankToNull(r.deliveryMethod()) == null ? "CARRIER" : r.deliveryMethod());
        n.setDriverName(blankToNull(r.driverName()));
        n.setVehiclePlate(blankToNull(r.vehiclePlate()));
        n.setIssueDate(r.issueDate());
        n.setShipAt(r.shipAt());
        n.setNumber("PENDING-" + System.nanoTime());
        n = notes.save(n);
        n.setNumber((OUT.equals(dir) ? "GI-" : "GE-") + String.format("%06d", n.getId()));
        n = notes.save(n);

        String ref = n.getNumber();
        boolean out = OUT.equals(dir);
        for (Map.Entry<Long, BigDecimal> e : needed.entrySet()) {
            Product p = prods.get(e.getKey());
            DeliveryNoteLine line = new DeliveryNoteLine();
            line.setDeliveryNoteId(n.getId());
            line.setProductId(p.getId());
            line.setQuantity(e.getValue());
            line.setUnit(p.getUnit());
            noteLines.save(line);
            BigDecimal signed = out ? e.getValue().negate() : e.getValue();
            movements.save(move(p.getId(), w.getId(), signed, out ? "DELIVERY_OUT" : "DELIVERY_IN", ref, counterparty));
        }
        return n;
    }

    // ---------- Depolar arası transfer ----------

    @Transactional(readOnly = true)
    public List<StockTransfer> listTransfers() {
        return transfers.findAllByOrderByIssueDateDescIdDesc();
    }

    @Transactional(readOnly = true)
    public List<StockTransferLine> transferLines(Long transferId) {
        return transferLines.findByTransferId(transferId);
    }

    @Transactional
    public StockTransfer createTransfer(StockApi.TransferRequest r) {
        if (r.fromWarehouseId().equals(r.toWarehouseId())) {
            throw ApiException.badRequest("From and to warehouse must be different");
        }
        Warehouse from = warehouse(r.fromWarehouseId());
        Warehouse to = warehouse(r.toWarehouseId());
        Map<Long, BigDecimal> needed = aggregate(r.lines());
        Map<Long, Product> prods = loadProducts(needed.keySet());
        ensureStock(prods, needed, from.getId());

        StockTransfer t = new StockTransfer();
        t.setFromWarehouseId(from.getId());
        t.setToWarehouseId(to.getId());
        t.setDeliveredBy(blankToNull(r.deliveredBy()));
        t.setReceivedBy(blankToNull(r.receivedBy()));
        t.setIssueDate(r.issueDate());
        t.setShipAt(r.shipAt());
        t.setNumber("PENDING-" + System.nanoTime());
        t = transfers.save(t);
        t.setNumber("TRF-" + String.format("%06d", t.getId()));
        t = transfers.save(t);

        for (Map.Entry<Long, BigDecimal> e : needed.entrySet()) {
            StockTransferLine line = new StockTransferLine();
            line.setTransferId(t.getId());
            line.setProductId(e.getKey());
            line.setQuantity(e.getValue());
            transferLines.save(line);
            movements.save(move(e.getKey(), from.getId(), e.getValue().negate(), "TRANSFER_OUT", t.getNumber(), to.getName()));
            movements.save(move(e.getKey(), to.getId(), e.getValue(), "TRANSFER_IN", t.getNumber(), from.getName()));
        }
        return t;
    }

    // ---------- Fiyat listeleri ----------

    @Transactional(readOnly = true)
    public List<PriceList> listPriceLists() {
        return priceLists.findAllByOrderByNameAsc();
    }

    @Transactional(readOnly = true)
    public List<PriceListLine> priceLines(Long priceListId) {
        return priceListLines.findByPriceListId(priceListId);
    }

    @Transactional
    public PriceList createPriceList(StockApi.PriceListRequest r) {
        String scope = r.scope().trim().toUpperCase(Locale.ROOT);
        if (!Set.of("ALL", "CATEGORY", "SELECTED").contains(scope)) {
            throw ApiException.badRequest("Invalid price list scope: " + r.scope());
        }
        String category = blankToNull(r.category());
        if ("CATEGORY".equals(scope) && category == null) {
            throw ApiException.badRequest("Choose a category for a category price list");
        }
        PriceList pl = new PriceList();
        pl.setName(r.name().trim());
        pl.setScope(scope);
        pl.setCategory("CATEGORY".equals(scope) ? category : null);
        pl.setBulkDiscountPercent(r.bulkDiscountPercent());
        pl = priceLists.save(pl);

        // Hedef ürünler ve her ürün için uygulanacak indirim yüzdesi
        Map<Long, BigDecimal> discounts = new LinkedHashMap<>();
        if ("SELECTED".equals(scope)) {
            if (r.lines() == null || r.lines().isEmpty()) {
                throw ApiException.badRequest("Select at least one product");
            }
            for (StockApi.PriceLineRequest l : r.lines()) {
                BigDecimal own = l.discountPercent();
                BigDecimal pct = own != null ? own : nz(r.bulkDiscountPercent());
                discounts.put(l.productId(), pct);
            }
        } else {
            for (Product p : products.findByActiveTrueOrderByNameAsc()) {
                if ("CATEGORY".equals(scope) && !category.equalsIgnoreCase(p.getCategory())) {
                    continue;
                }
                discounts.put(p.getId(), nz(r.bulkDiscountPercent()));
            }
        }
        Map<Long, Product> prods = loadProducts(discounts.keySet());
        for (Map.Entry<Long, BigDecimal> e : discounts.entrySet()) {
            Product p = prods.get(e.getKey());
            BigDecimal base = p.getUnitPrice();
            BigDecimal newPrice = base.multiply(HUNDRED.subtract(e.getValue()))
                    .divide(HUNDRED, 2, RoundingMode.HALF_UP);
            PriceListLine line = new PriceListLine();
            line.setPriceListId(pl.getId());
            line.setProductId(p.getId());
            line.setBasePrice(base);
            line.setDiscountPercent(e.getValue());
            line.setNewPrice(newPrice);
            priceListLines.save(line);
        }
        return pl;
    }

    // ---------- Yardımcılar ----------

    private StockMovement move(Long productId, Long warehouseId, BigDecimal qty, String type,
                               String reference, String counterparty) {
        StockMovement m = new StockMovement();
        m.setProductId(productId);
        m.setWarehouseId(warehouseId);
        m.setQuantity(qty);
        m.setMovementType(type);
        m.setReference(reference);
        m.setCounterparty(counterparty);
        m.setMovedAt(LocalDateTime.now());
        return m;
    }

    private static Map<Long, BigDecimal> aggregate(List<StockApi.StockLine> lines) {
        Map<Long, BigDecimal> out = new LinkedHashMap<>();
        for (StockApi.StockLine l : lines) {
            out.merge(l.productId(), l.quantity(), BigDecimal::add);
        }
        return out;
    }

    private Map<Long, Product> loadProducts(Set<Long> ids) {
        Map<Long, Product> out = new HashMap<>();
        for (Long id : ids) {
            out.put(id, products.findById(id).orElseThrow(() -> ApiException.notFound("Product")));
        }
        return out;
    }

    private void ensureStock(Map<Long, Product> prods, Map<Long, BigDecimal> needed, Long warehouseId) {
        for (Map.Entry<Long, BigDecimal> e : needed.entrySet()) {
            Product p = prods.get(e.getKey());
            if (!p.isTrackStock()) {
                continue;
            }
            BigDecimal available = onHand(p.getId(), warehouseId);
            if (available.compareTo(e.getValue()) < 0) {
                throw ApiException.badRequest("Not enough stock for " + p.getName() + " (on hand "
                        + available.stripTrailingZeros().toPlainString() + ")");
            }
        }
    }

    private static String normalizeDirection(String d) {
        String v = d == null ? "" : d.trim().toUpperCase(Locale.ROOT);
        if (!OUT.equals(v) && !IN.equals(v)) {
            throw ApiException.badRequest("Delivery note direction must be OUT or IN");
        }
        return v;
    }

    private static String blankToNull(String s) {
        return s == null || s.isBlank() ? null : s.trim();
    }

    private static BigDecimal nz(BigDecimal v) {
        return v == null ? BigDecimal.ZERO : v;
    }

    private static BigDecimal toDecimal(Object o) {
        return o == null ? BigDecimal.ZERO : new BigDecimal(o.toString());
    }
}
