package com.ayanlab.core.dto.request;

import jakarta.validation.constraints.Max;
import jakarta.validation.constraints.Min;
import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.NotNull;
import java.util.UUID;

/**
 * Body for adding a payment card to a profile: cvv, default flag and profile id.
 *
 * @createdDate 2026-12-10
 * @updateDate 2026-12-10
 */
public record BankCardCreateRequest(
    @NotBlank String cardholderName,
    @NotBlank String cardNumber,
    @NotNull @Min(1) @Max(12) Integer expiryMonth,
    @NotNull Integer expiryYear,
    String cvv,
    Boolean isDefault,
    UUID profileId
) {}
