package com.ayanlab.booking.backend.controller;

import com.ayanlab.core.config.CorePlatformProxy;
import com.ayanlab.core.controller.CoreIdentityProxyController;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

/** Booking UI identity: {@code /booking/api/auth/**} → platform Core (server-to-server). */
@RestController
@RequestMapping("/booking/api/auth")
public class BookingAuthController extends CoreIdentityProxyController {

    public BookingAuthController(CorePlatformProxy proxy) {
        super(proxy);
    }
}
