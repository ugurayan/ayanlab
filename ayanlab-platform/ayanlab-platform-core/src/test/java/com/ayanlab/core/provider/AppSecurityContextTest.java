package com.ayanlab.core.provider;

import org.junit.jupiter.api.AfterEach;
import org.junit.jupiter.api.Test;

import java.util.Set;
import java.util.UUID;

import static org.assertj.core.api.Assertions.assertThat;

class AppSecurityContextTest {

    @AfterEach
    void clear() {
        AppSecurityContext.clear();
    }

    @Test
    void superAdminImpliesAnyPermissionAndRole() {
        AppSecurityContext.set(AppSecurityContext.AppContext.builder()
            .userId(UUID.randomUUID())
            .roles(Set.of("SUPER_ADMIN"))
            .permissions(Set.of())
            .build());

        AppSecurityContext.AppContext ctx = AppSecurityContext.get();
        assertThat(ctx.isSuperAdmin()).isTrue();
        assertThat(AppSecurityContext.isSuperAdmin()).isTrue();
        assertThat(ctx.hasPermission("core:users:delete")).isTrue();
        assertThat(ctx.hasPermission("hrm:shifts:manage")).isTrue();
        assertThat(ctx.hasRole("PLATFORM_ADMIN")).isTrue();
        assertThat(ctx.hasRole("anything")).isTrue();
    }

    @Test
    void superAdminRoleIsCaseInsensitive() {
        AppSecurityContext.set(AppSecurityContext.AppContext.builder()
            .roles(Set.of("super_admin"))
            .build());

        assertThat(AppSecurityContext.isSuperAdmin()).isTrue();
    }

    @Test
    void nonSuperAdminUsesGrants() {
        AppSecurityContext.set(AppSecurityContext.AppContext.builder()
            .roles(Set.of("ADMIN"))
            .permissions(Set.of("core:users:read"))
            .build());

        AppSecurityContext.AppContext ctx = AppSecurityContext.get();
        assertThat(ctx.isSuperAdmin()).isFalse();
        assertThat(ctx.hasPermission("core:users:read")).isTrue();
        assertThat(ctx.hasPermission("core:users:delete")).isFalse();
        assertThat(ctx.hasRole("ADMIN")).isTrue();
        assertThat(ctx.hasRole("PLATFORM_ADMIN")).isFalse();
    }
}
