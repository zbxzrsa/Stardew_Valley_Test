package com.stardewvalley.web;

import com.stardewvalley.service.FarmStatsService;
import org.junit.jupiter.api.Test;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.test.autoconfigure.web.servlet.WebMvcTest;
import org.springframework.boot.test.mock.mockito.MockBean;
import org.springframework.test.web.servlet.MockMvc;

import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.get;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.status;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.redirectedUrl;

@WebMvcTest(FarmController.class)
class FarmControllerTest {

    @Autowired
    MockMvc mockMvc;

    @MockBean
    FarmStatsService farmStatsService;

    @Test
    void dashboardRedirectsWhenNotLoggedIn() throws Exception {
        mockMvc.perform(get("/farm/dashboard"))
                .andExpect(status().is3xxRedirection())
                .andExpect(redirectedUrl("/login"));
    }
}
