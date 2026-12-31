package com.ayanlab.security.service;

import com.ayanlab.core.service.onboarding.OrganizationOnboardingService;
import com.ayanlab.core.subscription.SubscriptionProperties;
import com.ayanlab.core.authz.cache.ProfileAuthzCacheService;
import com.ayanlab.core.dto.CoreContext;
import com.ayanlab.core.dto.EffectiveAuthorization;
import com.ayanlab.core.enums.RegistrationStatusEnum;
import com.ayanlab.core.dto.request.EnrollRequest;
import com.ayanlab.core.dto.request.LoginRequest;
import com.ayanlab.core.dto.request.RefreshTokenRequest;
import com.ayanlab.core.dto.request.RegisterRequest;
import com.ayanlab.core.dto.response.AccessSummary;
import com.ayanlab.core.dto.response.DeviceSessionResponse;
import com.ayanlab.core.dto.response.TokenResponse;
import com.ayanlab.core.dto.response.UserDetails;
import com.ayanlab.core.exception.*;
import com.ayanlab.core.entity.*;
import com.ayanlab.core.repository.*;
import com.ayanlab.core.service.IAccessSummaryService;
import com.ayanlab.core.service.IAuthorizationResolverService;
import com.ayanlab.core.service.EmailDispatchService;
import com.ayanlab.core.dto.request.SendTemplateEmailRequest;
import com.ayanlab.core.service.IIpLogService;
import com.ayanlab.core.service.ILoginHistoryService;
import com.ayanlab.core.service.impl.ProfileService;
import com.ayanlab.core.service.impl.UserService;
import com.ayanlab.core.service.INotificationTemplateService;
import com.ayanlab.core.entity.NotificationTemplate;
import com.ayanlab.core.enums.ProfileTenancyEnum;
import com.ayanlab.core.session.DeviceSessionPort;
import com.ayanlab.core.session.DeviceSessionRecord;
import com.ayanlab.core.util.IdGenerator;
import com.ayanlab.core.util.PhoneNumberHelper;
import com.ayanlab.core.util.ProfileSlugHelper;
import io.jsonwebtoken.JwtException;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.util.StringUtils;

import java.time.Instant;
import java.util.*;
import java.util.stream.Collectors;

/**
 * The main sign-in and account service of the platform: sign-up, login, token refresh, logout, device
 * sessions, social sign-in, enrolment in another app, password and verification flows.
 *
 * What it produces: a TokenResponse with an access token, a refresh token, the user, the access summary for
 * the frontend, and a session id. Each sign-in registers a device session, so the user can see and revoke it.
 * How the pieces fit: UserService and ProfileService do the writes; AuthorizationResolverService works out
 * the caller's rights; ProfileAuthzCacheService stores them; JwtService signs the tokens; DeviceSessionPort
 * keeps the sessions.
 *
 * SECURITY NOTES (current behaviour, see the method comments):
 * - ensureOrganizationForLogin() attaches a profile with no organisation to DEMO_ORG on login, in every
 *   environment, not only in development.
 * - register() is not transactional, so a failure part-way can leave a user without a profile or role.
 * - createOrganization() and inviteToOrg() are not implemented and throw.
 *
 * @createdDate 2026-11-14
 * @updateDate 2026-12-12
 */
@Slf4j
@Service
@RequiredArgsConstructor
public class AuthService {

    private final UserService userService;
    private final AppRepository appRepository;
    private final ProfileService profileService;
    private final PasswordEncoder passwordEncoder;
    private final JwtService jwtService;
    private final INotificationTemplateService notificationTemplateService;
    private final IAuthorizationResolverService authorizationResolverService;
    private final ProfileAuthzCacheService profileAuthzCacheService;
    private final IAccessSummaryService accessSummaryService;
    private final EmailDispatchService emailDispatchService;
    private final UserRepository userRepository;
    private final UserProfileRepository userProfileRepository;
    private final OrganizationRepository organizationRepository;
    private final OrganizationUserRepository organizationUserRepository;
    private final RoleRepository roleRepository;
    private final ProfileRoleRepository profileRoleRepository;
    private final UserTypeRepository userTypeRepository;
    private final ILoginHistoryService loginHistoryService;
    private final IIpLogService ipLogService;
    private final DeviceSessionPort deviceSessionPort;
    private final OrganizationOnboardingService onboarding;
    private final SubscriptionProperties subscriptionProperties;

    @Transactional
    /**
     * Chooses the profile slug at sign-up: BUSINESS becomes "business", WORKER becomes "worker". A missing type
     * gives the default slug for the organisation (or personal). Any other value is rejected, so only these two
     * can be chosen at sign-up.
     *
     * @createdDate 2026-11-14
     * @updateDate 2026-12-12
     */
    static String resolveProfileSlug(String profileType, CoreContext context) {
        if (profileType == null || profileType.isBlank()) {
            return ProfileSlugHelper.defaultSlug(context.getOrgId());
        }
        switch (profileType.trim().toUpperCase()) {
            case "BUSINESS": return "business";
            case "WORKER": return "worker";
            default:
                throw new CoreException("VALIDATION_ERROR", "profileType must be BUSINESS or WORKER");
        }
    }

