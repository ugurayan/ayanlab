package com.ayanlab.core.service.impl;

import com.ayanlab.core.dto.CoreContext;
import com.ayanlab.core.enums.ActionEnum;
import com.ayanlab.core.entity.SubscriptionPlan;
import com.ayanlab.core.entity.SubscriptionPlanFeature;
import com.ayanlab.core.exception.CoreException;
import com.ayanlab.core.repository.SubscriptionPlanFeatureRepository;
import com.ayanlab.core.repository.SubscriptionPlanRepository;
import com.ayanlab.core.service.ISubscriptionPlanFeatureService;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;
import java.util.UUID;

import static com.ayanlab.core.mapping.BaseMapper.map;

/**
 * Service for features of subscription plans.
 * Business logic for features of subscription plans: create, update, delete (soft and hard), set active, and find or list. Controllers call this class, and it calls the repository for the data. Validation errors use CoreException.
 * Access: this class does no app-scope or admin check. Access depends on the controller's permission annotation, and the controller has none for this area (see its security note).
 *
 * @createdDate 2026-11-14
 * @updateDate 2026-12-12
 */
@Service
@RequiredArgsConstructor
public class SubscriptionPlanFeatureService implements ISubscriptionPlanFeatureService {

    private final SubscriptionPlanFeatureRepository featureRepository;
    private final SubscriptionPlanRepository planRepository;

    @Override
    @Transactional
    public SubscriptionPlanFeature create(SubscriptionPlanFeature item, CoreContext context) {
        assertPlanAccessible(item.getSubscriptionPlanId(), context);
        item = map(item, context.getUserId(), ActionEnum.CREATE);
        return featureRepository.save(item);
    }

    @Override
    @Transactional
    public SubscriptionPlanFeature update(SubscriptionPlanFeature item, CoreContext context) {
        if (item.getId() == null) {
            throw new CoreException("INVALID_ARGUMENT", "SubscriptionPlanFeature id required");
        }
        SubscriptionPlanFeature current = featureRepository.findById(item.getId())
            .orElseThrow(() -> new CoreException("NOT_FOUND", "Plan feature not found"));
        assertPlanAccessible(current.getSubscriptionPlanId(), context);
        if (item.getSubscriptionPlanId() == null) {
            item.setSubscriptionPlanId(current.getSubscriptionPlanId());
        }
        item = map(item, context.getUserId(), ActionEnum.UPDATE);
        return featureRepository.save(item);
    }

    @Override
    @Transactional
    public void delete(SubscriptionPlanFeature item, CoreContext context) {
        item.setIsActive(false);
        item = map(item, context.getUserId(), ActionEnum.DELETE);
        featureRepository.save(item);
    }

    @Override
    @Transactional
    public void deleteById(UUID id, CoreContext context) {
        SubscriptionPlanFeature feature = findById(id, context);
        if (feature != null) {
            delete(feature, context);
        }
    }

    @Override
    public SubscriptionPlanFeature findById(UUID id, CoreContext context) {
        SubscriptionPlanFeature feature = featureRepository.findById(id).orElse(null);
        if (feature == null) {
            return null;
        }
        assertPlanAccessible(feature.getSubscriptionPlanId(), context);
        return feature;
    }

    @Override
    @Transactional(readOnly = true)
    public List<SubscriptionPlanFeature> listByPlan(UUID subscriptionPlanId) {
        return featureRepository.findBySubscriptionPlanIdAndIsActiveTrueOrderBySortOrderAscTitleAsc(subscriptionPlanId);
    }

    private void assertPlanAccessible(UUID planId, CoreContext context) {
        SubscriptionPlan plan = planRepository.findById(planId)
            .orElseThrow(() -> new CoreException("NOT_FOUND", "Subscription plan not found"));
        if (!com.ayanlab.core.provider.AppSecurityContext.isSuperAdmin()
            && context.getAppId() != null
            && !context.getAppId().equals(plan.getAppId())) {
            throw new CoreException("FORBIDDEN", "Plan does not belong to the current app");
        }
    }

    @Override
    @Transactional
    public void hardDeleteById(UUID id, CoreContext context) {
        SubscriptionPlanFeature found = findById(id, context);
        if (found != null) {
            featureRepository.delete(found);
        }
    }

    @Override
    @Transactional
    public SubscriptionPlanFeature setActive(UUID id, boolean active, CoreContext context) {
        SubscriptionPlanFeature found = findById(id, context);
        if (found == null) {
            throw new CoreException("NOT_FOUND", "SubscriptionPlanFeature not found");
        }
        found.setIsActive(active);
        found = map(found, context.getUserId(), ActionEnum.UPDATE);
        found.setIsActive(active);
        return featureRepository.save(found);
    }
}
