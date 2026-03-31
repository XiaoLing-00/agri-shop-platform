package com.student.agri.entity;

import java.math.BigDecimal;
import lombok.Data;

/**
 * 用于购物车页面展示的视图对象（包含商品名和价格）。
 */
@Data
public class CartItemView {
    private Long productId;
    private String name;
    private Integer quantity;
    private BigDecimal price;
}