    /**
     * Creates a new user, a first profile (status Pending, not approved) and the default role for the chosen
     * profile type (WORKER, or EMPLOYER for BUSINESS). Then it optionally sends a template email,
     * and returns a signed-in session.
     *
     * Notes:
     * - The SMS branch looks up the template and logs that it would send, but it does not send an SMS.
     * - Email template failures are logged and do not stop the sign-up.
     * - The method is not @Transactional, so if a step fails after the user is saved, the partial data stays.
     *
     * @createdDate 2026-11-14
     * @updateDate 2026-12-12
     */
    public TokenResponse register(RegisterRequest req, CoreContext context) {
        UUID appId = context.getAppId();
        if (appId == null)
            throw new CoreException("VALIDATION_ERROR", "Header x-app-id is required");

        PhoneNumberHelper.ParsedPhone parsed = PhoneNumberHelper.parseAndValidate(
                req.phone(),
                req.phoneCountryIso()
        );

        User user = User.builder()
                .appId(appId)
                .email(req.email())
                .isEmailVerified(false)
                .password(passwordEncoder.encode(req.password()))
                .firstName(req.firstName())
                .lastName(req.lastName())
                .mobile(parsed.e164())
                .mobileCountryCode(parsed.countryCode())
                .isMobileVerified(false)
                .build();

        user = userService.create(user, context);

        UserProfile profile = UserProfile.builder()
                .userId(user.getId())
                .appId(appId)
                .profileSlug(resolveProfileSlug(req.profileType(), context))
                .tenancy(context.getOrgId() != null ? ProfileTenancyEnum.ORGANIZATION : ProfileTenancyEnum.PERSONAL)
                .organizationId(context.getOrgId())
                .registeredAt(Instant.now())
                .registrationStatus(RegistrationStatusEnum.Pending)
                .build();
        profile.setIsApproved(false);
        profile = profileService.create(profile, context);
        attachDefaultRoleForSignup(profile.getId(), appId, req.profileType());
        profile = attachPersonalOrganizationForSignup(user, profile, appId);

        boolean sendEmail = Boolean.TRUE.equals(req.sendEmail());
        boolean sendSms = Boolean.TRUE.equals(req.sendSms());
        if (sendEmail && req.emailTemplateCode() != null) {
            try {
                Map<String, Object> params = new HashMap<>();
                params.put("firstName", user.getFirstName());
                params.put("lastName", user.getLastName());
                params.put("email", user.getEmail());
                params.put("appId", appId.toString());
                SendTemplateEmailRequest emailRequest = new SendTemplateEmailRequest(
                        user.getEmail(),
                        appId,
                        req.emailTemplateCode(),
                        context.getLanguage(),
                        params,
                        true
                );
                emailDispatchService.sendTemplateEmail(emailRequest, context);
            } catch (Exception ex) {
                log.warn("[register] email template not found or error sending email: {}", ex.getMessage());
            }
        }
        if (sendSms && req.smsTemplateCode() != null) {
            try {
                NotificationTemplate tmpl = notificationTemplateService.findById(
                    notificationTemplateService.findAll(0,1, appId, com.ayanlab.core.enums.NotificationTypeEnum.SMS, req.smsTemplateCode(), context).getContent().stream().findFirst().map(NotificationTemplate::getId).orElse(null), context);
                log.info("[register] sending sms using template={} to={} correlationId={}", req.smsTemplateCode(), user.getMobile(), context.getCorrelationId());
            } catch (Exception ex) {
                log.warn("[register] sms template not found or error sending sms: {}", ex.getMessage());
            }
        }

        Map<String, Object> additional = new HashMap<>();
        additional.put("coreContext", context);

        CoreContext tokenContext = CoreContext.builder()
            .appId(appId)
            .profileId(profile.getId())
            .orgId(profile.getOrganizationId())
            .userId(user.getId())
            .clientType(context.getClientType())
            .correlationId(context.getCorrelationId())
            .build();

        EffectiveAuthorization authorization = resolveAndRemember(profile.getId(), tokenContext);
        AccessSummary access = null;
        try {
            access = accessSummaryService.build(authorization, profile, null);
        } catch (Exception ex) {
            log.warn("[register] access summary failed (non-fatal): {}", ex.getMessage(), ex);
        }

        return buildTokenResponseWithSession(user, profile, tokenContext, authorization, access, additional);
    }

