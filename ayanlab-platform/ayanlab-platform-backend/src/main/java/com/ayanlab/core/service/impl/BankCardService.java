package com.ayanlab.core.service.impl;

import com.ayanlab.core.dto.CoreContext;
import com.ayanlab.core.dto.request.BankCardCreateRequest;
import com.ayanlab.core.dto.request.BankCardUpdateRequest;
import com.ayanlab.core.enums.ActionEnum;
import com.ayanlab.core.entity.BankCard;
import com.ayanlab.core.exception.CoreException;
import com.ayanlab.core.repository.BankCardRepository;
import com.ayanlab.core.service.IBankCardService;
import com.ayanlab.core.util.PaymentInstrumentMasking;
import com.ayanlab.core.util.ProfileScopeSupport;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.util.StringUtils;

import java.time.YearMonth;
import java.util.List;
import java.util.UUID;

import static com.ayanlab.core.mapping.BaseMapper.map;

/**
 * Service for payment cards of profiles (checked against the profile's app).
 * Business logic for payment cards of profiles (checked against the profile's app): create, update, delete (soft and hard), set active, and find or list. Controllers call this class, and it calls the repository for the data. Validation errors use CoreException.
 *
 * @createdDate 2026-11-16
 * @updateDate 2026-12-10
 */
@Service
@RequiredArgsConstructor
public class BankCardService implements IBankCardService {

    private final BankCardRepository bankCardRepository;

    @Override
    @Transactional
    public BankCard createFromRequest(BankCardCreateRequest request, CoreContext context) {
        // CVV may be present on the wire; validate then discard — never map to entity.
        if (!PaymentInstrumentMasking.validCvv(request.cvv())) {
            throw new CoreException("INVALID_ARGUMENT", "CVV must be 3 or 4 digits when provided");
        }
        if (!PaymentInstrumentMasking.luhnValid(request.cardNumber())) {
            throw new CoreException("INVALID_ARGUMENT", "Card number failed validation");
        }
        int year = request.expiryYear();
        if (year < 100) {
            year += 2000;
        }
        YearMonth expiry = YearMonth.of(year, request.expiryMonth());
        if (expiry.isBefore(YearMonth.now())) {
            throw new CoreException("INVALID_ARGUMENT", "Card is expired");
        }

        BankCard item = BankCard.builder()
            .cardholderName(request.cardholderName().trim())
            .brand(PaymentInstrumentMasking.detectBrand(request.cardNumber()))
            .lastFour(PaymentInstrumentMasking.lastFour(request.cardNumber()))
            .expiryMonth(request.expiryMonth())
            .expiryYear(year)
            .tokenRef(PaymentInstrumentMasking.mockCardToken())
            .isDefault(Boolean.TRUE.equals(request.isDefault()))
            .build();
        item.setProfileId(request.profileId());
        return create(item, context);
    }

    @Override
    @Transactional
    public BankCard updateFromRequest(UUID id, BankCardUpdateRequest request, CoreContext context) {
        BankCard current = findById(id, context);
        if (current == null) {
            throw new CoreException("NOT_FOUND", "Bank card not found");
        }
        if (StringUtils.hasText(request.cardholderName())) {
            current.setCardholderName(request.cardholderName().trim());
        }
        if (request.expiryMonth() != null) {
            current.setExpiryMonth(request.expiryMonth());
        }
        if (request.expiryYear() != null) {
            int year = request.expiryYear();
            if (year < 100) {
                year += 2000;
            }
            current.setExpiryYear(year);
        }
        if (current.getExpiryMonth() != null && current.getExpiryYear() != null) {
            YearMonth expiry = YearMonth.of(current.getExpiryYear(), current.getExpiryMonth());
            if (expiry.isBefore(YearMonth.now())) {
                throw new CoreException("INVALID_ARGUMENT", "Card is expired");
            }
        }
        if (request.isDefault() != null) {
            current.setIsDefault(request.isDefault());
        }
        return update(current, context);
    }

    @Override
    @Transactional
    public BankCard create(BankCard item, CoreContext context) {
        if (item.getAppId() == null) {
            item.setAppId(context.getAppId());
        }
        item.setProfileId(ProfileScopeSupport.resolveProfileId(item.getProfileId(), context));
        ProfileScopeSupport.assertAppScope(item.getAppId(), context);
        item = map(item, context.getUserId(), ActionEnum.CREATE);
        return bankCardRepository.save(item);
    }

    @Override
    @Transactional
    public BankCard update(BankCard item, CoreContext context) {
        if (item.getId() == null) {
            throw new CoreException("INVALID_ARGUMENT", "BankCard id required");
        }
        BankCard current = bankCardRepository.findById(item.getId())
            .orElseThrow(() -> new CoreException("NOT_FOUND", "Bank card not found"));
        ProfileScopeSupport.assertProfileScope(current.getProfileId(), context);
        ProfileScopeSupport.assertAppScope(current.getAppId(), context);
        if (item.getAppId() == null) {
            item.setAppId(current.getAppId());
        }
        if (item.getProfileId() == null) {
            item.setProfileId(current.getProfileId());
        }
        item = map(item, context.getUserId(), ActionEnum.UPDATE);
        return bankCardRepository.save(item);
    }

    @Override
    @Transactional
    public void delete(BankCard item, CoreContext context) {
        item.setIsActive(false);
        bankCardRepository.save(map(item, context.getUserId(), ActionEnum.DELETE));
    }

    @Override
    @Transactional
    public void deleteById(UUID id, CoreContext context) {
        BankCard row = findById(id, context);
        if (row != null) {
            delete(row, context);
        }
    }

    @Override
    public BankCard findById(UUID id, CoreContext context) {
        BankCard row = bankCardRepository.findById(id).orElse(null);
        if (row != null) {
            ProfileScopeSupport.assertProfileScope(row.getProfileId(), context);
            ProfileScopeSupport.assertAppScope(row.getAppId(), context);
        }
        return row;
    }

    @Override
    public List<BankCard> listByProfile(UUID profileId, UUID appId, CoreContext context) {
        UUID pid = profileId != null ? profileId : ProfileScopeSupport.requireProfileId(context);
        UUID aid = appId != null ? appId : context.getAppId();
        if (aid != null) {
            return bankCardRepository.findByProfileIdAndAppIdAndIsActiveTrueOrderByCreatedAtDesc(pid, aid);
        }
        return bankCardRepository.findByProfileIdAndIsActiveTrueOrderByCreatedAtDesc(pid);
    }

    @Override
    @Transactional
    public void hardDeleteById(UUID id, CoreContext context) {
        BankCard found = findById(id, context);
        if (found != null) {
            bankCardRepository.delete(found);
        }
    }

    @Override
    @Transactional
    public BankCard setActive(UUID id, boolean active, CoreContext context) {
        BankCard found = findById(id, context);
        if (found == null) {
            throw new CoreException("NOT_FOUND", "BankCard not found");
        }
        found.setIsActive(active);
        found = map(found, context.getUserId(), ActionEnum.UPDATE);
        found.setIsActive(active);
        return bankCardRepository.save(found);
    }
}
