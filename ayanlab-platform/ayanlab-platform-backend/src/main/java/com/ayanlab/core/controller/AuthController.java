package com.ayanlab.core.controller;

import com.ayanlab.core.annotation.ClientHeaders;
import com.ayanlab.core.constant.ApiPathPrefixes;
import com.ayanlab.core.dto.ClientHeadersPayload;
import com.ayanlab.core.dto.request.*;
import com.ayanlab.core.dto.response.ApiResponse;
import com.ayanlab.core.dto.response.AppCatalogEntry;
import com.ayanlab.core.dto.response.CurrentSessionResponse;
import com.ayanlab.core.dto.response.DeviceSessionResponse;
import com.ayanlab.core.dto.response.TokenResponse;
import com.ayanlab.core.entity.User;
import com.ayanlab.core.entity.UserProfile;
import com.ayanlab.core.repository.AppRepository;
import com.ayanlab.core.service.IAuthorizationResolverService;
import com.ayanlab.core.service.IProfileService;
import com.ayanlab.core.service.IUserService;
import com.ayanlab.core.service.verification.SelfVerificationService;
import com.ayanlab.security.service.AuthService;
import io.swagger.v3.oas.annotations.tags.Tag;
import jakarta.validation.Valid;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.Map;

/**
 * Identity endpoints of the platform: sign-up, sign-in, token refresh, sign-out, e-mail and SMS
 * confirmation, password reset and change, username reminder, enrolment in another app (/enroll), the "me"
 * endpoint, the list of profiles, and the list and revoke of device sessions (/sessions).
 *
 * Each method reads the client headers, builds a CoreContext and calls AuthService. Public endpoints (sign-up,
 * sign-in, refresh, reset) are allowed without a token in SecurityConfig. Others need a valid access token.
 * The app catalog is public (GET /apps/catalog).
 *
 * @createdDate 2026-11-14
 * @updateDate 2026-12-12
 */
@Slf4j
@RestController
@RequestMapping(ApiPathPrefixes.CORE)
@Tag(name = "Auth", description = "Register, login, token refresh (central auth service)")
@RequiredArgsConstructor
public class AuthController extends BaseController {

    private static final String BASE_PATH = ApiPathPrefixes.CORE;

    private final AuthService authService;
    private final SelfVerificationService selfVerificationService;
    private final AppRepository appRepository;
    private final IUserService userService;
    private final IProfileService profileService;
    private final IAuthorizationResolverService authorizationResolverService;
    private final com.ayanlab.core.service.onboarding.OrganizationOnboardingService onboarding;

    @GetMapping("/apps/catalog")
    public ResponseEntity<ApiResponse<java.util.List<AppCatalogEntry>>> appCatalog(
            @ClientHeaders(requireTokens = false, requireAppId = false) ClientHeadersPayload headers) {
        TracedCall call = tracedCall(log, "app-catalog", "GET", BASE_PATH + "/apps/catalog", headers, null, null);
        try {
            java.util.List<AppCatalogEntry> entries = appRepository.findAll().stream()
                    .filter(a -> Boolean.TRUE.equals(a.getIsActive()))
                    .map(a -> new AppCatalogEntry(a.getId(), a.getCode(), a.getName()))
                    .sorted(java.util.Comparator.comparing(AppCatalogEntry::name))
                    .toList();
            return okBody(entries, call.context());
        } catch (Exception e) {
            call.trace().error(e);
            throw e;
        }
    }

    @PostMapping({"/register", "/user/register"})
    public ResponseEntity<ApiResponse<TokenResponse>> register(
            @ClientHeaders(requireTokens = false) ClientHeadersPayload headers,
            @Valid @RequestBody RegisterRequest request) {
        TracedCall call = tracedCall(log, "register", "POST", BASE_PATH + "/user/register", headers, request, null);
        try {
            TokenResponse data = authService.register(request, call.context());
            ResponseEntity<ApiResponse<TokenResponse>> response = createdBody(data, "User registered", call.context());
            call.trace().success(Map.of("success", true));
            return response;
        } catch (Exception e) {
            call.trace().error(e);
            throw e;
        }
    }

    @PostMapping("/login")
    public ResponseEntity<ApiResponse<TokenResponse>> login(
            @ClientHeaders(requireTokens = false) ClientHeadersPayload headers,
            @Valid @RequestBody LoginRequest request) {
        TracedCall call = tracedCall(log, "login", "POST", BASE_PATH + "/login", headers, request, null);
        try {
            TokenResponse data = authService.login(request, call.context());
            ResponseEntity<ApiResponse<TokenResponse>> response = okBody(data, call.context());
            call.trace().success(Map.of("success", true));
            return response;
        } catch (Exception e) {
            call.trace().error(e);
            throw e;
        }
    }