    /**
     * Signs a user in with email or phone and password, for the app in appKey or the X-App-Id header.
     *
     * Steps: find the app and the user; check the password; reject inactive accounts. Then choose the profile
     * (by profileId, slug, or the only active profile in the app), make sure it has an organisation (see
     * ensureOrganizationForLogin), check the requested organisation, and issue the session. Failed attempts
     * are recorded in the login history and the IP log.
     * Errors: a wrong password and an unknown user both return "Invalid email or password", so attackers cannot
     * tell which accounts exist. Several profiles in one app need a profileSlug or profileId.
     *
     * @createdDate 2026-11-14
     * @updateDate 2026-12-12
     */
    @Transactional
    public TokenResponse login(LoginRequest req, CoreContext context) {
        if ((req.getEmail() == null || req.getEmail().isBlank()) && (req.getPhone() == null || req.getPhone().isBlank())) {
            throw new BadRequestException("Email or phone is required");
        }

        UUID appId = resolveAppIdForLogin(req, context);

        User user = resolveLoginUser(req, appId);
        if (user.getPassword() == null || !passwordEncoder.matches(req.getPassword(), user.getPassword())) {
            loginHistoryService.record(user.getId(), appId, null, false, "INVALID_CREDENTIALS", context);
            ipLogService.record("login", false, context);
            throw new BadRequestException("Invalid email or password");
        }
        if (Boolean.FALSE.equals(user.getIsActive())) {
            loginHistoryService.record(user.getId(), appId, null, false, "INACTIVE", context);
            ipLogService.record("login", false, context);
            throw new ForbiddenException("User account is inactive");
        }

        UserProfile profile = resolveProfileForLogin(user.getId(), appId, req.getProfileId(), req.getProfileSlug());

        // Local/dev convenience: org-scoped IPMS CRUD needs oid in JWT.
        // If the profile has no organization yet, attach DEMO_ORG when present.
        ensureOrganizationForLogin(profile, appId);

        if (req.getOrgId() != null) {
            if (profile.getOrganizationId() == null || !req.getOrgId().equals(profile.getOrganizationId())) {
                throw new ForbiddenException("User is not a member of the requested organization");
            }
        }

        CoreContext tokenContext = CoreContext.builder()
            .appId(appId)
            .profileId(profile.getId())
            .orgId(profile.getOrganizationId())
            .userId(user.getId())
            .clientType(context.getClientType())
            .correlationId(context.getCorrelationId())
            .language(context.getLanguage())
            .build();

        EffectiveAuthorization authorization = resolveAndRemember(profile.getId(), tokenContext);
        AccessSummary access = accessSummaryService.build(authorization, profile, null);

        Map<String, Object> additional = new HashMap<>();
        additional.put("orgCode", access.orgCode());
        additional.put("redirectTo", access.redirectTo());
        additional.put("frontendRole", access.frontendRole());

        loginHistoryService.record(user.getId(), appId, profile.getId(), true, null, tokenContext);
        ipLogService.record("login", true, tokenContext);

        return buildTokenResponseWithSession(user, profile, tokenContext, authorization, access, additional);
    }

    /**
     * Finds the user by email (trying the lower-cased form, then the original) and, if that fails, by phone.
     *
     * @createdDate 2026-11-14
     * @updateDate 2026-12-12
     */
    private User resolveLoginUser(LoginRequest req, UUID appId) {
        Optional<User> userOpt = Optional.empty();
        if (req.getEmail() != null && !req.getEmail().isBlank()) {
            userOpt = userRepository.findByEmailAndAppId(req.getEmail().trim().toLowerCase(), appId);
            if (userOpt.isEmpty()) {
                userOpt = userRepository.findByEmailAndAppId(req.getEmail().trim(), appId);
            }
        }
        if (userOpt.isEmpty() && req.getPhone() != null && !req.getPhone().isBlank()) {
            userOpt = userRepository.findByMobileAndAppId(req.getPhone().trim(), appId);
        }
        return userOpt.orElseThrow(() -> new BadRequestException("Invalid email or password"));
    }

    /**
     * Exchanges a refresh token for a new access and refresh token pair, keeping the same session.
     *
     * Steps: read the user, app and profile from the token and check that they still match. Reject the token when
     * its session was revoked. Adopt legacy tokens that have no registered session into the device store. Issue
     * the new tokens with current rights. Invalid or expired tokens give BadRequestException.
     * Note: the result of jwtService.refreshTokensIfValid() is not used, so the tokens are signed twice.
     *
     * @createdDate 2026-11-14
     * @updateDate 2026-12-12
     */
    @Transactional
    public TokenResponse refreshToken(RefreshTokenRequest req, CoreContext context) {
        if (req == null || req.getRefreshToken() == null || req.getRefreshToken().isBlank()) {
            throw new BadRequestException("Refresh token is required");
        }
        try {
            CoreContext fromToken = jwtService.buildCoreContextFromToken(req.getRefreshToken());
            UUID userId = fromToken.getUserId();
            UUID appId = fromToken.getAppId() != null ? fromToken.getAppId() : context.getAppId();
            if (userId == null || appId == null) {
                throw new BadRequestException("Invalid refresh token");
            }
            User user = userRepository.findById(userId)
                .orElseThrow(() -> new BadRequestException("Invalid refresh token"));
            UUID profileId = fromToken.getProfileId();
            UserProfile profile;
            if (profileId != null) {
                profile = userProfileRepository.findById(profileId)
                    .orElseThrow(() -> new BadRequestException("Profile not found"));
                if (!userId.equals(profile.getUserId()) || !appId.equals(profile.getAppId())) {
                    throw new BadRequestException("Invalid refresh token");
                }
            } else {
                profile = resolveProfileForLogin(userId, appId, null, null);
            }

            ensureOrganizationForLogin(profile, appId);

            CoreContext tokenContext = CoreContext.builder()
                .appId(appId)
                .profileId(profile.getId())
                .orgId(profile.getOrganizationId())
                .userId(userId)
                .clientType(context.getClientType() != null ? context.getClientType() : fromToken.getClientType())
                .correlationId(context.getCorrelationId())
                .build();

            EffectiveAuthorization authorization = resolveAndRemember(profile.getId(), tokenContext);
            AccessSummary access = accessSummaryService.build(authorization, profile, null);

            String sessionId = jwtService.sessionIdFromToken(req.getRefreshToken());
            if (sessionId == null || sessionId.isBlank()) {
                sessionId = UUID.randomUUID().toString();
            }
            if (deviceSessionPort.find(sessionId).isPresent() && !deviceSessionPort.isActive(sessionId)) {
                throw new BadRequestException("Refresh token session revoked");
            }
            jwtService.refreshTokensIfValid(
                req.getRefreshToken(),
                user,
                tokenContext,
                Set.of(),
                Set.of()
            );

            if (!deviceSessionPort.isActive(sessionId)) {
                // Legacy refresh tokens (no registered session) — adopt into device store.
                String clientType = tokenContext.getClientType() != null
                        ? tokenContext.getClientType().name() : null;
                deviceSessionPort.register(
                        userId,
                        appId,
                        profile.getId(),
                        sessionId,
                        clientType,
                        null,
                        jwtService.refreshTokenTtl()
                );
            } else {
                deviceSessionPort.touch(sessionId);
            }

            String refreshToken = jwtService.generateRefreshToken(user, tokenContext, sessionId);
            String accessToken = jwtService.generateAccessToken(user, tokenContext, authorization, sessionId);

            Map<String, Object> additional = new HashMap<>();
            additional.put("orgCode", access.orgCode() != null ? access.orgCode() : "");
            additional.put("redirectTo", access.redirectTo() != null ? access.redirectTo() : "/dashboard");
            additional.put("sessionId", sessionId);

            return TokenResponse.builder()
                .userId(userId)
                .appId(appId)
                .profileId(profile.getId())
                .orgId(profile.getOrganizationId())
                .accessToken(accessToken)
                .refreshToken(refreshToken)
                .user(toUserDetails(user, profile))
                .access(access)
                .additionalInfo(additional)
                .build();
        } catch (JwtException ex) {
            throw new BadRequestException("Invalid or expired refresh token");
        }
    }

