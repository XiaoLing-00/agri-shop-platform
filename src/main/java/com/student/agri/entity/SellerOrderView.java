package com.student.agri.entity;

import java.math.BigDecimal;
import lombok.Data;

@Data
public class SellerOrderView {
    private Long orderId;
    private Integer status;
    private String address;
    private String createdAt;

    private String productName;
    private Integer quantity;
    private BigDecimal price;
}


