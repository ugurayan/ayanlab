package com.ayanlab.core.dto.request;

import jakarta.validation.constraints.Max;
import jakarta.validation.constraints.Min;

public record BankCardUpdateRequest(
    String cardholderName,
    @Min(1) @Max(12) Integer expiryMonth,
    Integer expiryYear,
    Boolean isDefault
) {}