    /**
     * Signs the user out.
     * Current device: blacklists the access token's id until it would expire, and revokes that session.
     * allDevices = true: revokes every session of the user (the current token is still blacklisted).
     *
     * @createdDate 2026-11-14
     * @updateDate 2026-12-12
     */
    @Transactional
    public void logout(String accessToken, CoreContext context, boolean allDevices) {
        UUID userId = context.getUserId();
        String sessionId = null;
        try {
            sessionId = jwtService.sessionIdFromToken(accessToken);
            deviceSessionPort.blacklistAccess(sessionId, jwtService.remainingTtl(accessToken));
        } catch (Exception ex) {
            log.debug("[logout] could not parse access token for blacklist: {}", ex.getMessage());
        }
        if (allDevices && userId != null) {
            deviceSessionPort.revokeAllForUser(userId);
            log.info("[logout-all] userId={} correlationId={}", userId, context.getCorrelationId());
            return;
        }
        if (sessionId != null) {
            deviceSessionPort.revoke(sessionId);
        }
        log.info("[logout] userId={} sessionId={} correlationId={}", userId, sessionId, context.getCorrelationId());
    }

    /**
     * Lists the user's signed-in devices. The current device is marked with current = true, found from the
     * session id of the access token.
     *
     * @createdDate 2026-11-14
     * @updateDate 2026-12-12
     */
    public List<DeviceSessionResponse> listDeviceSessions(CoreContext context, String accessToken) {
        UUID userId = context.getUserId();
        if (userId == null) {
            throw new ForbiddenException("Authenticated user required");
        }
        String currentSid = null;
        try {
            currentSid = jwtService.sessionIdFromToken(accessToken);
        } catch (Exception ignored) {
            // ignore
        }
        String finalCurrent = currentSid;
        return deviceSessionPort.listForUser(userId).stream()
                .map(r -> toDeviceSessionResponse(r, finalCurrent))
                .collect(Collectors.toList());
    }

    /**
     * Revokes one device session. Only the owner of the session can do this, otherwise ForbiddenException.
     *
     * @createdDate 2026-11-14
     * @updateDate 2026-12-12
     */
    public void revokeDeviceSession(CoreContext context, String sessionId) {
        UUID userId = context.getUserId();
        if (userId == null) {
            throw new ForbiddenException("Authenticated user required");
        }
        DeviceSessionRecord record = deviceSessionPort.find(sessionId)
                .orElseThrow(() -> new ResourceNotFoundException("DeviceSession", "id", sessionId));
        if (!userId.equals(record.getUserId())) {
            throw new ForbiddenException("Cannot revoke another user's session");
        }
        deviceSessionPort.revoke(sessionId);
    }

