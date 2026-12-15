package com.ayanlab.vault.backend.controller;

import com.ayanlab.core.config.CorePlatformProxy;
import com.ayanlab.core.controller.CoreIdentityProxyController;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

/** Vault UI identity: {@code /vault/api/auth/**} → platform Core (server-to-server). */
@RestController
@RequestMapping("/vault/api/auth")
public class VaultAuthController extends CoreIdentityProxyController {

    public VaultAuthController(CorePlatformProxy proxy) {
        super(proxy);
    }
}
