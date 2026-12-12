package com.ayanlab.hrm.backend.domain.identity;

import com.ayanlab.core.annotation.ClientHeaders;
import com.ayanlab.core.authz.cache.ProfileAuthzCacheService;
import com.ayanlab.core.controller.BaseController;
import com.ayanlab.core.dto.ClientHeadersPayload;
import com.ayanlab.core.dto.EffectiveAuthorization;
import com.ayanlab.core.dto.request.ChangePasswordRequest;
import com.ayanlab.core.dto.request.LoginRequest;
import com.ayanlab.core.dto.request.RegisterRequest;
import com.ayanlab.core.dto.response.ApiResponse;
import com.ayanlab.core.dto.response.CurrentSessionResponse;
import com.ayanlab.core.dto.response.TokenResponse;
import com.ayanlab.hrm.backend.domain.profile.HrmRegisterRequest;
import com.ayanlab.hrm.backend.domain.profile.ProfileOnboardingService;
import com.ayanlab.hrm.backend.infra.PlatformIdentityClient;
import com.ayanlab.hrm.backend.infra.PlatformInfraClient;
import io.swagger.v3.oas.annotations.tags.Tag;
import jakarta.validation.Valid;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.concurrent.CompletableFuture;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.http.MediaType;
import org.springframework.http.ResponseEntity;
import org.springframework.util.StringUtils;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;

/**
 * Product-facing identity: UI → HRM → Core. Never expose Core paths to the browser.
 */
@Slf4j
@RestController
@RequestMapping("/hrm/api")
@RequiredArgsConstructor
@Tag(name = "HRM · Identity", description = "Register / login / refresh via platform Core")
public class HrmIdentityController extends BaseController {

    private final PlatformIdentityClient platformIdentity;
    private final PlatformInfraClient platformInfra;
    private final ProfileAuthzCacheService profileAuthzCacheService;
    private final ProfileOnboardingService profileOnboardingService;

    @PostMapping(
            value = "/user/register",
            consumes = MediaType.APPLICATION_JSON_VALUE,
            produces = MediaType.APPLICATION_JSON_VALUE)
    public ResponseEntity<ApiResponse<Map<String, Object>>> register(
            @Valid @RequestBody HrmRegisterRequest request,
            @ClientHeaders(requireTokens = false) ClientHeadersPayload headers) {
        TracedCall call = tracedCall(log, "hrm-user-register", "POST", "/hrm/api/user/register", headers, request, null);
        try {
            RegisterRequest coreReq = request.toCore();
            if (coreReq.sendEmail() == null || coreReq.sendSms() == null) {
                coreReq = new RegisterRequest(
                        coreReq.email(),
                        coreReq.password(),
                        coreReq.firstName(),
                        coreReq.lastName(),
                        coreReq.phone(),
                        coreReq.phoneCountryIso(),
                        coreReq.phoneCountryCode(),
                        coreReq.sendEmail() != null ? coreReq.sendEmail() : Boolean.TRUE,
                        coreReq.sendSms() != null ? coreReq.sendSms() : Boolean.TRUE,
                        coreReq.emailTemplateCode(),
                        coreReq.smsTemplateCode(),
                        coreReq.profileType());
            }

            TokenResponse tokens = platformIdentity.register(coreReq, headers);
            Map<String, Object> payload = toLoginPayload(tokens);

            if (tokens.getProfileId() != null) {
                List<ProfileOnboardingService.ExperienceInput> exps = request.experiences() == null
                        ? List.of()
                        : request.experiences().stream()
                                .map(e -> new ProfileOnboardingService.ExperienceInput(
                                        e.jobRoleId(), e.years(), e.months(), e.days(), e.notes()))
                                .toList();
                profileOnboardingService.persistSignupExtras(
                        tokens.getProfileId(), request.industryId(), request.jobRoleIds(), exps);
                profileOnboardingService.notify(
                        tokens.getProfileId(),
                        "registered",
                        "Welcome to AyanLab HRM",
                        "Your account was created successfully.");
                profileOnboardingService.notify(
                        tokens.getProfileId(),
                        "pending_approval",
                        "Profile pending approval",
                        "Your profile is not approved yet. You can verify email/SMS and complete settings while you wait.");
            }

            ClientHeadersPayload authed = withTokens(headers, tokens);
            warmAuthzCache(authed, tokens);
            scheduleVerificationSends(tokens, headers);

            call.trace().success(Map.of("userId", String.valueOf(tokens.getUserId())));
            return createdBody(payload, "User registered", call.context());
        } catch (Exception e) {
            call.trace().error(e);
            throw e;
        }
    }

