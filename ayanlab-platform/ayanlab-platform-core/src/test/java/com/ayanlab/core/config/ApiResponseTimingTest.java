package com.ayanlab.core.config;

import static org.junit.jupiter.api.Assertions.assertNotNull;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.post;
import static org.springframework.test.web.servlet.result.MockMvcResultHandlers.print;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.jsonPath;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.status;

import com.ayanlab.core.dto.response.ApiResponse;
import org.junit.jupiter.api.Test;
import org.springframework.http.MediaType;
import org.springframework.test.web.servlet.MockMvc;
import org.springframework.test.web.servlet.setup.MockMvcBuilders;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RestController;

class ApiResponseTimingTest {

    @RestController
    static class DemoController {
        @PostMapping("/demo/login")
        ApiResponse<String> login() {
            return ApiResponse.ok("token", null, "cid");
        }
    }

    @Test
    void durationMsIsWrittenForApiResponse() throws Exception {
        MockMvc mvc = MockMvcBuilders.standaloneSetup(new DemoController())
                .setControllerAdvice(new ApiResponseTimingAdvice())
                .addFilters(new RequestTimingFilter())
                .build();

        mvc.perform(post("/demo/login").contentType(MediaType.APPLICATION_JSON))
                .andDo(print())
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.statusCode").value(200))
                .andExpect(jsonPath("$.durationMs").exists());
    }
}
