package com.ayanlab.core.service.impl;

import com.ayanlab.core.dto.CoreContext;
import com.ayanlab.core.dto.request.BankAccountCreateRequest;
import com.ayanlab.core.dto.request.BankAccountUpdateRequest;
import com.ayanlab.core.enums.ActionEnum;
import com.ayanlab.core.enums.BankAccountTypeEnum;
import com.ayanlab.core.entity.BankAccount;
import com.ayanlab.core.exception.CoreException;
import com.ayanlab.core.repository.BankAccountRepository;
import com.ayanlab.core.service.IBankAccountService;
import com.ayanlab.core.util.PaymentInstrumentMasking;
import com.ayanlab.core.util.ProfileScopeSupport;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.util.StringUtils;

import java.util.List;
import java.util.UUID;

import static com.ayanlab.core.mapping.BaseMapper.map;

/**
 * Service for bank accounts of profiles (checked against the profile's app).
 * Business logic for bank accounts of profiles (checked against the profile's app): create, update, delete (soft and hard), set active, and find or list. Controllers call this class, and it calls the repository for the data. Validation errors use CoreException.
 *
 * @createdDate 2026-11-16
 * @updateDate 2026-12-10
 */
@Service
@RequiredArgsConstructor
public class BankAccountService implements IBankAccountService {

    private final BankAccountRepository bankAccountRepository;

    @Override
    @Transactional
    public BankAccount createFromRequest(BankAccountCreateRequest request, CoreContext context) {
        if (!PaymentInstrumentMasking.validRoutingNumber(request.routingNumber())) {
            throw new CoreException("INVALID_ARGUMENT", "Routing number must be a valid 9-digit ABA number");
        }
        if (!PaymentInstrumentMasking.validAccountNumber(request.accountNumber())) {
            throw new CoreException("INVALID_ARGUMENT", "Account number must be 4–17 digits");
        }

        BankAccount item = BankAccount.builder()
            .bankName(request.bankName().trim())
            .accountName(request.accountName().trim())
            .accountType(request.accountType() != null ? request.accountType() : BankAccountTypeEnum.CHECKING)
            .nickname(StringUtils.hasText(request.nickname()) ? request.nickname().trim() : null)
            .currency(StringUtils.hasText(request.currency()) ? request.currency().trim().toUpperCase() : "USD")
            .isDefault(Boolean.TRUE.equals(request.isDefault()))
            .routingNumberMasked(PaymentInstrumentMasking.maskLast4(request.routingNumber(), 5))
            .accountNumberMasked(PaymentInstrumentMasking.maskLast4(request.accountNumber(), 4))
            .tokenRef(PaymentInstrumentMasking.mockBankToken())
            .balanceCents(0L)
            .build();
        item.setProfileId(request.profileId());
        return create(item, context);
    }

    @Override
    @Transactional
    public BankAccount updateFromRequest(UUID id, BankAccountUpdateRequest request, CoreContext context) {
        BankAccount current = findById(id, context);
        if (current == null) {
            throw new CoreException("NOT_FOUND", "Bank account not found");
        }
        if (StringUtils.hasText(request.bankName())) {
            current.setBankName(request.bankName().trim());
        }
        if (StringUtils.hasText(request.accountName())) {
            current.setAccountName(request.accountName().trim());
        }
        if (request.accountType() != null) {
            current.setAccountType(request.accountType());
        }
        if (request.nickname() != null) {
            current.setNickname(StringUtils.hasText(request.nickname()) ? request.nickname().trim() : null);
        }
        if (StringUtils.hasText(request.currency())) {
            current.setCurrency(request.currency().trim().toUpperCase());
        }
        if (request.isDefault() != null) {
            current.setIsDefault(request.isDefault());
        }
        return update(current, context);
    }

    @Override
    @Transactional
    public BankAccount create(BankAccount item, CoreContext context) {
        if (item.getAppId() == null) {
            item.setAppId(context.getAppId());
        }
        item.setProfileId(ProfileScopeSupport.resolveProfileId(item.getProfileId(), context));
        ProfileScopeSupport.assertAppScope(item.getAppId(), context);
        item = map(item, context.getUserId(), ActionEnum.CREATE);
        return bankAccountRepository.save(item);
    }

    @Override
    @Transactional
    public BankAccount update(BankAccount item, CoreContext context) {
        if (item.getId() == null) {
            throw new CoreException("INVALID_ARGUMENT", "BankAccount id required");
        }
        BankAccount current = bankAccountRepository.findById(item.getId())
            .orElseThrow(() -> new CoreException("NOT_FOUND", "Bank account not found"));
        ProfileScopeSupport.assertProfileScope(current.getProfileId(), context);
        ProfileScopeSupport.assertAppScope(current.getAppId(), context);
        if (item.getAppId() == null) {
            item.setAppId(current.getAppId());
        }
        if (item.getProfileId() == null) {
            item.setProfileId(current.getProfileId());
        }
        item = map(item, context.getUserId(), ActionEnum.UPDATE);
        return bankAccountRepository.save(item);
    }

    @Override
    @Transactional
    public void delete(BankAccount item, CoreContext context) {
        item.setIsActive(false);
        bankAccountRepository.save(map(item, context.getUserId(), ActionEnum.DELETE));
    }

    @Override
    @Transactional
    public void deleteById(UUID id, CoreContext context) {
        BankAccount row = findById(id, context);
        if (row != null) {
            delete(row, context);
        }
    }

    @Override
    public BankAccount findById(UUID id, CoreContext context) {
        BankAccount row = bankAccountRepository.findById(id).orElse(null);
        if (row != null) {
            ProfileScopeSupport.assertProfileScope(row.getProfileId(), context);
            ProfileScopeSupport.assertAppScope(row.getAppId(), context);
        }
        return row;
    }

    @Override
    public List<BankAccount> listByProfile(UUID profileId, UUID appId, CoreContext context) {
        UUID pid = profileId != null ? profileId : ProfileScopeSupport.requireProfileId(context);
        UUID aid = appId != null ? appId : context.getAppId();
        if (aid != null) {
            return bankAccountRepository.findByProfileIdAndAppIdAndIsActiveTrueOrderByCreatedAtDesc(pid, aid);
        }
        return bankAccountRepository.findByProfileIdAndIsActiveTrueOrderByCreatedAtDesc(pid);
    }

    @Override
    @Transactional
    public void hardDeleteById(UUID id, CoreContext context) {
        BankAccount found = findById(id, context);
        if (found != null) {
            bankAccountRepository.delete(found);
        }
    }

    @Override
    @Transactional
    public BankAccount setActive(UUID id, boolean active, CoreContext context) {
        BankAccount found = findById(id, context);
        if (found == null) {
            throw new CoreException("NOT_FOUND", "BankAccount not found");
        }
        found.setIsActive(active);
        found = map(found, context.getUserId(), ActionEnum.UPDATE);
        found.setIsActive(active);
        return bankAccountRepository.save(found);
    }
}
