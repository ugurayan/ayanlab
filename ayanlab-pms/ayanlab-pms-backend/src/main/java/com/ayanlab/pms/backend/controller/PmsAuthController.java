package com.ayanlab.pms.backend.controller;

import com.ayanlab.core.config.CorePlatformProxy;
import com.ayanlab.core.controller.CoreIdentityProxyController;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

/** PMS UI identity: {@code /pms/api/auth/**} → platform Core (server-to-server). */
@RestController
@RequestMapping("/pms/api/auth")
public class PmsAuthController extends CoreIdentityProxyController {

    public PmsAuthController(CorePlatformProxy proxy) {
        super(proxy);
    }
}