    @PostMapping("/confirm-email")
    public ResponseEntity<ApiResponse<Boolean>> confirmEmail(
            @ClientHeaders(requireTokens = false) ClientHeadersPayload headers,
            @Valid @RequestBody ConfirmCodeRequest request) {
        TracedCall call = tracedCall(log, "confirm-email", "POST", BASE_PATH + "/confirm-email", headers, request, null);
        try {
            boolean data = authService.confirmEmail(request.userId(), request.code(), call.context());
            ResponseEntity<ApiResponse<Boolean>> response = okBody(data, call.context());
            call.trace().success(Map.of("success", data));
            return response;
        } catch (Exception e) {
            call.trace().error(e);
            throw e;
        }
    }

    @PostMapping("/confirm-sms")
    public ResponseEntity<ApiResponse<Boolean>> confirmSms(
            @ClientHeaders(requireTokens = false) ClientHeadersPayload headers,
            @Valid @RequestBody ConfirmCodeRequest request) {
        TracedCall call = tracedCall(log, "confirm-sms", "POST", BASE_PATH + "/confirm-sms", headers, request, null);
        try {
            boolean data = authService.confirmSms(request.userId(), request.code(), call.context());
            ResponseEntity<ApiResponse<Boolean>> response = okBody(data, call.context());
            call.trace().success(Map.of("success", data));
            return response;
        } catch (Exception e) {
            call.trace().error(e);
            throw e;
        }
    }

    /** After OTP challenge succeeds — mark email or sms verified for the JWT user. */
    @PostMapping("/me/verification/complete")
    public ResponseEntity<ApiResponse<Boolean>> completeVerification(
            @ClientHeaders ClientHeadersPayload headers,
            @RequestBody java.util.Map<String, String> body) {
        TracedCall call = tracedCall(log, "me-verification-complete", "POST",
                BASE_PATH + "/me/verification/complete", headers, body, null);
        try {
            String channel = body != null ? body.get("channel") : null;
            boolean data = authService.completeChannelVerification(channel, call.context());
            call.trace().success(Map.of("channel", channel == null ? "" : channel, "ok", data));
            return okBody(data, call.context());
        } catch (Exception e) {
            call.trace().error(e);
            throw e;
        }
    }

    /** Sends a verification code to the signed-in user's own email or mobile through the platform OTP service. */
    @PostMapping("/me/verification/send")
    public ResponseEntity<ApiResponse<SelfVerificationService.SendResult>> sendMyVerification(
            @ClientHeaders ClientHeadersPayload headers,
            @RequestBody java.util.Map<String, String> body) {
        TracedCall call = tracedCall(log, "me-verification-send", "POST",
                BASE_PATH + "/me/verification/send", headers, body, null);
        try {
            SelfVerificationService.SendResult data = selfVerificationService.send(
                    call.context().getUserId(), body != null ? body.get("channel") : null);
            call.trace().success(Map.of("channel", data.channel(), "sent", data.sent()));
            return okBody(data, call.context());
        } catch (Exception e) {
            call.trace().error(e);
            throw e;
        }
    }

    /** Confirms the code for the signed-in user's own email or mobile and marks that channel verified. */
    @PostMapping("/me/verification/confirm")
    public ResponseEntity<ApiResponse<Boolean>> confirmMyVerification(
            @ClientHeaders ClientHeadersPayload headers,
            @RequestBody java.util.Map<String, String> body) {
        TracedCall call = tracedCall(log, "me-verification-confirm", "POST",
                BASE_PATH + "/me/verification/confirm", headers, null, null);
        try {
            String channel = body != null ? body.get("channel") : null;
            boolean data = selfVerificationService.confirm(
                    call.context().getUserId(), channel, body != null ? body.get("code") : null);
            call.trace().success(Map.of("channel", channel == null ? "" : channel, "verified", data));
            return okBody(data, call.context());
        } catch (Exception e) {
            call.trace().error(e);
            throw e;
        }
    }

    @PostMapping("/forgot-password")
    public ResponseEntity<ApiResponse<String>> forgotPassword(
            @ClientHeaders(requireTokens = false) ClientHeadersPayload headers,
            @Valid @RequestBody ForgotRequest request) {
        TracedCall call = tracedCall(log, "forgot-password", "POST", BASE_PATH + "/forgot-password", headers, request, null);
        try {
            String data = authService.forgotPassword(request.emailOrMobile(), call.context());
            ResponseEntity<ApiResponse<String>> response = okBody(data, call.context());
            call.trace().success(Map.of("success", true));
            return response;
        } catch (Exception e) {
            call.trace().error(e);
            throw e;
        }
    }

