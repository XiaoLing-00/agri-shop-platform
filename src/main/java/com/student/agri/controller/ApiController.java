package com.student.agri.controller;

import com.student.agri.entity.Product;
import com.student.agri.service.ProductService;
import java.util.List;
import java.util.Map;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;

@RestController
@RequestMapping("/api")
public class ApiController {

    private final ProductService productService;

    public ApiController(ProductService productService) {
        this.productService = productService;
    }

    @GetMapping("/products")
    public List<Product> listByRegion(@RequestParam(required = false) String region) {
        return productService.findByRegion(region);
    }

    @GetMapping("/products/search")
    public List<Product> search(@RequestParam String keyword) {
        return productService.searchByName(keyword);
    }

    @PreAuthorize("hasRole('ADMIN')")
    @GetMapping("/admin/stats")
    public Map<String, Object> adminStats(@RequestParam(required = false) Integer days) {
        return productService.adminStats(days);
    }
}


