package com.student.agri.service;

import com.student.agri.entity.Product;
import java.util.List;
import java.util.Map;

public interface ProductService {
    List<Product> findByRegion(String region);

    Map<String, Object> adminStats(Integer days);

    default Map<String, Object> adminStats() {
        return adminStats(null);
    }

    List<Product> searchByName(String keyword);
}