    @PostMapping(
            value = "/login",
            consumes = MediaType.APPLICATION_JSON_VALUE,
            produces = MediaType.APPLICATION_JSON_VALUE)
    public ResponseEntity<ApiResponse<Map<String, Object>>> login(
            @Valid @RequestBody LoginRequest request,
            @ClientHeaders(requireTokens = false) ClientHeadersPayload headers) {
        TracedCall call = tracedCall(log, "hrm-login", "POST", "/hrm/api/login", headers, request, null);
        try {
            TokenResponse tokens = platformIdentity.login(request, headers);
            Map<String, Object> payload = toLoginPayload(tokens);
            warmAuthzCache(withTokens(headers, tokens), tokens);
            call.trace().success(Map.of("userId", String.valueOf(tokens.getUserId())));
            return ok(payload, call.context());
        } catch (Exception e) {
            call.trace().error(e);
            throw e;
        }
    }

    @PostMapping(
            value = "/refresh",
            consumes = MediaType.APPLICATION_JSON_VALUE,
            produces = MediaType.APPLICATION_JSON_VALUE)
    public ResponseEntity<ApiResponse<Map<String, Object>>> refresh(
            @RequestBody Map<String, String> body,
            @ClientHeaders(requireTokens = false) ClientHeadersPayload headers) {
        TracedCall call = tracedCall(log, "hrm-refresh", "POST", "/hrm/api/refresh", headers, body, null);
        try {
            TokenResponse tokens = platformIdentity.refresh(body, headers);
            Map<String, Object> payload = toLoginPayload(tokens);
            warmAuthzCache(withTokens(headers, tokens), tokens);
            call.trace().success(Map.of("refreshed", true));
            return ok(payload, call.context());
        } catch (Exception e) {
            call.trace().error(e);
            throw e;
        }
    }

    @PostMapping(
            value = "/change-password",
            consumes = MediaType.APPLICATION_JSON_VALUE,
            produces = MediaType.APPLICATION_JSON_VALUE)
    public ResponseEntity<ApiResponse<Boolean>> changePassword(
            @Valid @RequestBody ChangePasswordRequest request,
            @ClientHeaders ClientHeadersPayload headers) {
        TracedCall call = tracedCall(log, "hrm-change-password", "POST", "/hrm/api/change-password", headers, request, null);
        try {
            Boolean ok = platformIdentity.changePassword(request, headers);
            call.trace().success(Map.of("ok", Boolean.TRUE.equals(ok)));
            return ok(ok, call.context());
        } catch (Exception e) {
            call.trace().error(e);
            throw e;
        }
    }

    @GetMapping(value = "/me", produces = MediaType.APPLICATION_JSON_VALUE)
    public ResponseEntity<ApiResponse<CurrentSessionResponse>> me(
            @ClientHeaders ClientHeadersPayload headers) {
        TracedCall call = tracedCall(log, "hrm-me", "GET", "/hrm/api/me", headers, null, null);
        try {
            CurrentSessionResponse session = platformIdentity.me(headers);
            call.trace().success(Map.of("userId", String.valueOf(session != null ? session.getUserId() : null)));
            return ok(session, call.context());
        } catch (Exception e) {
            call.trace().error(e);
            throw e;
        }
    }

    @GetMapping(value = "/places/autocomplete", produces = MediaType.APPLICATION_JSON_VALUE)
    public ResponseEntity<ApiResponse<List<Map<String, String>>>> placesAutocomplete(
            @RequestParam("input") String input,
            @RequestParam(value = "lang", required = false) String lang,
            @ClientHeaders(requireTokens = false) ClientHeadersPayload headers) {
        TracedCall call = tracedCall(
                log, "hrm-places-autocomplete", "GET", "/hrm/api/places/autocomplete", headers, null, Map.of("input", input));
        try {
            List<Map<String, String>> data = platformIdentity.placesAutocomplete(input, lang, headers);
            call.trace().success(Map.of("count", data != null ? data.size() : 0));
            return ok(data, call.context());
        } catch (Exception e) {
            call.trace().error(e);
            throw e;
        }
    }

