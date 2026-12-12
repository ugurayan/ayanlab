package com.ayanlab.crm.backend.controller;

import com.ayanlab.core.annotation.ClientHeaders;
import com.ayanlab.core.controller.BaseController;
import com.ayanlab.core.dto.ClientHeadersPayload;
import com.ayanlab.core.dto.response.ApiResponse;
import com.ayanlab.crm.backend.service.AccessModules;
import com.ayanlab.crm.backend.service.AccessProfileService;
import com.ayanlab.crm.backend.service.CrmScope;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.ResponseEntity;

import java.util.Map;
import java.util.function.Function;

/** Shared request plumbing: tracing, correlation and tenant/profile scope for every CRM endpoint. */
public abstract class CrmController extends BaseController {

    @Autowired
    protected AccessProfileService accessProfiles;

    protected <T> ResponseEntity<ApiResponse<T>> exec(String operation, String httpMethod, String path,
                                                      ClientHeadersPayload headers, Object body,
                                                      Function<CrmScope, T> action) {
        TracedCall call = tracedCall(log, operation, httpMethod, path, headers, body, null);
        try {
            CrmScope scope = CrmScope.of(call.context());
            accessProfiles.assertAllowed(scope, AccessModules.forPath(path));
            T data = action.apply(scope);
            call.trace().success(Map.of("success", true));
            return okBody(data, call.context());
        } catch (RuntimeException e) {
            call.trace().error(e);
            throw e;
        }
    }

}
