package com.ayanlab.core.controller;

import com.ayanlab.core.annotation.ClientHeaders;
import com.ayanlab.core.constant.ApiPathPrefixes;
import com.ayanlab.core.dto.ClientHeadersPayload;
import com.ayanlab.core.dto.response.ApiResponse;
import com.ayanlab.core.exception.BadRequestException;
import com.ayanlab.core.service.account.AccountAvailabilityService;
import jakarta.servlet.http.HttpServletRequest;
import lombok.RequiredArgsConstructor;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import java.util.UUID;

/**
 * Public check used by sign-up screens: is this email or mobile already registered for the app in X-App-Id?
 * Called when a field loses focus. Rate limited per client address.
 */
@RestController
@RequestMapping(ApiPathPrefixes.CORE + "/availability")
@RequiredArgsConstructor
public class AccountAvailabilityController {

    private final AccountAvailabilityService availability;

    @PostMapping
    public ApiResponse<AccountAvailabilityService.Availability> check(
            @ClientHeaders(requireTokens = false) ClientHeadersPayload headers,
            @RequestBody AvailabilityBody body,
            HttpServletRequest request) {
        UUID appId;
        try {
            appId = headers == null || headers.appId() == null ? null : UUID.fromString(headers.appId());
        } catch (IllegalArgumentException e) {
            throw new BadRequestException("X-App-Id must be a UUID");
        }
        AccountAvailabilityService.Availability result = availability.check(
                appId,
                body == null ? null : body.email(),
                body == null ? null : body.mobile(),
                request.getRemoteAddr());
        return ApiResponse.ok(result, "ok", headers != null ? headers.correlationId() : null);
    }

    public record AvailabilityBody(String email, String mobile) {}
}