    /**
     * Finishes a social sign-in (Google, Facebook, GitHub, LinkedIn) after the provider has confirmed the
     * identity. Finds the user by email, or creates one with a random password nobody knows. Marks the email
     * verified when the provider says so. Creates the profile if it does not exist.
     * NOTE: a profile created this way is approved at once (approvedBy is set to the profile itself), unlike a
     * normal sign-up which waits for approval.
     *
     * @createdDate 2026-11-14
     * @updateDate 2026-12-12
     */
    @Transactional
    public TokenResponse completeSocialLogin(
            UUID appId,
            String email,
            String firstName,
            String lastName,
            String avatarUrl,
            boolean emailVerified,
            String profileType,
            CoreContext context
    ) {
        if (appId == null) {
            throw new CoreException("VALIDATION_ERROR", "appId is required");
        }
        if (email == null || email.isBlank()) {
            throw new CoreException("VALIDATION_ERROR", "Email is required from the identity provider");
        }
        String normalizedEmail = email.trim().toLowerCase();

        User user = userRepository.findByEmailAndAppId(normalizedEmail, appId)
                .or(() -> userRepository.findByEmailAndAppId(email.trim(), appId))
                .orElse(null);

        if (user == null) {
            String fn = (firstName == null || firstName.isBlank()) ? "User" : firstName.trim();
            String ln = (lastName == null || lastName.isBlank()) ? "Social" : lastName.trim();
            user = User.builder()
                    .appId(appId)
                    .email(normalizedEmail)
                    .firstName(fn)
                    .lastName(ln)
                    .avatarUrl(avatarUrl)
                    .password(passwordEncoder.encode(UUID.randomUUID() + "!" + UUID.randomUUID()))
                    .isEmailVerified(emailVerified)
                    .emailVerificationDate(emailVerified ? Instant.now() : null)
                    .isMobileVerified(false)
                    .build();
            user.setIsApproved(false);
            CoreContext createCtx = CoreContext.builder()
                    .appId(appId)
                    .correlationId(context != null ? context.getCorrelationId() : null)
                    .clientType(context != null ? context.getClientType() : null)
                    .build();
            user = userService.create(user, createCtx);
        } else if (emailVerified && !Boolean.TRUE.equals(user.getIsEmailVerified())) {
            user.setIsEmailVerified(true);
            user.setEmailVerificationDate(Instant.now());
            if (avatarUrl != null && (user.getAvatarUrl() == null || user.getAvatarUrl().isBlank())) {
                user.setAvatarUrl(avatarUrl);
            }
            user = userRepository.save(user);
        }

        UserProfile profile = userProfileRepository.findByUserIdAndAppId(user.getId(), appId).orElse(null);
        if (profile == null) {
            profile = UserProfile.builder()
                    .userId(user.getId())
                    .appId(appId)
                    .profileSlug(resolveProfileSlug(profileType, context))
                    .tenancy(ProfileTenancyEnum.PERSONAL)
                    .registeredAt(Instant.now())
                    .registrationStatus(RegistrationStatusEnum.Created)
                    .build();
            CoreContext createCtx = CoreContext.builder()
                    .appId(appId)
                    .userId(user.getId())
                    .correlationId(context != null ? context.getCorrelationId() : null)
                    .build();
            profile = profileService.create(profile, createCtx);
            // approvedBy is always a profileId (same convention as catalog seed / admin approve).
            profile.setIsApproved(true);
            profile.setApprovedBy(profile.getId());
            profile.setApprovedAt(Instant.now());
            profile = userProfileRepository.save(profile);
        }

        CoreContext tokenContext = CoreContext.builder()
                .appId(appId)
                .profileId(profile.getId())
                .orgId(profile.getOrganizationId())
                .userId(user.getId())
                .clientType(context != null ? context.getClientType() : null)
                .correlationId(context != null ? context.getCorrelationId() : null)
                .build();

        EffectiveAuthorization authorization = resolveAndRemember(profile.getId(), tokenContext);
        AccessSummary access = null;
        try {
            access = accessSummaryService.build(authorization, profile, null);
        } catch (Exception ex) {
            log.warn("[completeSocialLogin] access summary failed (non-fatal): {}", ex.getMessage());
        }
        Map<String, Object> additional = new HashMap<>();
        additional.put("authMethod", "oauth");
        return buildTokenResponseWithSession(user, profile, tokenContext, authorization, access, additional);
    }

    /**
     * Creates the device session (new random session id) and signs the access and refresh tokens for it.
     * Every successful sign-in or refresh goes through here, so the token format is the same everywhere.
     *
     * @createdDate 2026-11-14
     * @updateDate 2026-12-12
     */
    private TokenResponse buildTokenResponseWithSession(
            User user,
            UserProfile profile,
            CoreContext tokenContext,
            EffectiveAuthorization authorization,
            AccessSummary access,
            Map<String, Object> additional
    ) {
        String sessionId = UUID.randomUUID().toString();
        String clientType = tokenContext.getClientType() != null ? tokenContext.getClientType().name() : null;
        deviceSessionPort.register(
                user.getId(),
                tokenContext.getAppId(),
                profile.getId(),
                sessionId,
                clientType,
                null,
                jwtService.refreshTokenTtl()
        );
        String accessToken = jwtService.generateAccessToken(user, tokenContext, authorization, sessionId);
        String refreshToken = jwtService.generateRefreshToken(user, tokenContext, sessionId);
        Map<String, Object> info = additional != null ? new HashMap<>(additional) : new HashMap<>();
        info.put("sessionId", sessionId);
        return TokenResponse.builder()
                .userId(user.getId())
                .appId(tokenContext.getAppId())
                .profileId(profile.getId())
                .orgId(profile.getOrganizationId())
                .accessToken(accessToken)
                .refreshToken(refreshToken)
                .user(toUserDetails(user, profile))
                .access(access)
                .additionalInfo(info)
                .build();
    }

    private static DeviceSessionResponse toDeviceSessionResponse(DeviceSessionRecord r, String currentSid) {
        return DeviceSessionResponse.builder()
                .sessionId(r.getSessionId())
                .appId(r.getAppId())
                .profileId(r.getProfileId())
                .clientType(r.getClientType())
                .label(r.getLabel())
                .createdAt(r.getCreatedAt())
                .lastSeenAt(r.getLastSeenAt())
                .current(currentSid != null && currentSid.equals(r.getSessionId()))
                .build();
    }