    private void warmAuthzCache(ClientHeadersPayload headers, TokenResponse tokens) {
        try {
            EffectiveAuthorization effective = platformIdentity.effectiveAuthorization(headers);
            profileAuthzCacheService.remember(effective);
        } catch (Exception ex) {
            log.warn(
                    "authz warm failed userId={} correlationId={}: {}",
                    tokens.getUserId(),
                    headers != null ? headers.correlationId() : null,
                    ex.getMessage());
        }
    }

    private void scheduleVerificationSends(TokenResponse tokens, ClientHeadersPayload headers) {
        String email = tokens.getUser() != null ? tokens.getUser().getEmail() : null;
        String mobile = tokens.getUser() != null ? tokens.getUser().getMobile() : null;
        String correlationId = headers != null ? headers.correlationId() : null;
        CompletableFuture.runAsync(() -> {
            try {
                if (StringUtils.hasText(email)) {
                    platformInfra.requestOtp("email", email, "hrm_email_verify");
                }
            } catch (Exception ex) {
                log.warn("async email verify send soft-fail correlationId={}: {}", correlationId, ex.getMessage());
            }
            try {
                if (StringUtils.hasText(mobile)) {
                    platformInfra.requestOtp("sms", mobile, "hrm_mobile_verify");
                }
            } catch (Exception ex) {
                log.warn("async sms verify send soft-fail correlationId={}: {}", correlationId, ex.getMessage());
            }
        });
    }

    private static ClientHeadersPayload withTokens(ClientHeadersPayload headers, TokenResponse tokens) {
        if (headers == null) {
            return new ClientHeadersPayload(
                    null,
                    tokens.getAppId() != null ? tokens.getAppId().toString() : null,
                    "Web",
                    tokens.getRefreshToken(),
                    tokens.getAccessToken(),
                    null,
                    tokens.getProfileId() != null ? tokens.getProfileId().toString() : null,
                    tokens.getOrgId() != null ? tokens.getOrgId().toString() : null);
        }
        return new ClientHeadersPayload(
                headers.correlationId(),
                headers.appId(),
                headers.clientType(),
                tokens.getRefreshToken() != null ? tokens.getRefreshToken() : headers.refreshToken(),
                tokens.getAccessToken() != null ? tokens.getAccessToken() : headers.token(),
                headers.language(),
                tokens.getProfileId() != null ? tokens.getProfileId().toString() : headers.profileId(),
                tokens.getOrgId() != null ? tokens.getOrgId().toString() : headers.orgId());
    }

    private static Map<String, Object> toLoginPayload(TokenResponse tokens) {
        Map<String, Object> payload = new HashMap<>();
        payload.put("accessToken", tokens.getAccessToken());
        payload.put("refreshToken", tokens.getRefreshToken());
        payload.put("expiresTokenAt", tokens.getExpiresTokenAt());
        payload.put("expiresRefreshTokenAt", tokens.getExpiresRefreshTokenAt());
        payload.put("userId", tokens.getUserId());
        payload.put("profileId", tokens.getProfileId());
        payload.put("orgId", tokens.getOrgId());
        payload.put("appId", tokens.getAppId());
        payload.put("access", tokens.getAccess());
        payload.put("user", tokens.getUser());
        if (tokens.getUser() != null) {
            payload.put("firstName", tokens.getUser().getFirstName());
            payload.put("lastName", tokens.getUser().getLastName());
            payload.put("email", tokens.getUser().getEmail());
            payload.put("registrationStatus", tokens.getUser().getRegistrationStatus());
            // Menus unlock only when Core profile isApproved=true
            payload.put("profileApproved", Boolean.TRUE.equals(tokens.getUser().getApprovalStatus()));
            payload.put("approvalStatus", tokens.getUser().getApprovalStatus());
        } else {
            payload.put("profileApproved", false);
        }
        return payload;
    }
}
