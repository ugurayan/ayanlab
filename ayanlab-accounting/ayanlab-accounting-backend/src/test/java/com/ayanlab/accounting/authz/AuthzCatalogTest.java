package com.ayanlab.accounting.authz;

import static org.assertj.core.api.Assertions.assertThat;

import com.fasterxml.jackson.databind.JsonNode;
import com.fasterxml.jackson.databind.ObjectMapper;
import java.io.InputStream;
import java.util.ArrayList;
import java.util.List;
import java.util.Set;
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
    void demoAccountsCoverOwnerManagerBookkeeperAndViewer() throws Exception {
        List<String> emails = new ArrayList<>();
        catalog().get("users").forEach(u -> emails.add(u.get("email").asText()));
        assertThat(emails).containsExactly("owner@accounting.test", "manager@accounting.test",
                "bookkeeper@accounting.test", "viewer@accounting.test");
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
}
