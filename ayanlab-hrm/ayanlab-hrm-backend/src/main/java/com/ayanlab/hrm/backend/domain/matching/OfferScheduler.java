package com.ayanlab.hrm.backend.domain.matching;

import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.scheduling.annotation.Scheduled;
import org.springframework.stereotype.Component;

/** Expires answered-too-late offers and starts the next cascade round. */
@Slf4j
@Component
@RequiredArgsConstructor
public class OfferScheduler {

    private final OfferService offers;

    @Scheduled(fixedDelayString = "${hrm.matching.tick-ms:30000}")
    public void tick() {
        try {
            offers.expireDue();
        } catch (Exception e) {
            log.warn("Offer expiry tick failed: {}", e.getMessage());
        }
    }
}
