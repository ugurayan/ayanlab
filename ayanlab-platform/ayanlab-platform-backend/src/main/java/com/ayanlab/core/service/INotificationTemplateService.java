package com.ayanlab.core.service;

import com.ayanlab.core.dto.CoreContext;
import com.ayanlab.core.dto.response.PagedResponse;
import com.ayanlab.core.entity.NotificationTemplate;
import com.ayanlab.core.enums.NotificationTypeEnum;

import java.util.UUID;

/**
 * Contract (interface) for NotificationTemplate operations. Controllers depend on this interface, not on the class, so the implementation can change without touching the controller. The method list is the operations other code may call. See the implementation class for the rules.
 *
 * @createdDate 2026-05-14
 * @updateDate 2026-11-25
 */
public interface INotificationTemplateService extends IBaseService<NotificationTemplate> {
    PagedResponse<NotificationTemplate> findAll(int page, int size, UUID appId, NotificationTypeEnum type, String code, CoreContext context);
}

