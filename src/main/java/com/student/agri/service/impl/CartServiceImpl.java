package com.student.agri.service.impl;

import com.student.agri.entity.CartItemView;
import com.student.agri.service.CartService;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.List;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.jdbc.core.RowMapper;
import org.springframework.stereotype.Service;

@Service
public class CartServiceImpl implements CartService {

    private final JdbcTemplate jdbcTemplate;

    public CartServiceImpl(JdbcTemplate jdbcTemplate) {
        this.jdbcTemplate = jdbcTemplate;
    }

    @Override
    public void addToCart(String username, Long productId, int quantity) {
        // 根据用户名查 user_id
        Long userId = jdbcTemplate.queryForObject(
            "select id from user_table where username = ?",
            Long.class,
            username
        );

        // 使用唯一约束 uk_user_product(user_id, product_id) 做 upsert
        jdbcTemplate.update(
            """
            insert into cart_table(user_id, product_id, quantity)
            values(?, ?, ?)
            on duplicate key update quantity = quantity + values(quantity)
            """,
            userId, productId, quantity
        );
    }

    @Override
    public List<CartItemView> listCart(String username) {
        Long userId = jdbcTemplate.queryForObject(
            "select id from user_table where username = ?",
            Long.class,
            username
        );

        String sql = """
            select c.product_id, p.name, c.quantity, p.price
            from cart_table c
            join t_product p on c.product_id = p.id
            where c.user_id = ?
            """;
        return jdbcTemplate.query(sql, new RowMapper<CartItemView>() {
            @Override
            public CartItemView mapRow(ResultSet rs, int rowNum) throws SQLException {
                CartItemView v = new CartItemView();
                v.setProductId(rs.getLong("product_id"));
                v.setName(rs.getString("name"));
                v.setQuantity(rs.getInt("quantity"));
                v.setPrice(rs.getBigDecimal("price"));
                return v;
            }
        }, userId);
    }

    @Override
    public Long checkout(String username, String address) {
        Long userId = jdbcTemplate.queryForObject(
            "select id from user_table where username = ?",
            Long.class,
            username
        );

        // 创建订单
        jdbcTemplate.update(
            "insert into order_table(user_id, status, address) values(?, 0, ?)",
            userId, address
        );
        Long orderId = jdbcTemplate.queryForObject("select last_insert_id()", Long.class);

        // 为演示方便：假定所有商品都归卖家 seller1
        Long sellerId = jdbcTemplate.queryForObject(
            "select id from user_table where username = 'seller1'",
            Long.class
        );

        // 将购物车条目写入订单项，并简单按当前价格记录
        String itemSql = """
            insert into order_item_table(order_id, product_id, seller_id, price, quantity)
            select ?, c.product_id, ?, p.price, c.quantity
            from cart_table c
            join t_product p on c.product_id = p.id
            where c.user_id = ?
            """;
        jdbcTemplate.update(itemSql, orderId, sellerId, userId);

        // 清空购物车
        jdbcTemplate.update("delete from cart_table where user_id = ?", userId);

        return orderId;
    }

    @Override
    public void changeQuantity(String username, Long productId, int delta) {
        Long userId = jdbcTemplate.queryForObject(
            "select id from user_table where username = ?",
            Long.class,
            username
        );

        Integer qty = jdbcTemplate.queryForObject(
            "select quantity from cart_table where user_id = ? and product_id = ?",
            Integer.class,
            userId, productId
        );
        if (qty == null) {
            return;
        }
        int newQty = qty + delta;
        if (newQty <= 0) {
            jdbcTemplate.update(
                "delete from cart_table where user_id = ? and product_id = ?",
                userId, productId
            );
        } else {
            jdbcTemplate.update(
                "update cart_table set quantity = ? where user_id = ? and product_id = ?",
                newQty, userId, productId
            );
        }
    }

    @Override
    public void removeItem(String username, Long productId) {
        Long userId = jdbcTemplate.queryForObject(
            "select id from user_table where username = ?",
            Long.class,
            username
        );
        jdbcTemplate.update(
            "delete from cart_table where user_id = ? and product_id = ?",
            userId, productId
        );
    }
}


