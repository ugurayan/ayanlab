package com.ayanlab.core.service;

import com.ayanlab.core.dto.CoreContext;
import com.ayanlab.core.enums.ApprovalStatusEnum;
import com.ayanlab.core.enums.ApprovalSubjectTypeEnum;
import com.ayanlab.core.dto.request.CreateApprovalRequest;
import com.ayanlab.core.entity.ApprovalRequest;

import java.util.List;
import java.util.UUID;

/**
 * Contract (interface) for ApprovalRequest operations. Controllers depend on this interface, not on the class, so the implementation can change without touching the controller. The method list is the operations other code may call. See the implementation class for the rules.
 *
 * @createdDate 2026-11-14
 * @updateDate 2026-11-25
 */
public interface IApprovalRequestService extends IBaseService<ApprovalRequest> {

    ApprovalRequest createRequest(CreateApprovalRequest request, CoreContext context);

    List<ApprovalRequest> list(UUID organizationId, ApprovalSubjectTypeEnum subjectType, UUID subjectId, ApprovalStatusEnum status);

    ApprovalRequest approve(UUID id, String note, CoreContext context);

    ApprovalRequest reject(UUID id, String note, CoreContext context);

    ApprovalRequest changesRequested(UUID id, String note, CoreContext context);
}
