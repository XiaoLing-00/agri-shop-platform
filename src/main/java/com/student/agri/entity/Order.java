package com.student.agri.entity;

import java.time.LocalDateTime;
import lombok.Data;

@Data
public class Order {
    private Long id;
    private Long userId;
    private Integer status;
    private String address;
    private LocalDateTime createdAt;
}


