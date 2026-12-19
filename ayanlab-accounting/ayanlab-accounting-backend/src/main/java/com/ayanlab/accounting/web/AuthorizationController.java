package com.ayanlab.accounting.web;

import com.ayanlab.core.provider.AuthorizationSnapshots;
import java.util.Map;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

/** The signed-in user's organization, roles and permissions (same shape as CRM's /authorization/context). */
@RestController
@RequestMapping("/accounting/api/authorization")
public class AuthorizationController {

    @GetMapping("/context")
    public Map<String, Object> context() {
        return AuthorizationSnapshots.currentPrincipal();
    }
}
