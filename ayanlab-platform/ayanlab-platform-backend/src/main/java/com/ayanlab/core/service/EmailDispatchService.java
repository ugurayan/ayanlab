package com.ayanlab.core.service;

import com.ayanlab.core.dto.CoreContext;
import com.ayanlab.core.dto.request.SendTemplateEmailRequest;

/**
 * Contract for sending template emails. Implemented by EmailDispatchServiceImpl, which renders the template, logs
 * the attempt, and sends the email.
 *
 * @createdDate 2026-11-18
 * @updateDate 2026-11-25
 */
public interface EmailDispatchService {

    void sendTemplateEmail(SendTemplateEmailRequest request, CoreContext context);
}

