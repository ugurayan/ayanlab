package com.ayanlab.core.dto.request;

import jakarta.validation.constraints.Max;
import jakarta.validation.constraints.Min;
import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.NotNull;
import java.util.UUID;

public record BankCardCreateRequest(
    @NotBlank String cardholderName,
    @NotBlank String cardNumber,
    @NotNull @Min(1) @Max(12) Integer expiryMonth,
    @NotNull Integer expiryYear,
    String cvv,
    Boolean isDefault,
    UUID profileId
) {}
