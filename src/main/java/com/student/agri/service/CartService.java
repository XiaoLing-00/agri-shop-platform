package com.student.agri.service;

import com.student.agri.entity.CartItemView;
import java.util.List;

public interface CartService {

    void addToCart(String username, Long productId, int quantity);

    List<CartItemView> listCart(String username);

    /**
     * 生成订单并清空购物车，返回新订单ID。
     */
    Long checkout(String username, String address);

    /**
     * 数量增减，delta 可以是正数或负数；减到 0 或以下则删除该商品。
     */
    void changeQuantity(String username, Long productId, int delta);

    /**
     * 删除购物车中的一个商品。
     */
    void removeItem(String username, Long productId);
}


