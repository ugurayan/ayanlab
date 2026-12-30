package com.ayanlab.core.service;

import com.ayanlab.core.dto.CoreContext;
import com.ayanlab.core.dto.response.PagedResponse;
import com.ayanlab.core.entity.User;
import org.springframework.data.domain.Pageable;

import java.util.List;
import java.util.Optional;
import java.util.UUID;

/**
 * Contract (interface) for User operations. Controllers depend on this interface, not on the class, so the implementation can change without touching the controller. The method list is the operations other code may call. See the implementation class for the rules.
 *
 * @createdDate 2026-05-14
 * @updateDate 2026-11-25
 */
public interface IUserService extends IBaseService<User> {
    Optional<User> findByEmailAndAppId(String email, UUID appId);

    List<User> findAllByAppId(UUID appId, Pageable pageable);

    PagedResponse<User> findAll(int page, int size, UUID appId, CoreContext context);

    Optional<User> findByMobileAndAppId(String mobile, UUID appId);

    // Verification & password management
    User generateEmailVerificationCode(UUID userId, CoreContext context);
    boolean validateEmailCode(UUID userId, String code, CoreContext context);

    User generateMobileVerificationCode(UUID userId, CoreContext context);
    boolean validateMobileCode(UUID userId, String code, CoreContext context);

    String initiatePasswordReset(String emailOrMobile, UUID appId, CoreContext context);
    boolean resetPassword(String token, String newPassword, CoreContext context);

    boolean sendUsernameReminder(String emailOrMobile, UUID appId, CoreContext context);

    boolean changePassword(UUID userId, String oldPassword, String newPassword, CoreContext context);

    User setActive(UUID userId, boolean active, CoreContext context);
}
