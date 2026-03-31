package com.student.agri.entity;

import java.math.BigDecimal;
import lombok.Data;

@Data
public class OrderItem {
    private Long id;
    private Long orderId;
    private Long productId;
    private Long sellerId;
    private BigDecimal price;
    private Integer quantity;
}