    /**
     * Adds an existing user to another app: creates a profile for that app (with optional organisation, user
     * type and default role) and returns a session for it. The email in the request must match the user record.
     * Fails with CONFLICT when that profile slug already exists for the user in the app.
     *
     * @createdDate 2026-11-14
     * @updateDate 2026-12-12
     */
    @Transactional
    public TokenResponse enrollToApp(EnrollRequest req, CoreContext context) {
        App targetApp = appRepository.findByCode(req.getAppKey())
            .orElseThrow(() -> new ResourceNotFoundException("App", "code", req.getAppKey()));
        UUID targetAppId = targetApp.getId();

        UUID userId = req.getUserId() != null ? req.getUserId() : context.getUserId();
        if (userId == null) {
            throw new CoreException("VALIDATION_ERROR", "userId required (body or authenticated context)");
        }

        User user = userRepository.findById(userId)
            .orElseThrow(() -> new ResourceNotFoundException("User", "id", userId.toString()));
        if (req.getEmail() == null || !req.getEmail().equalsIgnoreCase(user.getEmail())) {
            throw new BadRequestException("Email does not match user record");
        }

        UUID orgId = req.getOrgId();
        if (orgId != null) {
            organizationRepository.findById(orgId)
                .orElseThrow(() -> new ResourceNotFoundException("Organization", "id", orgId.toString()));
        }

        String slug = req.getProfileSlug();
        if (slug == null || slug.isBlank()) {
            slug = ProfileSlugHelper.defaultSlug(orgId, req.getRoleKey());
        }

        if (userProfileRepository.findByUserIdAndAppIdAndProfileSlugAndIsActiveTrue(userId, targetAppId, slug).isPresent()) {
            throw new CoreException("CONFLICT", "Profile already exists: " + slug);
        }

        UUID userTypeId = null;
        if (req.getUserTypeCode() != null && !req.getUserTypeCode().isBlank()) {
            userTypeId = userTypeRepository.findByCode(req.getUserTypeCode()).map(UserType::getId).orElse(null);
        }

        UserProfile profile = UserProfile.builder()
            .userId(userId)
            .appId(targetAppId)
            .profileSlug(slug)
            .profileName(req.getProfileName())
            .organizationId(orgId)
            .tenancy(orgId != null ? ProfileTenancyEnum.ORGANIZATION : ProfileTenancyEnum.PERSONAL)
            .primaryUserTypeId(userTypeId)
            .registrationStatus(RegistrationStatusEnum.Created)
            .registeredAt(Instant.now())
            .build();
        IdGenerator.assignIfAbsent(profile);
        profile = userProfileRepository.save(profile);
        final UUID enrolledProfileId = profile.getId();

        if (req.getRoleKey() != null && !req.getRoleKey().isBlank()) {
            roleRepository.findFirstByAppIdAndCodeAndOrganizationIdIsNull(targetAppId, req.getRoleKey()).ifPresent(role -> {
                ProfileRole pr = ProfileRole.builder()
                    .profileId(enrolledProfileId)
                    .roleId(role.getId())
                    .grantedAt(Instant.now())
                    .build();
                IdGenerator.assignIfAbsent(pr);
                profileRoleRepository.save(pr);
            });
        }

        if (orgId != null) {
            linkUserToOrganization(userId, orgId);
        }

        return issueTokenResponse(user, profile, context);
    }

    /**
     * List active profiles for a user in the app from {@code x-app-id} (or optional override).
     */
    public List<UserProfile> listProfilesForUser(UUID userId, UUID appId) {
        if (userId == null || appId == null) {
            throw new CoreException("VALIDATION_ERROR", "userId and appId required");
        }
        return userProfileRepository.findByUserIdAndAppIdAndIsActiveTrueOrderByCreatedAtDesc(userId, appId);
    }

    /**
     * Chooses the profile for a sign-in: by profileId (must belong to this user and app and be active), by
     * slug, or the user's only active profile in the app. Errors when there is none or several.
     *
     * @createdDate 2026-11-14
     * @updateDate 2026-12-12
     */
    private UserProfile resolveProfileForLogin(UUID userId, UUID appId, UUID profileId, String profileSlug) {
        if (profileId != null) {
            UserProfile profile = userProfileRepository.findById(profileId)
                .orElseThrow(() -> new BadRequestException("Profile not found"));
            if (!userId.equals(profile.getUserId()) || !appId.equals(profile.getAppId())) {
                throw new ForbiddenException("Profile does not match user or app");
            }
            if (Boolean.FALSE.equals(profile.getIsActive())) {
                throw new BadRequestException("Profile is inactive");
            }
            return profile;
        }
        if (profileSlug != null && !profileSlug.isBlank()) {
            return userProfileRepository.findByUserIdAndAppIdAndProfileSlugAndIsActiveTrue(userId, appId, profileSlug)
                .orElseThrow(() -> new BadRequestException("No profile for slug: " + profileSlug));
        }
        List<UserProfile> profiles = userProfileRepository.findByUserIdAndAppIdAndIsActiveTrueOrderByCreatedAtDesc(userId, appId);
        if (profiles.isEmpty()) {
            throw new BadRequestException("No profile found for this application — use POST /core/api/enroll");
        }
        if (profiles.size() > 1) {
            throw new BadRequestException(
                "Multiple profiles in this app; pass profileSlug or profileId on login");
        }
        return profiles.get(0);
    }

