package com.ayanlab.comm.backend.controller;

import com.ayanlab.core.config.CorePlatformProxy;
import com.ayanlab.core.controller.CoreIdentityProxyController;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

/** Comm UI identity: {@code /comm/api/auth/**} → platform Core (server-to-server). */
@RestController
@RequestMapping("/comm/api/auth")
public class CommAuthController extends CoreIdentityProxyController {

    public CommAuthController(CorePlatformProxy proxy) {
        super(proxy);
    }
}
