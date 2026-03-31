package com.student.agri.controller;

import com.student.agri.entity.Product;
import com.student.agri.service.ProductService;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;

@Controller
public class PageController {

    private final ProductService productService;

    public PageController(ProductService productService) {
        this.productService = productService;
    }

    @GetMapping("/")
    public String index() {
        return "user/map-home";
    }

    @GetMapping("/login")
    public String loginPage() {
        return "user/login";
    }

    @GetMapping("/product/{id}")
    public String productDetail(@PathVariable("id") Long id, Model model) {
        // 简单用 findByRegion 查不到单个商品，这里直接从 t_product 按 id 查一条
        Product p = productService.findByRegion(null).stream()
            .filter(prod -> prod.getId().equals(id))
            .findFirst()
            .orElse(null);
        model.addAttribute("product", p);
        return "user/product-detail";
    }

    @GetMapping("/admin/dashboard")
    public String adminDashboard() {
        return "admin/dashboard";
    }

    @GetMapping("/seller/product/add")
    public String sellerAddProduct() {
        return "admin/product-add";
    }
}


