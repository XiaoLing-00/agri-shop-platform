package com.student.agri.controller;

import com.fasterxml.jackson.databind.ObjectMapper;
import com.student.agri.entity.Product;
import com.student.agri.service.ProductService;
import org.junit.jupiter.api.Test;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.test.autoconfigure.web.servlet.AutoConfigureMockMvc;
import org.springframework.boot.test.context.SpringBootTest;
import org.springframework.boot.test.mock.mockito.MockBean;
import org.springframework.http.MediaType;
import org.springframework.security.test.context.support.WithMockUser;
import org.springframework.test.web.servlet.MockMvc;

import java.math.BigDecimal;
import java.util.Arrays;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

import static org.hamcrest.Matchers.*;
import static org.mockito.ArgumentMatchers.*;
import static org.mockito.Mockito.*;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.get;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.*;

@SpringBootTest
@AutoConfigureMockMvc
class ApiControllerIntegrationTest {

    @Autowired
    private MockMvc mockMvc;

    @Autowired
    private ObjectMapper objectMapper;

    @MockBean
    private ProductService productService;

    // 使用相同的测试方法
    @Test
    @WithMockUser(username = "user1", roles = {"USER"})
    void userRoleShouldNotAccessAdminApi() throws Exception {
        mockMvc.perform(get("/api/admin/stats"))
                .andExpect(status().isForbidden());
    }

    @Test
    @WithMockUser(username = "admin1", roles = {"ADMIN"})
    void adminRoleShouldAccessAdminApi() throws Exception {
        // 模拟服务层返回数据
        Map<String, Object> mockStats = new HashMap<>();
        mockStats.put("totalOrders", 150L);
        when(productService.adminStats(any())).thenReturn(mockStats);

        mockMvc.perform(get("/api/admin/stats"))
                .andExpect(status().isOk());
    }
}