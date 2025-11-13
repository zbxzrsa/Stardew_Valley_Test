package com.stardewvalley.web;

import org.junit.jupiter.api.Test;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.test.autoconfigure.web.servlet.AutoConfigureMockMvc;
import org.springframework.boot.test.context.SpringBootTest;
import org.springframework.http.MediaType;
import org.springframework.mock.web.MockMultipartFile;
import org.springframework.test.web.servlet.MockMvc;

import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.get;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.multipart;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.status;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.view;

@SpringBootTest
@AutoConfigureMockMvc
class AccountControllerTest {

    @Autowired
    private MockMvc mockMvc;

    @Test
    void bindSavePageRenders() throws Exception {
        mockMvc.perform(get("/account/bind-save"))
                .andExpect(status().isOk())
                .andExpect(view().name("account/bind-save"));
    }

    @Test
    void bindLocalWithoutSessionRedirectsLogin() throws Exception {
        MockMultipartFile file = new MockMultipartFile("saveFile", "test.sav", MediaType.TEXT_PLAIN_VALUE, "dummy".getBytes());
        mockMvc.perform(multipart("/account/bind-save/local").file(file))
                .andExpect(status().is3xxRedirection());
    }
}
