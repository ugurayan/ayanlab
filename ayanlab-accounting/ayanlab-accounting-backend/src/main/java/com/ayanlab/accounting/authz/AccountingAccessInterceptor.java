package com.ayanlab.accounting.authz;

import com.ayanlab.accounting.service.ApiException;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import org.springframework.stereotype.Component;
import org.springframework.web.servlet.HandlerInterceptor;

/** Checks the platform permission of every accounting endpoint before the controller runs. */
@Component
public class AccountingAccessInterceptor implements HandlerInterceptor {

    @Override
    public boolean preHandle(HttpServletRequest request, HttpServletResponse response, Object handler) {
        String method = request.getMethod();
        String path = request.getRequestURI();
        if ("OPTIONS".equals(method) || AccountingPermissions.CONTEXT_PATH.equals(path)) {
            return true;
        }
        String needed = AccountingPermissions.required(method, path);
        if (needed == null) {
            throw ApiException.forbidden("Endpoint is not granted: " + method + " " + path);
        }
        AccountingPermissions.require(needed);
        return true;
    }
}
