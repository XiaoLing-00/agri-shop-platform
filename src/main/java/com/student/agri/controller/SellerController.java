package com.student.agri.controller;

import com.student.agri.entity.Product;
import com.student.agri.entity.SellerOrderView;
import java.math.BigDecimal;
import java.security.Principal;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.jdbc.core.RowMapper;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.transaction.PlatformTransactionManager;
import org.springframework.transaction.support.TransactionTemplate;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

@Controller
public class SellerController {

    private final JdbcTemplate jdbcTemplate;
    private final TransactionTemplate transactionTemplate;

    public SellerController(JdbcTemplate jdbcTemplate, PlatformTransactionManager transactionManager) {
        this.jdbcTemplate = jdbcTemplate;
        this.transactionTemplate = new TransactionTemplate(transactionManager);
    }

    @PostMapping("/seller/product/add")
    public String saveProduct(@RequestParam String name,
                              @RequestParam String region,
                              @RequestParam BigDecimal price,
                              @RequestParam Integer stock,
                              Principal principal,
                              Model model) {
        if (principal == null) {
            return "redirect:/login";
        }

        jdbcTemplate.update(
            """
            insert into t_product(name, category, region, cover_img, farmer_story, price, stock)
            values(?, '默认分类', ?, NULL, NULL, ?, ?)
            """,
            name, region, price, stock
        );

        model.addAttribute("msg", "商品发布成功！");
        return "admin/product-add";
    }

    @GetMapping("/seller/restock")
    public String restockPage(Principal principal, Model model) {
        if (principal == null) {
            return "redirect:/login";
        }
        String sql = "select id, name, stock from t_product order by id desc";
        List<Product> list = jdbcTemplate.query(sql, (rs, rowNum) -> {
            Product p = new Product();
            p.setId(rs.getLong("id"));
            p.setName(rs.getString("name"));
            p.setStock(rs.getInt("stock"));
            return p;
        });
        model.addAttribute("products", list);
        return "seller/restock";
    }

    @PostMapping("/seller/restock")
    public String restock(@RequestParam Long productId,
                          @RequestParam Integer quantity,
                          Principal principal,
                          RedirectAttributes redirectAttributes) {
        if (principal == null) {
            return "redirect:/login";
        }
        if (quantity == null || quantity <= 0) {
            redirectAttributes.addFlashAttribute("error", "补货数量必须大于 0");
            return "redirect:/seller/restock";
        }
        int updated = jdbcTemplate.update(
            "update t_product set stock = stock + ? where id = ?",
            quantity, productId
        );
        if (updated > 0) {
            redirectAttributes.addFlashAttribute("msg", "补货成功，已增加库存：" + quantity);
        } else {
            redirectAttributes.addFlashAttribute("error", "补货失败：未找到该商品");
        }
        return "redirect:/seller/restock";
    }

    @GetMapping("/seller/orders")
    public String sellerOrders(Principal principal, Model model) {
        if (principal == null) {
            return "redirect:/login";
        }
        Long sellerId = jdbcTemplate.queryForObject(
            "select id from user_table where username = ?",
            Long.class,
            principal.getName()
        );

        String sql = """
            select o.id as order_id, o.status, o.address, o.created_at,
                   p.name as product_name, i.quantity, i.price
            from order_table o
            join order_item_table i on o.id = i.order_id
            join t_product p on i.product_id = p.id
            where i.seller_id = ?
            order by o.created_at desc
            """;
        List<SellerOrderView> list = jdbcTemplate.query(sql, new RowMapper<SellerOrderView>() {
            @Override
            public SellerOrderView mapRow(ResultSet rs, int rowNum) throws SQLException {
                SellerOrderView v = new SellerOrderView();
                v.setOrderId(rs.getLong("order_id"));
                v.setStatus(rs.getInt("status"));
                v.setAddress(rs.getString("address"));
                v.setCreatedAt(rs.getString("created_at"));
                v.setProductName(rs.getString("product_name"));
                v.setQuantity(rs.getInt("quantity"));
                v.setPrice(rs.getBigDecimal("price"));
                return v;
            }
        }, sellerId);
        model.addAttribute("orders", list);
        return "seller/orders";
    }

    @PostMapping("/seller/order/ship")
    public String shipOrder(@RequestParam Long orderId,
                            Principal principal,
                            RedirectAttributes redirectAttributes) {
        if (principal == null) {
            return "redirect:/login";
        }

        try {
            transactionTemplate.executeWithoutResult(status -> {
                Long sellerId = jdbcTemplate.queryForObject(
                    "select id from user_table where username = ?",
                    Long.class,
                    principal.getName()
                );

                Integer currentStatus = jdbcTemplate.queryForObject(
                    "select status from order_table where id = ?",
                    Integer.class,
                    orderId
                );
                if (currentStatus == null) {
                    throw new IllegalStateException("订单不存在");
                }
                if (currentStatus == 2) {
                    throw new IllegalStateException("该订单已发货，无需重复操作");
                }

                List<OrderItemStock> items = jdbcTemplate.query(
                    "select product_id, quantity from order_item_table where order_id = ? and seller_id = ?",
                    (rs, rowNum) -> new OrderItemStock(rs.getLong("product_id"), rs.getInt("quantity")),
                    orderId, sellerId
                );
                if (items.isEmpty()) {
                    throw new IllegalStateException("无权限发货该订单");
                }

                List<Long> insufficient = new ArrayList<>();
                for (OrderItemStock it : items) {
                    int updated = jdbcTemplate.update(
                        "update t_product set stock = stock - ? where id = ? and stock >= ?",
                        it.quantity(), it.productId(), it.quantity()
                    );
                    if (updated <= 0) {
                        insufficient.add(it.productId());
                    }
                }
                if (!insufficient.isEmpty()) {
                    throw new IllegalStateException("库存不足或商品不存在，商品ID：" + insufficient);
                }

                jdbcTemplate.update(
                    "update order_table set status = 2 where id = ? and status <> 2",
                    orderId
                );
            });

            redirectAttributes.addFlashAttribute("msg", "发货成功，库存已扣减");
        } catch (RuntimeException ex) {
            redirectAttributes.addFlashAttribute("error", ex.getMessage());
        }
        return "redirect:/seller/orders";
    }

    private record OrderItemStock(Long productId, Integer quantity) {
    }
}
