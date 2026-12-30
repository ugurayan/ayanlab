package com.ayanlab.accounting.service;

import com.ayanlab.accounting.domain.Customer;
import com.ayanlab.accounting.domain.DeliveryNote;
import com.ayanlab.accounting.domain.DeliveryNoteEvent;
import com.ayanlab.accounting.domain.DeliveryNoteLine;
import com.ayanlab.accounting.domain.PriceList;
import com.ayanlab.accounting.domain.PriceListLine;
import com.ayanlab.accounting.domain.Product;
import com.ayanlab.accounting.domain.StockMovement;
import com.ayanlab.accounting.domain.StockTransfer;
import com.ayanlab.accounting.domain.StockTransferEvent;
import com.ayanlab.accounting.domain.StockTransferLine;
import com.ayanlab.accounting.domain.Warehouse;
import com.ayanlab.accounting.repository.CustomerRepository;
import com.ayanlab.accounting.repository.DeliveryNoteEventRepository;
import com.ayanlab.accounting.repository.DeliveryNoteLineRepository;
import com.ayanlab.accounting.repository.DeliveryNoteRepository;
import com.ayanlab.accounting.repository.PriceListLineRepository;
import com.ayanlab.accounting.repository.PriceListRepository;
import com.ayanlab.accounting.repository.ProductRepository;
import com.ayanlab.accounting.repository.StockMovementRepository;
import com.ayanlab.accounting.repository.StockTransferEventRepository;
import com.ayanlab.accounting.repository.StockTransferLineRepository;
import com.ayanlab.accounting.repository.StockTransferRepository;
import com.ayanlab.accounting.repository.WarehouseRepository;
import com.ayanlab.accounting.web.StockApi;
import com.ayanlab.core.provider.AuthorizationSnapshots;
import java.math.BigDecimal;
import java.math.RoundingMode;
import java.time.LocalDateTime;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.Objects;
import java.util.Set;
import java.util.UUID;
import org.springframework.http.HttpStatus;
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
    private final StockTransferEventRepository transferEvents;
    private final DeliveryNoteEventRepository noteEventRepo;
    private final PriceListRepository priceLists;
    private final PriceListLineRepository priceListLines;
    private final ProductRepository products;
    private final CustomerRepository customers;

    public StockService(WarehouseRepository warehouses, DeliveryNoteRepository notes,
                        DeliveryNoteLineRepository noteLines, StockTransferRepository transfers,
                        StockTransferLineRepository transferLines, StockMovementRepository movements,
                        StockTransferEventRepository transferEvents, DeliveryNoteEventRepository noteEventRepo,
                        PriceListRepository priceLists, PriceListLineRepository priceListLines,
                        ProductRepository products, CustomerRepository customers) {
        this.warehouses = warehouses;
        this.notes = notes;
        this.noteLines = noteLines;
        this.transfers = transfers;
        this.transferLines = transferLines;
        this.movements = movements;
        this.transferEvents = transferEvents;
        this.noteEventRepo = noteEventRepo;
        this.priceLists = priceLists;
        this.priceListLines = priceListLines;
        this.products = products;
        this.customers = customers;
    }

    // ---------- Depolar ----------

    /** Depo + güncel stok özeti (ürün sayısı, toplam birim, maliyet ve satış değeri). */
    public record WarehouseSummary(Warehouse warehouse, int productCount, BigDecimal units,
                                   BigDecimal costValue, BigDecimal saleValue) {
    }

    @Transactional(readOnly = true)
    public List<Warehouse> listWarehouses() {
        return warehouses.findAllByOrderByDefaultWarehouseDescNameAsc();
    }

    @Transactional(readOnly = true)
    public List<WarehouseSummary> warehouseSummaries() {
        Map<Long, Product> byId = new HashMap<>();
        for (Product p : products.findAll()) {
            byId.put(p.getId(), p);
        }
        Map<Long, Map<Long, BigDecimal>> levels = new HashMap<>();
        for (Object[] row : movements.levelsByWarehouseAndProduct()) {
            levels.computeIfAbsent((Long) row[0], k -> new HashMap<>()).put((Long) row[1], toDecimal(row[2]));
        }
        List<WarehouseSummary> out = new ArrayList<>();
        for (Warehouse w : listWarehouses()) {
            int count = 0;
            BigDecimal units = BigDecimal.ZERO;
            BigDecimal cost = BigDecimal.ZERO;
            BigDecimal sale = BigDecimal.ZERO;
            for (Map.Entry<Long, BigDecimal> e : levels.getOrDefault(w.getId(), Map.of()).entrySet()) {
                Product p = byId.get(e.getKey());
                if (p == null || e.getValue().signum() <= 0) {
                    continue;
                }
                count++;
                units = units.add(e.getValue());
                cost = cost.add(e.getValue().multiply(p.getPurchasePrice()));
                sale = sale.add(e.getValue().multiply(p.getUnitPrice()));
            }
            out.add(new WarehouseSummary(w, count, units,
                    cost.setScale(2, RoundingMode.HALF_UP), sale.setScale(2, RoundingMode.HALF_UP)));
        }
        return out;
    }

    /** Depodaki ürünler (stok miktarı sıfır olmayanlar). */
    @Transactional(readOnly = true)
    public List<StockLevelRow> warehouseProducts(Long warehouseId) {
        Map<Long, BigDecimal> levels = new HashMap<>();
        for (Object[] row : movements.levelsForWarehouse(warehouseId)) {
            levels.put((Long) row[0], toDecimal(row[1]));
        }
        List<StockLevelRow> rows = new ArrayList<>();
        for (Product p : products.findAll()) {
            BigDecimal qty = levels.getOrDefault(p.getId(), BigDecimal.ZERO);
            if (qty.signum() == 0) {
                continue;
            }
            BigDecimal cost = qty.multiply(p.getPurchasePrice()).setScale(2, RoundingMode.HALF_UP);
            BigDecimal sale = qty.multiply(p.getUnitPrice()).setScale(2, RoundingMode.HALF_UP);
            rows.add(new StockLevelRow(p, qty, cost, sale, sale.subtract(cost)));
        }
        rows.sort(java.util.Comparator.comparing(r -> r.product().getName()));
        return rows;
    }

    @Transactional(readOnly = true)
    public List<StockMovement> warehouseMovements(Long warehouseId) {
        return movements.findByWarehouseIdOrderByMovedAtDescIdDesc(warehouseId);
    }

    @Transactional(readOnly = true)
    public Warehouse warehouse(Long id) {
        if (id == null) {
            throw ApiException.badRequest("Warehouse is required");
        }
        return warehouses.findById(id).orElseThrow(() -> ApiException.notFound("Warehouse"));
    }

    /**
     * Depo kaydeder. Görünen ad boşsa resmi ad kullanılır. Varsayılan depo tek olur: yeni varsayılan seçilirse
     * diğerleri kaldırılır; hiç varsayılan kalmazsa bu depo varsayılan olur.
     */
    @Transactional
    public Warehouse saveWarehouse(Warehouse w) {
        w.setName(w.getName().trim());
        w.setDisplayName(blankToNull(w.getDisplayName()) == null ? w.getName() : w.getDisplayName().trim());
        w.setAddress(blankToNull(w.getAddress()));
        w.setAddressLine2(blankToNull(w.getAddressLine2()));
        w.setCity(blankToNull(w.getCity()));
        w.setPostalCode(blankToNull(w.getPostalCode()));
        w.setPlaceId(blankToNull(w.getPlaceId()));
        w.setDescription(blankToNull(w.getDescription()));
        w.setStateCode(blankToNull(w.getStateCode()) == null ? null : w.getStateCode().trim().toUpperCase(Locale.ROOT));
        w.setCountryCode(blankToNull(w.getCountryCode()) == null ? "US" : w.getCountryCode().trim().toUpperCase(Locale.ROOT));
        w.setContactName(blankToNull(w.getContactName()));
        w.setContactPhone(blankToNull(w.getContactPhone()));
        String type = blankToNull(w.getWarehouseType()) == null ? "OWN" : w.getWarehouseType().trim().toUpperCase(Locale.ROOT);
        if (!Set.of("OWN", "WAREHOUSE_ONLY", "THIRD_PARTY", "TRANSIT").contains(type)) {
            throw ApiException.badRequest("Invalid warehouse type: " + type);
        }
        w.setWarehouseType(type);
        String code = blankToNull(w.getCode()) == null ? null : w.getCode().trim().toUpperCase(Locale.ROOT);
        if (code != null && warehouses.findByCode(code).filter(o -> !Objects.equals(o.getId(), w.getId())).isPresent()) {
            throw ApiException.badRequest("Warehouse code is already used: " + code);
        }
        w.setCode(code);
        if (w.isDefaultWarehouse()) {
            for (Warehouse other : warehouses.findAll()) {
                if (other.isDefaultWarehouse() && !other.getId().equals(w.getId())) {
                    other.setDefaultWarehouse(false);
                }
            }
        }
        Warehouse saved = warehouses.save(w);
        if (warehouses.findAll().stream().noneMatch(Warehouse::isDefaultWarehouse)) {
            saved.setDefaultWarehouse(true);
        }
        if (saved.getCode() == null) {
            saved.setCode("WH-" + saved.getId());
        }
        return saved;
    }

    private static String blankToNull(String s) {
        return s == null || s.isBlank() ? null : s.trim();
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

    /** İrsaliye listesi. direction ve status isteğe bağlıdır (boş = hepsi). */
    @Transactional(readOnly = true)
    public List<DeliveryNote> listNotes(String direction, String status) {
        boolean hasDir = direction != null && !direction.isBlank();
        boolean hasStatus = status != null && !status.isBlank();
        String st = hasStatus ? status.trim().toUpperCase(Locale.ROOT) : null;
        if (hasDir && hasStatus) {
            return notes.findByDirectionAndStatusOrderByIssueDateDescIdDesc(normalizeDirection(direction), st);
        }
        if (hasDir) {
            return notes.findByDirectionOrderByIssueDateDescIdDesc(normalizeDirection(direction));
        }
        if (hasStatus) {
            return notes.findByStatusOrderByIssueDateDescIdDesc(st);
        }
        return notes.findAll();
    }

    @Transactional(readOnly = true)
    public DeliveryNote note(Long id) {
        return notes.findById(id).orElseThrow(() -> ApiException.notFound("Delivery note"));
    }

    @Transactional(readOnly = true)
    public List<DeliveryNoteEvent> noteEvents(Long noteId) {
        return noteEventRepo.findByDeliveryNoteIdOrderByCreatedAtAscIdAsc(noteId);
    }

    @Transactional(readOnly = true)
    public List<DeliveryNoteLine> noteLines(Long noteId) {
        return noteLines.findByDeliveryNoteId(noteId);
    }

    /**
     * İrsaliye oluşturur; durum IN_PROGRESS. Stok hareketi burada yazılmaz, tamamlanınca yazılır.
     * Giden irsaliyede ön kontrol yapılır (tamamlanırken tekrar kontrol edilir).
     */
    @Transactional
    public DeliveryNote createNote(StockApi.DeliveryNoteRequest r) {
        DeliveryNote n = new DeliveryNote();
        n.setCreatedBy(currentActor());
        n.setNumber("PENDING-" + System.nanoTime());
        applyNoteFields(n, r);
        n = notes.save(n);
        n.setNumber((OUT.equals(n.getDirection()) ? "GI-" : "GE-") + String.format("%06d", n.getId()));
        n = notes.save(n);
        replaceNoteLines(n, r);
        recordNoteEvent(n.getId(), "CREATED", null);
        return n;
    }

    /** Düzeltme: IN_PROGRESS veya düzeltme istenmiş irsaliye güncellenir ve tekrar IN_PROGRESS olur. */
    @Transactional
    public DeliveryNote updateNote(Long id, StockApi.DeliveryNoteRequest r) {
        DeliveryNote n = note(id);
        requireNoteStatus(n, DeliveryNote.IN_PROGRESS, DeliveryNote.CHANGES_REQUESTED);
        boolean resubmit = DeliveryNote.CHANGES_REQUESTED.equals(n.getStatus());
        applyNoteFields(n, r);
        n.setStatus(DeliveryNote.IN_PROGRESS);
        n.setStatusNote(null);
        replaceNoteLines(n, r);
        recordNoteEvent(n.getId(), resubmit ? "RESUBMITTED" : "UPDATED", null);
        return n;
    }

    @Transactional
    public DeliveryNote approveNote(Long id, String note) {
        DeliveryNote n = note(id);
        requireNoteStatus(n, DeliveryNote.IN_PROGRESS);
        String actor = currentActor();
        if (actor != null && actor.equals(n.getCreatedBy())) {
            throw new ApiException(HttpStatus.FORBIDDEN, "The creator of a delivery note cannot approve it");
        }
        n.setStatus(DeliveryNote.APPROVED);
        n.setApprovedBy(actor);
        n.setApprovedAt(LocalDateTime.now());
        n.setStatusNote(blankToNull(note));
        recordNoteEvent(n.getId(), "APPROVED", note);
        return n;
    }

    @Transactional
    public DeliveryNote requestNoteChanges(Long id, String note) {
        DeliveryNote n = note(id);
        requireNoteStatus(n, DeliveryNote.IN_PROGRESS);
        requireNote(note, "Describe the correction needed");
        n.setStatus(DeliveryNote.CHANGES_REQUESTED);
        n.setStatusNote(note.trim());
        recordNoteEvent(n.getId(), "CHANGES_REQUESTED", note);
        return n;
    }

    @Transactional
    public DeliveryNote rejectNote(Long id, String note) {
        DeliveryNote n = note(id);
        requireNoteStatus(n, DeliveryNote.IN_PROGRESS);
        requireNote(note, "Give a reason for rejecting the delivery note");
        n.setStatus(DeliveryNote.REJECTED);
        n.setStatusNote(note.trim());
        recordNoteEvent(n.getId(), "REJECTED", note);
        return n;
    }

    /** Tamamlama: stok hareketleri yazılır (giden için stok yeniden kontrol edilir; muaf depoda eksiye düşebilir). */
    @Transactional
    public DeliveryNote completeNote(Long id) {
        DeliveryNote n = note(id);
        requireNoteStatus(n, DeliveryNote.APPROVED);
        boolean out = OUT.equals(n.getDirection());
        Warehouse w = warehouse(n.getWarehouseId());
        Map<Long, BigDecimal> needed = new LinkedHashMap<>();
        for (DeliveryNoteLine l : noteLines.findByDeliveryNoteId(n.getId())) {
            needed.merge(l.getProductId(), l.getQuantity(), BigDecimal::add);
        }
        Map<Long, Product> prods = loadProducts(needed.keySet());
        if (out) {
            ensureStock(prods, needed, w.getId());
        }
        String counterparty = n.getCounterparty();
        for (Map.Entry<Long, BigDecimal> e : needed.entrySet()) {
            BigDecimal signed = out ? e.getValue().negate() : e.getValue();
            movements.save(move(e.getKey(), w.getId(), signed, out ? "DELIVERY_OUT" : "DELIVERY_IN",
                    n.getNumber(), counterparty));
        }
        n.setStatus(DeliveryNote.COMPLETED);
        n.setCompletedBy(currentActor());
        n.setCompletedAt(LocalDateTime.now());
        recordNoteEvent(n.getId(), "COMPLETED", null);
        return n;
    }

    private void applyNoteFields(DeliveryNote n, StockApi.DeliveryNoteRequest r) {
        String dir = normalizeDirection(r.direction());
        Warehouse w = warehouse(r.warehouseId());
        String counterparty = blankToNull(r.counterparty());
        if (r.customerId() != null) {
            Customer c = customers.findById(r.customerId()).orElseThrow(() -> ApiException.notFound("Customer"));
            if (counterparty == null) {
                counterparty = c.getName();
            }
        }
        if (OUT.equals(dir)) {
            ensureStock(loadProducts(aggregate(r.lines()).keySet()), aggregate(r.lines()), w.getId());
        }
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
    }

    private void replaceNoteLines(DeliveryNote n, StockApi.DeliveryNoteRequest r) {
        noteLines.deleteByDeliveryNoteId(n.getId());
        Map<Long, Product> prods = loadProducts(aggregate(r.lines()).keySet());
        for (Map.Entry<Long, BigDecimal> e : aggregate(r.lines()).entrySet()) {
            Product p = prods.get(e.getKey());
            DeliveryNoteLine line = new DeliveryNoteLine();
            line.setDeliveryNoteId(n.getId());
            line.setProductId(p.getId());
            line.setQuantity(e.getValue());
            line.setUnit(p.getUnit());
            noteLines.save(line);
        }
    }

    private void requireNoteStatus(DeliveryNote n, String... allowed) {
        for (String a : allowed) {
            if (a.equals(n.getStatus())) {
                return;
            }
        }
        throw new ApiException(HttpStatus.CONFLICT, "Delivery note is " + n.getStatus() + "; this action is not allowed");
    }

    private void recordNoteEvent(Long noteId, String action, String note) {
        DeliveryNoteEvent e = new DeliveryNoteEvent();
        e.setDeliveryNoteId(noteId);
        e.setAction(action);
        e.setActor(currentActor());
        e.setNote(blankToNull(note));
        noteEventRepo.save(e);
    }

    // ---------- Depolar arası transfer (onay akışı) ----------
    // IN_PROGRESS → APPROVED → COMPLETED (stok hareketi yalnızca tamamlanınca yazılır)
    //   IN_PROGRESS → CHANGES_REQUESTED → (düzenleme) → IN_PROGRESS
    //   IN_PROGRESS → REJECTED (son durum)

    @Transactional(readOnly = true)
    public List<StockTransfer> listTransfers(String status) {
        if (status == null || status.isBlank()) {
            return transfers.findAllByOrderByIssueDateDescIdDesc();
        }
        return transfers.findAllByStatusOrderByIssueDateDescIdDesc(status.trim().toUpperCase(Locale.ROOT));
    }

    @Transactional(readOnly = true)
    public StockTransfer transfer(Long id) {
        return transfers.findById(id).orElseThrow(() -> ApiException.notFound("Transfer"));
    }

    @Transactional(readOnly = true)
    public List<StockTransferLine> transferLines(Long transferId) {
        return transferLines.findByTransferId(transferId);
    }

    @Transactional(readOnly = true)
    public List<StockTransferEvent> transferEvents(Long transferId) {
        return transferEvents.findByTransferIdOrderByCreatedAtAscIdAsc(transferId);
    }

    @Transactional
    public StockTransfer createTransfer(StockApi.TransferRequest r) {
        StockTransfer t = new StockTransfer();
        t.setNumber("PENDING-" + System.nanoTime());
        t.setCreatedBy(currentActor());
        applyTransferFields(t, r);
        t = transfers.save(t);
        t.setNumber("TRF-" + String.format("%06d", t.getId()));
        t = transfers.save(t);
        replaceLines(t, r);
        recordEvent(t.getId(), "CREATED", null);
        return t;
    }

    /** Düzeltme: taslak veya düzeltme istenmiş transfer güncellenir ve tekrar IN_PROGRESS olur. */
    @Transactional
    public StockTransfer updateTransfer(Long id, StockApi.TransferRequest r) {
        StockTransfer t = transfer(id);
        requireStatus(t, StockTransfer.IN_PROGRESS, StockTransfer.CHANGES_REQUESTED);
        boolean wasChangesRequested = StockTransfer.CHANGES_REQUESTED.equals(t.getStatus());
        applyTransferFields(t, r);
        t.setStatus(StockTransfer.IN_PROGRESS);
        t.setStatusNote(null);
        replaceLines(t, r);
        recordEvent(t.getId(), wasChangesRequested ? "RESUBMITTED" : "UPDATED", null);
        return t;
    }

    /** Onay: onaylayan, transferi oluşturan kişi olamaz (dört göz). */
    @Transactional
    public StockTransfer approveTransfer(Long id, String note) {
        StockTransfer t = transfer(id);
        requireStatus(t, StockTransfer.IN_PROGRESS);
        String actor = currentActor();
        if (actor != null && actor.equals(t.getCreatedBy())) {
            throw new ApiException(HttpStatus.FORBIDDEN, "The creator of a transfer cannot approve it");
        }
        t.setStatus(StockTransfer.APPROVED);
        t.setApprovedBy(actor);
        t.setApprovedAt(LocalDateTime.now());
        t.setStatusNote(blankToNull(note));
        recordEvent(t.getId(), "APPROVED", note);
        return t;
    }

    @Transactional
    public StockTransfer requestTransferChanges(Long id, String note) {
        StockTransfer t = transfer(id);
        requireStatus(t, StockTransfer.IN_PROGRESS);
        requireNote(note, "Describe the correction needed");
        t.setStatus(StockTransfer.CHANGES_REQUESTED);
        t.setStatusNote(note.trim());
        recordEvent(t.getId(), "CHANGES_REQUESTED", note);
        return t;
    }

    @Transactional
    public StockTransfer rejectTransfer(Long id, String note) {
        StockTransfer t = transfer(id);
        requireStatus(t, StockTransfer.IN_PROGRESS);
        requireNote(note, "Give a reason for rejecting the transfer");
        t.setStatus(StockTransfer.REJECTED);
        t.setStatusNote(note.trim());
        recordEvent(t.getId(), "REJECTED", note);
        return t;
    }

    /** Tamamlama: fiziksel sevk bittiğinde stok hareketleri yazılır. Stok bu sırada yeniden kontrol edilir. */
    @Transactional
    public StockTransfer completeTransfer(Long id) {
        StockTransfer t = transfer(id);
        requireStatus(t, StockTransfer.APPROVED);
        Warehouse from = warehouse(t.getFromWarehouseId());
        Warehouse to = warehouse(t.getToWarehouseId());
        List<StockTransferLine> lines = transferLines.findByTransferId(t.getId());
        Map<Long, BigDecimal> needed = new LinkedHashMap<>();
        for (StockTransferLine l : lines) {
            needed.merge(l.getProductId(), l.getQuantity(), BigDecimal::add);
        }
        ensureStock(loadProducts(needed.keySet()), needed, from.getId());
        for (Map.Entry<Long, BigDecimal> e : needed.entrySet()) {
            movements.save(move(e.getKey(), from.getId(), e.getValue().negate(), "TRANSFER_OUT", t.getNumber(), to.getName()));
            movements.save(move(e.getKey(), to.getId(), e.getValue(), "TRANSFER_IN", t.getNumber(), from.getName()));
        }
        t.setStatus(StockTransfer.COMPLETED);
        t.setCompletedBy(currentActor());
        t.setCompletedAt(LocalDateTime.now());
        recordEvent(t.getId(), "COMPLETED", null);
        return t;
    }

    private void applyTransferFields(StockTransfer t, StockApi.TransferRequest r) {
        if (r.fromWarehouseId().equals(r.toWarehouseId())) {
            throw ApiException.badRequest("From and to warehouse must be different");
        }
        Warehouse from = warehouse(r.fromWarehouseId());
        Warehouse to = warehouse(r.toWarehouseId());
        ensureStock(loadProducts(aggregate(r.lines()).keySet()), aggregate(r.lines()), from.getId());
        t.setFromWarehouseId(from.getId());
        t.setToWarehouseId(to.getId());
        t.setTitle(blankToNull(r.title()));
        t.setDeliveredBy(blankToNull(r.deliveredBy()));
        t.setReceivedBy(blankToNull(r.receivedBy()));
        t.setIssueDate(r.issueDate());
        t.setShipAt(r.shipAt());
    }

    private void replaceLines(StockTransfer t, StockApi.TransferRequest r) {
        transferLines.deleteByTransferId(t.getId());
        for (Map.Entry<Long, BigDecimal> e : aggregate(r.lines()).entrySet()) {
            StockTransferLine line = new StockTransferLine();
            line.setTransferId(t.getId());
            line.setProductId(e.getKey());
            line.setQuantity(e.getValue());
            transferLines.save(line);
        }
    }

    private void requireStatus(StockTransfer t, String... allowed) {
        for (String a : allowed) {
            if (a.equals(t.getStatus())) {
                return;
            }
        }
        throw new ApiException(HttpStatus.CONFLICT, "Transfer is " + t.getStatus() + "; this action is not allowed");
    }

    private static void requireNote(String note, String message) {
        if (note == null || note.isBlank()) {
            throw ApiException.badRequest(message);
        }
    }

    private void recordEvent(Long transferId, String action, String note) {
        StockTransferEvent e = new StockTransferEvent();
        e.setTransferId(transferId);
        e.setAction(action);
        e.setActor(currentActor());
        e.setNote(blankToNull(note));
        transferEvents.save(e);
    }

    /** Oturumdaki kullanıcı (platform userId). Bağlam yoksa null. */
    static String currentActor() {
        Object id = AuthorizationSnapshots.currentPrincipal().get("userId");
        return id == null ? null : "user:" + id;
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
        if (warehouse(warehouseId).isAllowNegativeStock()) {
            return;
        }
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

    private static BigDecimal nz(BigDecimal v) {
        return v == null ? BigDecimal.ZERO : v;
    }

    private static BigDecimal toDecimal(Object o) {
        return o == null ? BigDecimal.ZERO : new BigDecimal(o.toString());
    }
}
