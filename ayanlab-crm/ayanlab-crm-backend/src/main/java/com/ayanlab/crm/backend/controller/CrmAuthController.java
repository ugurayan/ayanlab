package com.ayanlab.crm.backend.controller;

import com.ayanlab.core.config.CorePlatformProxy;
import com.ayanlab.core.controller.CoreIdentityProxyController;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

/** CRM UI and mobile identity: {@code /crm/api/auth/**} → platform Core (server-to-server). */
@RestController
@RequestMapping("/crm/api/auth")
public class CrmAuthController extends CoreIdentityProxyController {

    public CrmAuthController(CorePlatformProxy proxy) {
        super(proxy);
    }
}
