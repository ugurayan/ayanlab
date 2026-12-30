package com.ayanlab.accounting.web;

import jakarta.validation.Valid;
import jakarta.validation.constraints.DecimalMin;
import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.NotNull;
import jakarta.validation.constraints.Pattern;
import jakarta.validation.constraints.Size;
import java.math.BigDecimal;
import java.time.LocalDate;
import java.util.List;
import java.util.Set;

/** İstek/yanıt DTO'ları. */
public final class Api {

    private Api() {
    }

    public record BusinessRequest(
            @NotBlank String name,
            @NotBlank @Pattern(regexp = "[A-Za-z]{2}", message = "2 harfli eyalet kodu") String stateCode,
            String timezone,
            Set<@Pattern(regexp = "[A-Za-z]{2}") String> nexusStates) {
    }

    public record CustomerRequest(
            @NotBlank String name,
            String email,
            @Pattern(regexp = "[A-Za-z]{2}|^$") String shipState,
            String shipCity,
            String shipZip,
            String localityCode,
            String exemptionCertificate,
            @Pattern(regexp = "BUSINESS|INDIVIDUAL") String customerType,
            @Size(max = 200) String companyName,
            String taxId,
            @Size(max = 30) String phone,
            @Size(max = 200) String addressLine1,
            Boolean foreignAddress,
            @Pattern(regexp = "[A-Za-z]{3}") String currencyCode,
            @Pattern(regexp = "BUY|SELL") String rateType) {
    }

    public record ProductRequest(
            @NotBlank String name,
            @NotNull @DecimalMin("0.00") BigDecimal unitPrice,
            Boolean taxable,
            String sku,
            String barcode,
            String category,
            String unit,
            Boolean trackStock,
            @DecimalMin("0.00") BigDecimal purchasePrice,
            @DecimalMin("0.000") BigDecimal criticalStock,
            Boolean criticalAlert,
            /** Yalnızca ürün oluşturulurken: başlangıç stoku ve bu stoğun girileceği depo. */
            @DecimalMin("0.000") BigDecimal openingStock,
            Long openingWarehouseId) {
    }

    public record LineRequest(
            Long productId,
            String description,
            @NotNull @DecimalMin(value = "0.001") BigDecimal quantity,
            BigDecimal unitPrice,
            Boolean taxable) {
    }

    public record InvoiceRequest(
            @NotNull Long customerId,
            @NotNull LocalDate issueDate,
            LocalDate dueDate,
            @NotNull @Valid @Size(min = 1) List<LineRequest> lines) {
    }

    public record QuoteRequest(
            @NotNull Long customerId,
            @NotNull LocalDate issueDate,
            LocalDate validUntil,
            @Size(max = 120) String title,
            @Size(max = 1000) String conditions,
            @Pattern(regexp = "[A-Za-z]{3}") String currencyCode,
            @DecimalMin(value = "0.000001") BigDecimal exchangeRate,
            @NotNull @Valid @Size(min = 1) List<LineRequest> lines) {
    }

    public record PaymentRequest(
            @NotNull @DecimalMin(value = "0.01") BigDecimal amount,
            @NotNull LocalDate paidOn,
            @NotBlank String method,
            Long accountId) {
    }

    public record CashAccountRequest(
            @NotBlank String name,
            @NotNull @Pattern(regexp = "CASH|BANK") String accountType,
            @Pattern(regexp = "[A-Za-z]{3}|^$") String currency,
            @DecimalMin("0.00") BigDecimal openingBalance,
            @NotNull LocalDate openingBalanceDate,
            Boolean active) {
    }

    public record DocumentTemplateRequest(
            @NotNull @Pattern(regexp = "INVOICE|QUOTE") String docType,
            @NotBlank @Size(max = 120) String name,
            @NotBlank @Size(max = 120) String documentTitle,
            @Size(max = 500) String headerNote,
            @Size(max = 500) String footerNote,
            Boolean showTaxBreakdown,
            Boolean defaultTemplate) {
    }

    public record TaxEstimateRequest(
            @NotBlank @Pattern(regexp = "[A-Za-z]{2}") String shipState,
            String localityCode,
            boolean exempt,
            @NotNull @Valid @Size(min = 1) List<LineRequest> lines) {
    }

    public record TaxEstimateResponse(
            String shipState,
            BigDecimal taxableBase,
            BigDecimal stateTax,
            BigDecimal localTax,
            BigDecimal totalTax,
            boolean nexusApplied,
            String note) {
    }

    public record InvoiceResponse(
            Long id,
            String number,
            String status,
            Long customerId,
            LocalDate issueDate,
            LocalDate dueDate,
            String shipState,
            boolean exempt,
            BigDecimal subtotal,
            BigDecimal stateTax,
            BigDecimal localTax,
            BigDecimal taxTotal,
            BigDecimal total,
            BigDecimal amountPaid,
            BigDecimal balanceDue,
            List<LineResponse> lines) {
    }

    public record LineResponse(
            Long productId,
            String description,
            BigDecimal quantity,
            BigDecimal unitPrice,
            BigDecimal amount,
            boolean taxable) {
    }
}
