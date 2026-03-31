package com.student.agri.controller;

import com.student.agri.entity.Product;
import java.math.BigDecimal;
import java.util.List;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;

@Controller
public class AdminProductController {

    private final JdbcTemplate jdbcTemplate;

    public AdminProductController(JdbcTemplate jdbcTemplate) {
        this.jdbcTemplate = jdbcTemplate;
    }

    @GetMapping("/admin/products")
    public String listProducts(Model model) {
        String sql = "select id, name, region, price, stock from t_product order by id desc";
        List<Product> list = jdbcTemplate.query(sql, (rs, rowNum) -> {
            Product p = new Product();
            p.setId(rs.getLong("id"));
            p.setName(rs.getString("name"));
            p.setRegion(rs.getString("region"));
            p.setPrice(rs.getBigDecimal("price"));
            p.setStock(rs.getInt("stock"));
            return p;
        });
        model.addAttribute("products", list);
        return "admin/products";
    }

    @GetMapping("/admin/products/{id}/edit")
    public String editProductPage(@PathVariable Long id, Model model) {
        String sql = "select id, name, region, price, stock from t_product where id = ?";
        Product p = jdbcTemplate.queryForObject(sql, (rs, rowNum) -> {
            Product pr = new Product();
            pr.setId(rs.getLong("id"));
            pr.setName(rs.getString("name"));
            pr.setRegion(rs.getString("region"));
            pr.setPrice(rs.getBigDecimal("price"));
            pr.setStock(rs.getInt("stock"));
            return pr;
        }, id);
        model.addAttribute("product", p);
        return "admin/product-edit";
    }

    @PostMapping("/admin/products/{id}/edit")
    public String saveProduct(@PathVariable Long id,
                              @RequestParam String name,
                              @RequestParam String region,
                              @RequestParam BigDecimal price,
                              @RequestParam Integer stock) {
        jdbcTemplate.update(
            "update t_product set name = ?, region = ?, price = ?, stock = ? where id = ?",
            name, region, price, stock, id
        );
        return "redirect:/admin/products";
    }
}