    @PostMapping("/reset-password")
    public ResponseEntity<ApiResponse<Boolean>> resetPassword(
            @ClientHeaders(requireTokens = false) ClientHeadersPayload headers,
            @Valid @RequestBody ResetPasswordRequest request) {
        TracedCall call = tracedCall(log, "reset-password", "POST", BASE_PATH + "/reset-password", headers, request, null);
        try {
            boolean data = authService.resetPassword(request.token(), request.newPassword(), call.context());
            ResponseEntity<ApiResponse<Boolean>> response = okBody(data, call.context());
            call.trace().success(Map.of("success", data));
            return response;
        } catch (Exception e) {
            call.trace().error(e);
            throw e;
        }
    }

    @PostMapping("/forgot-username")
    public ResponseEntity<ApiResponse<Boolean>> forgotUsername(
            @ClientHeaders(requireTokens = false) ClientHeadersPayload headers,
            @Valid @RequestBody ForgotRequest request) {
        TracedCall call = tracedCall(log, "forgot-username", "POST", BASE_PATH + "/forgot-username", headers, request, null);
        try {
            boolean data = authService.forgotUsername(request.emailOrMobile(), call.context());
            ResponseEntity<ApiResponse<Boolean>> response = okBody(data, call.context());
            call.trace().success(Map.of("success", data));
            return response;
        } catch (Exception e) {
            call.trace().error(e);
            throw e;
        }
    }

    @PostMapping("/change-password")
    public ResponseEntity<ApiResponse<Boolean>> changePassword(
            @ClientHeaders(requireTokens = false) ClientHeadersPayload headers,
            @Valid @RequestBody ChangePasswordRequest request) {
        TracedCall call = tracedCall(log, "change-password", "POST", BASE_PATH + "/change-password", headers, request, null);
        try {
            boolean data = authService.changePassword(request.userId(), request.oldPassword(), request.newPassword(), call.context());
            ResponseEntity<ApiResponse<Boolean>> response = okBody(data, call.context());
            call.trace().success(Map.of("success", data));
            return response;
        } catch (Exception e) {
            call.trace().error(e);
            throw e;
        }
    }

    @GetMapping("/profiles")
    public ResponseEntity<ApiResponse<java.util.List<com.ayanlab.core.entity.UserProfile>>> listProfiles(
            @ClientHeaders(requireTokens = false) ClientHeadersPayload headers,
            @RequestParam java.util.UUID userId,
            @RequestParam(required = false) java.util.UUID appId) {
        java.util.UUID resolvedAppId = appId;
        if (resolvedAppId == null && headers.appId() != null && !headers.appId().isBlank()) {
            resolvedAppId = java.util.UUID.fromString(headers.appId());
        }
        TracedCall call = tracedCall(log, "list-profiles", "GET", BASE_PATH + "/profiles", headers, null,
            java.util.Map.of("userId", String.valueOf(userId), "appId", String.valueOf(resolvedAppId)));
        try {
            var data = authService.listProfilesForUser(userId, resolvedAppId);
            return okBody(data, call.context());
        } catch (Exception e) {
            call.trace().error(e);
            throw e;
        }
    }

    @PostMapping("/enroll")
    public ResponseEntity<ApiResponse<TokenResponse>> enrollToApp(
            @ClientHeaders(requireTokens = false) ClientHeadersPayload headers,
            @Valid @RequestBody EnrollRequest request) {
        TracedCall call = tracedCall(log, "enroll", "POST", BASE_PATH + "/enroll", headers, request, null);
        try {
            TokenResponse data = authService.enrollToApp(request, call.context());
            ResponseEntity<ApiResponse<TokenResponse>> response = okBody(data, call.context());
            call.trace().success(Map.of("success", true));
            return response;
        } catch (Exception e) {
            call.trace().error(e);
            throw e;
        }
    }

    @PostMapping("/refresh")
    public ResponseEntity<ApiResponse<TokenResponse>> refreshToken(
            @ClientHeaders(requireTokens = false) ClientHeadersPayload headers,
            @Valid @RequestBody RefreshTokenRequest request) {
        TracedCall call = tracedCall(log, "refresh-token", "POST", BASE_PATH + "/refresh", headers, request, null);
        try {
            TokenResponse data = authService.refreshToken(request, call.context());
            ResponseEntity<ApiResponse<TokenResponse>> response = okBody(data, call.context());
            call.trace().success(Map.of("success", true));
            return response;
        } catch (Exception e) {
            call.trace().error(e);
            throw e;
        }
    }

