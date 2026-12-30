package com.ayanlab.core.dto.request;

import jakarta.validation.constraints.Max;
import jakarta.validation.constraints.Min;

/**
 * Body for updating a card's cardholder name, expiry year and default flag. Card numbers are not
 * updatable here.
 *
 * @createdDate 2026-12-10
 * @updateDate 2026-12-10
 */
public record BankCardUpdateRequest(
    String cardholderName,
    @Min(1) @Max(12) Integer expiryMonth,
    Integer expiryYear,
    Boolean isDefault
) {}