    /**
     * Links a user to an organisation if the link does not exist yet.
     * PERFORMANCE: it loads every organisation-user row and filters in memory. Use an exists query, as
     * ensureOrganizationForLogin does, once the table grows.
     *
     * @createdDate 2026-11-14
     * @updateDate 2026-12-12
     */
    private void linkUserToOrganization(UUID userId, UUID orgId) {
        boolean linked = organizationUserRepository.findAll().stream()
            .anyMatch(ou -> userId.equals(ou.getUserId()) && orgId.equals(ou.getOrgId()));
        if (!linked) {
            OrganizationUser ou = OrganizationUser.builder().userId(userId).orgId(orgId).build();
            IdGenerator.assignIfAbsent(ou);
            organizationUserRepository.save(ou);
        }
    }

    /**
     * Resolves the caller's rights for the profile and stores them in the authorization cache, so the next
     * request can use them without another lookup.
     *
     * @createdDate 2026-11-14
     * @updateDate 2026-12-12
     */
    private EffectiveAuthorization resolveAndRemember(UUID profileId, CoreContext tokenContext) {
        EffectiveAuthorization authorization = authorizationResolverService.resolveForProfile(profileId, tokenContext);
        profileAuthzCacheService.remember(authorization);
        return authorization;
    }

    private TokenResponse issueTokenResponse(User user, UserProfile profile, CoreContext context) {
        CoreContext tokenContext = CoreContext.builder()
            .appId(profile.getAppId())
            .profileId(profile.getId())
            .orgId(profile.getOrganizationId())
            .userId(user.getId())
            .clientType(context.getClientType())
            .correlationId(context.getCorrelationId())
            .language(context.getLanguage())
            .build();

        EffectiveAuthorization authorization = resolveAndRemember(profile.getId(), tokenContext);
        AccessSummary access = accessSummaryService.build(authorization, profile, null);

        Map<String, Object> additional = new HashMap<>();
        additional.put("orgCode", access != null ? access.orgCode() : null);
        additional.put("redirectTo", access != null ? access.redirectTo() : "/dashboard");
        additional.put("profileSlug", profile.getProfileSlug());

        return buildTokenResponseWithSession(user, profile, tokenContext, authorization, access, additional);
    }

    /**
     * Not implemented. Always throws BadRequestException, so no organisation can be created through this
     * service yet.
     *
     * @createdDate 2026-11-14
     * @updateDate 2026-12-12
     */
    public Object createOrganization(Object req) {
        throw new BadRequestException("Not yet implemented");
    }

    /**
     * Not implemented. Always throws BadRequestException.
     *
     * @createdDate 2026-11-14
     * @updateDate 2026-12-12
     */
    public Object inviteToOrg(UUID orgId, Object req) {
        throw new BadRequestException("Not yet implemented");
    }

    @Transactional
    public boolean confirmEmail(UUID userId, String code, CoreContext context) {
        return userService.validateEmailCode(userId, code, context);
    }

    @Transactional
    public boolean confirmSms(UUID userId, String code, CoreContext context) {
        return userService.validateMobileCode(userId, code, context);
    }

    @Transactional
    public String forgotPassword(String emailOrMobile, CoreContext context) {
        UUID appId = context.getAppId();
        if (appId == null) throw new CoreException("VALIDATION_ERROR", "Header x-app-id required");
        return userService.initiatePasswordReset(emailOrMobile, appId, context);
    }

    @Transactional
    public boolean resetPassword(String token, String newPassword, CoreContext context) {
        return userService.resetPassword(token, newPassword, context);
    }

    @Transactional
    public boolean forgotUsername(String emailOrMobile, CoreContext context) {
        UUID appId = context.getAppId();
        if (appId == null) throw new CoreException("VALIDATION_ERROR", "Header x-app-id required");
        return userService.sendUsernameReminder(emailOrMobile, appId, context);
    }

    @Transactional
    public boolean changePassword(UUID userId, String oldPassword, String newPassword, CoreContext context) {
        return userService.changePassword(userId, oldPassword, newPassword, context);
    }

    /**
     * Gives a new profile its default role: WORKER, or EMPLOYER for BUSINESS. Logs a warning and carries on
     * when the role does not exist for the app.
     *
     * @createdDate 2026-11-14
     * @updateDate 2026-12-12
     */
    /**
     * For apps listed in ayanlab.subscription.personal-org-apps, a new user gets a personal organisation on
     * sign-up. The user becomes its ORG_ADMIN and the organisation starts its trial on this app. Other apps keep
     * the shared DEMO_ORG behaviour at login.
     */
    private UserProfile attachPersonalOrganizationForSignup(User user, UserProfile profile, UUID appId) {
        String appKey = appRepository.findById(appId).map(App::getCode).orElse(null);
        if (appKey == null || profile.getOrganizationId() != null
                || !subscriptionProperties.personalOrgApps().contains(appKey.toLowerCase())) {
            return profile;
        }
        String name = ((user.getFirstName() == null ? "" : user.getFirstName()) + " "
                + (user.getLastName() == null ? "" : user.getLastName())).trim();
        name = (name.isEmpty() ? "My" : name) + " workspace";
        String code = "PERSONAL-" + user.getId().toString().substring(0, 8).toUpperCase();
        onboarding.createOrganization(user.getId(), appId, name, code, null);
        attachRoleToProfile(profile.getId(), appId, SubscriptionProperties.PERSONAL_ORG_ADMIN_ROLE);
        return userProfileRepository.findById(profile.getId()).orElse(profile);
    }