    // Consumers: ayanlab-accounting-ui, ayanlab-accounting-mobile, ayanlab-pms-ui/backend, ayanlab-hrm-backend (PlatformIdentityClient), ayanlab-platform-ui (AuthContext). Only add fields here; never rename or remove one. Added: mobile, createdAt, updatedAt (2026-12-22).
    @GetMapping("/me")
    public ResponseEntity<ApiResponse<CurrentSessionResponse>> me(
            @ClientHeaders ClientHeadersPayload headers) {
        TracedCall call = tracedCall(log, "current-session", "GET", BASE_PATH + "/me", headers, null, null);
        try {
            var ctx = call.context();
            User user = ctx.getUserId() != null ? userService.findById(ctx.getUserId(), ctx) : null;
            java.util.List<UserProfile> profiles = ctx.getUserId() != null
                    ? profileService.findByUser(ctx.getUserId(), ctx)
                    : java.util.List.of();
            CurrentSessionResponse data = CurrentSessionResponse.builder()
                    .userId(user != null ? user.getId() : ctx.getUserId())
                    .email(user != null ? user.getEmail() : null)
                    .firstName(user != null ? user.getFirstName() : null)
                    .lastName(user != null ? user.getLastName() : null)
                    .avatarUrl(user != null ? user.getAvatarUrl() : null)
                    .appId(ctx.getAppId())
                    .profileId(ctx.getProfileId())
                    .orgId(ctx.getOrgId())
                    .profiles(profiles.stream().map(p -> CurrentSessionResponse.ProfileSummary.builder()
                            .id(p.getId())
                            .profileSlug(p.getProfileSlug())
                            .organizationId(p.getOrganizationId())
                            .isActive(p.getIsActive())
                            .build()).toList())
                    .authorization(authorizationResolverService.resolveForCurrentProfile(ctx))
                    .emailVerified(user != null && Boolean.TRUE.equals(user.getIsEmailVerified()))
                    .mobileVerified(user != null && Boolean.TRUE.equals(user.getIsMobileVerified()))
                    .agreementsAccepted(user != null && onboarding.hasAcceptedAgreements(user.getId()))
                    .mobile(user != null ? user.getMobile() : null)
                    .identityVerified(user != null && Boolean.TRUE.equals(user.getFullNameVerified()))
                    .profileApproved(profiles.stream()
                            .anyMatch(p -> p.getId().equals(ctx.getProfileId()) && Boolean.TRUE.equals(p.getIsApproved())))
                    .createdAt(user != null ? user.getCreatedAt() : null)
                    .updatedAt(user != null ? user.getUpdatedAt() : null)
                    .build();
            return okBody(data, ctx);
        } catch (Exception e) {
            call.trace().error(e);
            throw e;
        }
    }

    @PostMapping("/logout")
    public ResponseEntity<ApiResponse<Void>> logout(
            @RequestHeader(value = "Authorization", required = false) String authHeader,
            @ClientHeaders ClientHeadersPayload headers,
            @RequestBody(required = false) LogoutRequest request) {
        TracedCall call = tracedCall(log, "logout", "POST", BASE_PATH + "/logout", headers, request, null);
        try {
            String token = resolveBearer(authHeader, call.context().getToken());
            boolean allDevices = request != null && request.isAllDevices();
            authService.logout(token, call.context(), allDevices);
            ResponseEntity<ApiResponse<Void>> response = okBody(null, "Logged out", call.context());
            call.trace().success(Map.of("success", true, "allDevices", allDevices));
            return response;
        } catch (Exception e) {
            call.trace().error(e);
            throw e;
        }
    }

    @GetMapping("/sessions")
    public ResponseEntity<ApiResponse<java.util.List<DeviceSessionResponse>>> listSessions(
            @RequestHeader(value = "Authorization", required = false) String authHeader,
            @ClientHeaders ClientHeadersPayload headers) {
        TracedCall call = tracedCall(log, "list-sessions", "GET", BASE_PATH + "/sessions", headers, null, null);
        try {
            String token = resolveBearer(authHeader, call.context().getToken());
            java.util.List<DeviceSessionResponse> data =
                    authService.listDeviceSessions(call.context(), token);
            return okBody(data, call.context());
        } catch (Exception e) {
            call.trace().error(e);
            throw e;
        }
    }

    @DeleteMapping("/sessions/{sessionId}")
    public ResponseEntity<ApiResponse<Void>> revokeSession(
            @PathVariable String sessionId,
            @ClientHeaders ClientHeadersPayload headers) {
        TracedCall call = tracedCall(
                log, "revoke-session", "DELETE", BASE_PATH + "/sessions/" + sessionId, headers, null, null);
        try {
            authService.revokeDeviceSession(call.context(), sessionId);
            return okBody(null, "Session revoked", call.context());
        } catch (Exception e) {
            call.trace().error(e);
            throw e;
        }
    }

    private static String resolveBearer(String authHeader, String contextToken) {
        if (authHeader != null && authHeader.startsWith("Bearer ") && authHeader.length() > 7) {
            return authHeader.substring(7).trim();
        }
        if (contextToken != null && !contextToken.isBlank()) {
            return contextToken.trim();
        }
        return "";
    }
}