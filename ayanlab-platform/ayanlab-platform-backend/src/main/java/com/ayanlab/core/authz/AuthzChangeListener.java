package com.ayanlab.core.authz;

import jakarta.persistence.PostPersist;
import jakarta.persistence.PostRemove;
import jakarta.persistence.PostUpdate;

/**
 * JPA listener attached to the authorization entities (roles, permissions, policy groups and the
 * links between them). After any insert, update or delete, it tells AuthzVersionService that the
 * data changed, so tokens minted from the old data are rejected.
 *
 * @createdDate 2026-11-18
 * @updateDate 2026-11-18
 */
public class AuthzChangeListener {

    @PostPersist
    @PostUpdate
    @PostRemove
    void changed(Object entity) {
        AuthzVersionService.entityChanged(entity);
    }
}
