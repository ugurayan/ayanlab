package com.ayanlab.accounting.web;

import jakarta.validation.Valid;
import jakarta.validation.constraints.DecimalMin;
import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.NotNull;
import jakarta.validation.constraints.Pattern;
import jakarta.validation.constraints.Size;
import java.math.BigDecimal;
import java.time.LocalDate;
import java.time.LocalDateTime;
import java.util.List;

/** Stok modülü istek DTO'ları. */
public final class StockApi {

    private StockApi() {
    }

    /** Depo kartı. name: resmi ad (zorunlu); address: adres satırı 1; addressLine2: oda/kat vb. */
    public record WarehouseRequest(
            @NotBlank @Size(max = 200) String name,
            String address,
            @Pattern(regexp = "[A-Za-z]{2}|^$") String stateCode,
            @Size(max = 200) String displayName,
            @Size(max = 200) String addressLine2,
            @Size(max = 100) String city,
            @Pattern(regexp = "^$|\\d{5}(-\\d{4})?") String postalCode,
            @Pattern(regexp = "[A-Za-z]{2}|^$") String countryCode,
            Boolean foreignAddress,
            BigDecimal latitude,
            BigDecimal longitude,
            @Size(max = 256) String placeId,
            @Size(max = 1000) String description,
            Boolean defaultWarehouse,
            Boolean active,
            @Size(max = 20) @Pattern(regexp = "^$|[A-Za-z0-9-]{1,20}") String code,
            @Pattern(regexp = "^$|OWN|WAREHOUSE_ONLY|THIRD_PARTY|TRANSIT") String warehouseType,
            @Size(max = 100) String contactName,
            @Size(max = 20) String contactPhone,
            Boolean allowNegativeStock) {
    }

    /** Onay/ret/düzeltme/tamamlama için isteğe bağlı not. */
    public record StockStatusDecision(@Size(max = 1000) String note) {
    }

    public record StockLine(
            @NotNull Long productId,
            @NotNull @DecimalMin(value = "0.001") BigDecimal quantity) {
    }

    /** direction: OUT (giden) veya IN (gelen). */
    public record DeliveryNoteRequest(
            @NotBlank String direction,
            String title,
            @NotNull Long warehouseId,
            Long customerId,
            String counterparty,
            String shipAddress,
            String shipCity,
            String shipZip,
            @Pattern(regexp = "[A-Za-z]{2}|^$") String shipState,
            String deliveryMethod,
            String driverName,
            String vehiclePlate,
            @NotNull LocalDate issueDate,
            LocalDateTime shipAt,
            @NotNull @Valid @Size(min = 1) List<StockLine> lines) {
    }

    public record TransferRequest(
            @NotNull Long fromWarehouseId,
            @NotNull Long toWarehouseId,
            String deliveredBy,
            String receivedBy,
            @NotNull LocalDate issueDate,
            LocalDateTime shipAt,
            @NotNull @Valid @Size(min = 1) List<StockLine> lines,
            @Size(max = 120) String title) {
    }

    /** Onay, ret, düzeltme ve tamamlama işlemleri için isteğe bağlı not. */
    public record TransferDecision(@Size(max = 1000) String note) {
    }


    /** scope: ALL (tüm ürünler), CATEGORY (kategori), SELECTED (seçili ürünler). */
    public record PriceListRequest(
            @NotBlank String name,
            @NotBlank String scope,
            String category,
            @DecimalMin("0.00") BigDecimal bulkDiscountPercent,
            List<PriceLineRequest> lines) {
    }

    public record PriceLineRequest(
            @NotNull Long productId,
            @DecimalMin("0.00") BigDecimal discountPercent) {
    }
}