    private void attachRoleToProfile(UUID profileId, UUID appId, String roleCode) {
        roleRepository.findFirstByAppIdAndCodeAndOrganizationIdIsNull(appId, roleCode).ifPresentOrElse(role -> {
            ProfileRole pr = ProfileRole.builder()
                    .profileId(profileId)
                    .roleId(role.getId())
                    .grantedAt(Instant.now())
                    .build();
            IdGenerator.assignIfAbsent(pr);
            profileRoleRepository.save(pr);
        }, () -> log.warn("[register] role {} not found for appId={}", roleCode, appId));
    }

    private void attachDefaultRoleForSignup(UUID profileId, UUID appId, String profileType) {
        if (profileId == null || appId == null) return;
        String roleCode = "WORKER";
        if (profileType != null && "BUSINESS".equalsIgnoreCase(profileType.trim())) {
            roleCode = "EMPLOYER";
        }
        final String code = roleCode;
        roleRepository.findFirstByAppIdAndCodeAndOrganizationIdIsNull(appId, code).ifPresentOrElse(role -> {
            ProfileRole pr = ProfileRole.builder()
                    .profileId(profileId)
                    .roleId(role.getId())
                    .grantedAt(Instant.now())
                    .build();
            IdGenerator.assignIfAbsent(pr);
            profileRoleRepository.save(pr);
            log.info("[register] attached default role={} profileId={}", code, profileId);
        }, () -> log.warn("[register] default role {} not found for appId={}", code, appId));
    }

    /**
     * Marks the signed-in user's email or mobile as verified, after an OTP was checked successfully.
     * Note: the mobile verification date is stored as epoch seconds, while the email date is stored as an Instant.
     * Check that this is intended.
     *
     * @createdDate 2026-11-14
     * @updateDate 2026-12-12
     */
    @Transactional
    public boolean completeChannelVerification(String channel, CoreContext context) {
        if (context == null || context.getUserId() == null) {
            throw new BadRequestException("Authenticated user required");
        }
        User user = userRepository.findById(context.getUserId())
                .orElseThrow(() -> new ResourceNotFoundException("User", "id", context.getUserId().toString()));
        String ch = channel == null ? "" : channel.trim().toLowerCase();
        if ("email".equals(ch)) {
            user.setIsEmailVerified(true);
            user.setEmailVerificationDate(Instant.now());
            userRepository.save(user);
            return true;
        }
        if ("sms".equals(ch) || "mobile".equals(ch) || "phone".equals(ch)) {
            user.setIsMobileVerified(true);
            user.setMobileVerificationDate(Instant.now().getEpochSecond());
            userRepository.save(user);
            return true;
        }
        throw new BadRequestException("channel must be email or sms");
    }

    private UserDetails toUserDetails(User user, UserProfile profile) {
        return UserDetails.builder()
            .id(user.getId())
            .email(user.getEmail())
            .firstName(user.getFirstName())
            .lastName(user.getLastName())
            .mobile(user.getMobile())
            .organizationId(profile.getOrganizationId())
            .registrationStatus(profile.getRegistrationStatus() != null ? profile.getRegistrationStatus().name() : null)
            .approvalStatus(Boolean.TRUE.equals(profile.getIsApproved()))
            .approvedAt(profile.getApprovedAt())
            .build();
    }

    /**
     * Org-scoped property-mgmt APIs require JWT {@code oid}. For local/dev profiles that never completed
     * org join, attach {@code DEMO_ORG} so CRUD pages work after login.
     */
    private UUID resolveAppIdForLogin(LoginRequest req, CoreContext context) {
        if (StringUtils.hasText(req.getAppKey())) {
            return appRepository.findByCode(req.getAppKey().trim())
                .map(App::getId)
                .orElseThrow(() -> new ResourceNotFoundException("App", "code", req.getAppKey()));
        }
        UUID appId = context.getAppId();
        if (appId == null) {
            throw new CoreException("VALIDATION_ERROR", "App context is required (X-App-Id or appKey)");
        }
        appRepository.findById(appId)
            .orElseThrow(() -> new ResourceNotFoundException("App", "id", appId.toString()));
        return appId;
    }

    /**
     * If the profile has no organisation, attaches it to the organisation with code DEMO_ORG and adds the
     * organisation link. Logs a warning when DEMO_ORG does not exist.
     * SECURITY NOTE: this runs on every login in every environment. It exists so that local demos work, but it
     * gives users with no organisation access to the demo organisation. It should be limited to development.
     *
     * @createdDate 2026-11-14
     * @updateDate 2026-12-12
     */
    private void ensureOrganizationForLogin(UserProfile profile, UUID appId) {
        if (profile.getOrganizationId() != null) {
            return;
        }
        Optional<Organization> demoOrg = organizationRepository.findFirstByCode("DEMO_ORG");
        if (demoOrg.isEmpty()) {
            log.warn("[login] profile {} has no organizationId and DEMO_ORG is missing", profile.getId());
            return;
        }
        UUID orgId = demoOrg.get().getId();
        profile.setOrganizationId(orgId);
        userProfileRepository.save(profile);
        if (!organizationUserRepository.existsByUserIdAndOrgId(profile.getUserId(), orgId)) {
            OrganizationUser ou = OrganizationUser.builder()
                    .userId(profile.getUserId())
                    .orgId(orgId)
                    .build();
            IdGenerator.assignIfAbsent(ou);
            ou.markNew();
            organizationUserRepository.save(ou);
        }
        log.info("[login] Attached profile {} to DEMO_ORG for org-scoped API access", profile.getId());
    }
}
