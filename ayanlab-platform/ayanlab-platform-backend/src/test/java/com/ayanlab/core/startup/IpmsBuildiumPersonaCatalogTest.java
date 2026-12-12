package com.ayanlab.core.startup;

import com.ayanlab.core.authz.catalog.AppAuthorizationCatalog;
import com.fasterxml.jackson.databind.JsonNode;
import com.fasterxml.jackson.databind.ObjectMapper;
import org.junit.jupiter.api.Test;
import org.springframework.core.io.ClassPathResource;

import java.io.InputStream;
import java.util.List;
import java.util.Set;
import java.util.stream.Collectors;
import java.util.stream.StreamSupport;

import static org.assertj.core.api.Assertions.assertThat;

/**
 * Guards the Buildium-aligned persona set and the per-module subscription plans for app {@code ipms}.
 * Demo accounts are materialized by {@link AuthorizationCatalogLoader} on every platform start, so the
 * catalog must stay internally consistent (roles, organizations and users reference each other).
 */
class IpmsBuildiumPersonaCatalogTest {

    private static final List<String> BUILDIUM_PERSONA_ROLES = List.of(
        "ORGANIZATION_ADMINISTRATOR",          // Buildium: Administrator
        "PROPERTY_MANAGER",                    // Buildium: Property Manager
        "LEASING_AGENT",                       // Buildium: Leasing Agent
        "ACCOUNTANT",
        "COMMUNITY_ASSOCIATION_MANAGER",       // Buildium: Community Association Manager
        "MAINTENANCE_ORGANIZATION",            // Buildium: Maintenance Manager
        "MAINTENANCE_STAFF",                   // Buildium: Maintenance Worker
        "VENDOR",                              // Buildium: Vendor
        "PROPERTY_OWNER",                      // Buildium: Rental Owner
        "TENANT"                               // Buildium: Resident
    );

    private static final List<String> IPMS_MODULE_PLANS = List.of(
        "IPMS_CORE", "IPMS_RENTALS", "IPMS_LEASING", "IPMS_ASSOCIATIONS", "IPMS_ACCOUNTING",
        "IPMS_MAINTENANCE", "IPMS_COMMUNICATION", "IPMS_PORTALS", "IPMS_ANALYTICS", "IPMS_TR_COMPLIANCE"
    );

    @Test
    void buildiumPersonasExistAsRolesWithPolicyGroups() throws Exception {
        AppAuthorizationCatalog catalog = loadIpmsCatalog();
        Set<String> roleCodes = catalog.rolesOrEmpty().stream()
            .map(AppAuthorizationCatalog.RoleSpec::code)
            .collect(Collectors.toSet());
        assertThat(roleCodes).containsAll(BUILDIUM_PERSONA_ROLES);
        catalog.rolesOrEmpty().stream()
            .filter(r -> BUILDIUM_PERSONA_ROLES.contains(r.code()))
            .forEach(r -> assertThat(r.policyGroups()).as("policy groups of " + r.code()).isNotEmpty());
    }

    @Test
    void demoUsersReferenceExistingOrganizationsAndRoles() throws Exception {
        AppAuthorizationCatalog catalog = loadIpmsCatalog();
        Set<String> roleCodes = catalog.rolesOrEmpty().stream()
            .map(AppAuthorizationCatalog.RoleSpec::code)
            .collect(Collectors.toSet());
        Set<String> orgCodes = catalog.organizationsOrEmpty().stream()
            .map(AppAuthorizationCatalog.OrganizationSpec::code)
            .collect(Collectors.toSet());

        List<AppAuthorizationCatalog.UserSpec> demoUsers = catalog.usersOrEmpty().stream()
            .filter(u -> u.email().endsWith("@demo.ayanlab"))
            .toList();
        assertThat(demoUsers).extracting(AppAuthorizationCatalog.UserSpec::email)
            .contains("pm@demo.ayanlab", "orgadmin@demo.ayanlab", "association@demo.ayanlab",
                "maintenance@demo.ayanlab", "worker@demo.ayanlab", "vendor@demo.ayanlab",
                "tenant@demo.ayanlab", "owner@demo.ayanlab", "field@demo.ayanlab");

        for (AppAuthorizationCatalog.UserSpec user : demoUsers) {
            assertThat(user.organizationCode()).as(user.email()).isIn(orgCodes);
            assertThat(user.roles()).as(user.email()).isNotEmpty().allMatch(roleCodes::contains);
        }
    }

    @Test
    void everyBuildiumPersonaHasADemoAccount() throws Exception {
        AppAuthorizationCatalog catalog = loadIpmsCatalog();
        Set<String> assignedRoles = catalog.usersOrEmpty().stream()
            .filter(u -> u.email().endsWith("@demo.ayanlab"))
            .flatMap(u -> u.roles().stream())
            .collect(Collectors.toSet());
        assertThat(assignedRoles).containsAll(BUILDIUM_PERSONA_ROLES);
    }

    @Test
    void ipmsModulePlansArePricedPerModule() throws Exception {
        JsonNode root = new ObjectMapper().readTree(new ClassPathResource("db/subscription-data.json").getInputStream());
        JsonNode ipms = StreamSupport.stream(root.get("catalogs").spliterator(), false)
            .filter(c -> "ipms".equals(c.get("appCode").asText()))
            .findFirst()
            .orElseThrow();
        List<String> codes = StreamSupport.stream(ipms.get("plans").spliterator(), false)
            .map(p -> p.get("code").asText())
            .toList();
        assertThat(codes).containsExactlyInAnyOrderElementsOf(IPMS_MODULE_PLANS);
        assertThat(codes).doesNotHaveDuplicates();

        for (JsonNode plan : ipms.get("plans")) {
            boolean free = plan.path("isFree").asBoolean(false);
            if (free) {
                assertThat(plan.get("code").asText()).isEqualTo("IPMS_CORE");
            } else {
                assertThat(plan.get("prices").get(0).get("amountCents").asLong())
                    .as(plan.get("code").asText()).isPositive();
            }
            assertThat(plan.get("features")).as(plan.get("code").asText()).isNotEmpty();
        }
    }

    private static AppAuthorizationCatalog loadIpmsCatalog() throws Exception {
        try (InputStream is = new ClassPathResource("db/authz/ipms.json").getInputStream()) {
            return new ObjectMapper().readValue(is, AppAuthorizationCatalog.class);
        }
    }
}
