package com.ayanlab.accounting.authz;

import static org.assertj.core.api.Assertions.assertThat;

import tools.jackson.databind.JsonNode;
import tools.jackson.databind.ObjectMapper;
import tools.jackson.databind.json.JsonMapper;
import java.io.InputStream;
import java.util.ArrayList;
import java.util.List;
import java.util.Set;
import com.ayanlab.core.authz.catalog.AppAuthorizationCatalog;
import tools.jackson.databind.DeserializationFeature;
import org.junit.jupiter.api.Test;
import org.springframework.core.io.ClassPathResource;

/** The demo accounts and roles published to the platform on every backend start (authz/accounting.json). */
class AuthzCatalogTest {

    private static JsonNode catalog() throws Exception {
        try (InputStream in = new ClassPathResource("authz/accounting.json").getInputStream()) {
            return new ObjectMapper().readTree(in);
        }
    }

    private static List<String> permissionsOf(JsonNode catalog, String group) {
        List<String> out = new ArrayList<>();
        for (JsonNode g : catalog.get("policyGroups")) {
            if (g.get("code").asText().equals(group)) g.get("permissions").forEach(p -> out.add(p.asText()));
        }
        return out;
    }

    @Test
    void demoAccountsCoverOperatorsAndEveryOrganizationRole() throws Exception {
        List<String> emails = new ArrayList<>();
        catalog().get("users").forEach(u -> emails.add(u.get("email").asText()));
        // The system user comes first: the platform seeds it first and uses it as approvedBy for the others.
        assertThat(emails).containsExactly("system@accounting.test", "admin@accounting.test",
                "owner@accounting.test", "manager@accounting.test",
                "bookkeeper@accounting.test", "viewer@accounting.test");
    }

    @Test
    void everyDemoAccountAndTheDemoOrganizationAreApproved() throws Exception {
        JsonNode cat = catalog();
        cat.get("users").forEach(u -> assertThat(u.get("registrationStatus").asText()).isEqualTo("Approved"));
        JsonNode org = cat.get("organizations").get(0);
        assertThat(org.get("approved").asBoolean()).isTrue();
        assertThat(org.get("profile").get("legalName").asText()).isNotBlank();
    }

    @Test
    void operatorsMayApproveOrganizationsAndDocuments() throws Exception {
        for (JsonNode g : catalog().get("policyGroups")) {
            String code = g.get("code").asText();
            if (code.equals("ACCOUNTING_APP_ADMIN") || code.equals("ACCOUNTING_SYSTEM_REVIEWER")) {
                List<String> platform = new ArrayList<>();
                g.get("platformPermissions").forEach(p -> platform.add(p.asText()));
                assertThat(platform).contains("core:organizations:manage");
            }
        }
    }

    @Test
    void managerRunsOperationsButCannotChangeBusinessSettings() throws Exception {
        Set<String> grants = Set.copyOf(permissionsOf(catalog(), "ACCOUNTING_MANAGER"));
        assertThat(AccountingPermissions.has(grants, "accounting:invoices:approve")).isTrue();
        assertThat(AccountingPermissions.has(grants, "accounting:stock:create")).isTrue();
        assertThat(AccountingPermissions.has(grants, "accounting:business:update")).isFalse();
    }

    @Test
    void everyEndpointPermissionIsDeclaredInTheCatalog() throws Exception {
        JsonNode cat = catalog();
        Set<String> resources = new java.util.HashSet<>();
        cat.get("resources").forEach(r -> resources.add(r.get("code").asText()));
        // Each resource the interceptor checks must exist in the published catalog.
        for (String path : List.of("/accounting/api/invoices", "/accounting/api/quotes", "/accounting/api/customers",
                "/accounting/api/products", "/accounting/api/stock/warehouses", "/accounting/api/cash-accounts",
                "/accounting/api/document-templates", "/accounting/api/reports/sales", "/accounting/api/business",
                "/accounting/api/tax/estimate")) {
            String perm = AccountingPermissions.required("GET", path);
            String resource = perm.split(":")[1];
            assertThat(resources).as(perm).contains(resource);
        }
    }

    /** The platform rejects the whole catalog when any code is invalid; run the same validation here. */
    @Test
    void catalogPassesPlatformValidation() throws Exception {
        try (InputStream in = new ClassPathResource("authz/accounting.json").getInputStream()) {
            AppAuthorizationCatalog cat = JsonMapper.builder().disable(DeserializationFeature.FAIL_ON_UNKNOWN_PROPERTIES).build()
                .readValue(in, AppAuthorizationCatalog.class);
            assertThat(cat.validate()).isEmpty();
        }
    }
}
