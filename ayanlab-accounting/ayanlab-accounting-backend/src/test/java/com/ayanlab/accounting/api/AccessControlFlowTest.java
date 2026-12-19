package com.ayanlab.accounting.api;

import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.get;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.post;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.jsonPath;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.status;

import org.junit.jupiter.api.Test;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.test.autoconfigure.web.servlet.AutoConfigureMockMvc;
import org.springframework.boot.test.context.SpringBootTest;
import org.springframework.test.web.servlet.MockMvc;

/** Role checks: a viewer reads everything but cannot change anything; an unknown endpoint is never granted. */
@SpringBootTest(properties = {
        "spring.datasource.url=jdbc:h2:mem:access;MODE=PostgreSQL;DATABASE_TO_LOWER=TRUE;DEFAULT_NULL_ORDERING=HIGH",
        "spring.datasource.username=sa",
        "spring.datasource.password=",
        "accounting.demo.reset-on-startup=false",
        "accounting.authz.publish.enabled=false"
})
@AutoConfigureMockMvc
class AccessControlFlowTest {

    private static final String VIEWER = "accounting:*:read,accounting:reports:export";

    @Autowired
    MockMvc mvc;

    @Test
    void viewerCanReadButNotWrite() throws Exception {
        mvc.perform(get("/accounting/api/customers").header(TestAccessFilter.HEADER, VIEWER))
                .andExpect(status().isOk());

        mvc.perform(post("/accounting/api/customers").header(TestAccessFilter.HEADER, VIEWER)
                        .contentType("application/json").content("{\"name\":\"Nope\"}"))
                .andExpect(status().isForbidden())
                .andExpect(jsonPath("$.error").value("Missing permission: accounting:customers:create"));
    }

    @Test
    void noPermissionMeansNoAccess() throws Exception {
        mvc.perform(get("/accounting/api/invoices").header(TestAccessFilter.HEADER, ""))
                .andExpect(status().isForbidden());
    }

    @Test
    void contextEndpointReturnsTheCallersPermissions() throws Exception {
        mvc.perform(get("/accounting/api/authorization/context").header(TestAccessFilter.HEADER, VIEWER))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.authenticated").value(true))
                .andExpect(jsonPath("$.appKey").value("accounting"));
    }
}
