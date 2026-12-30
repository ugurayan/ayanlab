package com.ayanlab.core.service;

import com.ayanlab.core.dto.TemplateParameterDefinition;
import com.ayanlab.core.entity.NotificationTemplate;

import java.util.Map;

/**
 * Contract for filling in template placeholders and checking parameters. Implemented by TemplateRenderServiceImpl.
 * Used for both email and SMS templates.
 *
 * @createdDate 2026-11-14
 * @updateDate 2026-11-25
 */
public interface TemplateRenderService {

    record RenderedTemplate(String subject, String body) {}

    RenderedTemplate render(NotificationTemplate template,
                            Map<String, Object> params,
                            boolean strictValidation);

    Map<String, TemplateParameterDefinition> parseParameterDefinitions(NotificationTemplate template);
}

