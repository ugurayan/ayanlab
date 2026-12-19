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

    public record WarehouseRequest(
            @NotBlank String name,
            String address,
            @Pattern(regexp = "[A-Za-z]{2}|^$") String stateCode) {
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
            @NotNull @Valid @Size(min = 1) List<StockLine> lines) {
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
