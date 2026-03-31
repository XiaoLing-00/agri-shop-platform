package com.student.agri.service.impl;

import com.student.agri.entity.Product;
import com.student.agri.service.ProductService;
import java.math.BigDecimal;
import java.sql.Timestamp;
import java.time.LocalDate;
import java.time.LocalDateTime;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Service;

@Service
public class ProductServiceImpl implements ProductService {

    private final JdbcTemplate jdbcTemplate;

    public ProductServiceImpl(JdbcTemplate jdbcTemplate) {
        this.jdbcTemplate = jdbcTemplate;
    }

    @Override
    public List<Product> findByRegion(String region) {
        String sql = """
            select id, name, price, cover_img as image_url, region
            from t_product
            where region like concat('%', ?, '%')
            """;
        return jdbcTemplate.query(sql, (rs, rowNum) -> {
            Product p = new Product();
            p.setId(rs.getLong("id"));
            p.setName(rs.getString("name"));
            p.setPrice(rs.getBigDecimal("price"));
            p.setImageUrl(rs.getString("image_url"));
            p.setRegion(rs.getString("region"));
            return p;
        }, region);
    }

    @Override
    public Map<String, Object> adminStats(Integer days) {
        Map<String, Object> result = new HashMap<>();

        Timestamp cutoff = null;
        if (days != null && days > 0) {
            cutoff = Timestamp.valueOf(LocalDateTime.now().minusDays(days));
        }

        String topQtySql = """
            select p.name as name, sum(i.quantity) as total_qty
            from order_item_table i
            join order_table o on o.id = i.order_id
            join t_product p on p.id = i.product_id
            where o.status = 2
            """;
        List<Object> topQtyParams = new ArrayList<>();
        if (cutoff != null) {
            topQtySql += " and o.created_at >= ?";
            topQtyParams.add(cutoff);
        }
        topQtySql += """
            group by p.id, p.name
            order by total_qty desc
            limit 10
            """;

        List<Map<String, Object>> topQtyRows = jdbcTemplate.queryForList(topQtySql, topQtyParams.toArray());
        List<String> names = topQtyRows.stream()
            .map(r -> String.valueOf(r.get("name")))
            .toList();
        List<Number> values = topQtyRows.stream()
            .map(r -> (Number) r.get("total_qty"))
            .toList();

        String topAmountSql = """
            select p.name as name, sum(i.quantity * i.price) as total_amount
            from order_item_table i
            join order_table o on o.id = i.order_id
            join t_product p on p.id = i.product_id
            where o.status = 2
            """;
        List<Object> topAmountParams = new ArrayList<>();
        if (cutoff != null) {
            topAmountSql += " and o.created_at >= ?";
            topAmountParams.add(cutoff);
        }
        topAmountSql += """
            group by p.id, p.name
            order by total_amount desc
            limit 10
            """;

        List<Map<String, Object>> topAmountRows = jdbcTemplate.queryForList(topAmountSql, topAmountParams.toArray());
        List<String> amountNames = topAmountRows.stream()
            .map(r -> String.valueOf(r.get("name")))
            .toList();
        List<Number> amountValues = topAmountRows.stream()
            .map(r -> (Number) r.get("total_amount"))
            .toList();

        String orderCountBase = "from order_table o where 1=1";
        List<Object> orderCountParams = new ArrayList<>();
        if (cutoff != null) {
            orderCountBase += " and o.created_at >= ?";
            orderCountParams.add(cutoff);
        }
        long totalOrders = jdbcTemplate.queryForObject(
            "select count(1) " + orderCountBase,
            Long.class,
            orderCountParams.toArray()
        );
        long shippedOrders = jdbcTemplate.queryForObject(
            "select count(1) " + orderCountBase + " and o.status = 2",
            Long.class,
            orderCountParams.toArray()
        );
        long pendingOrders = Math.max(0, totalOrders - shippedOrders);

        String shippedAmountSql = """
            select coalesce(sum(i.quantity * i.price), 0) as amount
            from order_item_table i
            join order_table o on o.id = i.order_id
            where o.status = 2
            """;
        List<Object> shippedAmountParams = new ArrayList<>();
        if (cutoff != null) {
            shippedAmountSql += " and o.created_at >= ?";
            shippedAmountParams.add(cutoff);
        }
        BigDecimal shippedAmount = jdbcTemplate.queryForObject(
            shippedAmountSql,
            BigDecimal.class,
            shippedAmountParams.toArray()
        );

        // 最近 7 天（含今天）发货订单趋势
        LocalDate today = LocalDate.now();
        Timestamp trendCutoff = Timestamp.valueOf(today.minusDays(6).atStartOfDay());
        String trendSql = """
            select date(o.created_at) as d, count(distinct o.id) as cnt
            from order_table o
            where o.status = 2 and o.created_at >= ?
            group by date(o.created_at)
            order by d asc
            """;
        List<Map<String, Object>> trendRows = jdbcTemplate.queryForList(trendSql, trendCutoff);
        Map<String, Number> trendMap = new HashMap<>();
        for (Map<String, Object> r : trendRows) {
            trendMap.put(String.valueOf(r.get("d")), (Number) r.get("cnt"));
        }
        List<String> dailyDates = new ArrayList<>();
        List<Number> dailyValues = new ArrayList<>();
        for (int i = 6; i >= 0; i--) {
            String d = today.minusDays(i).toString();
            dailyDates.add(d);
            dailyValues.add(trendMap.getOrDefault(d, 0));
        }

        result.put("names", names);
        result.put("values", values);
        result.put("amountNames", amountNames);
        result.put("amountValues", amountValues);
        result.put("totalOrders", totalOrders);
        result.put("shippedOrders", shippedOrders);
        result.put("pendingOrders", pendingOrders);
        result.put("shippedAmount", shippedAmount);
        result.put("dailyDates", dailyDates);
        result.put("dailyValues", dailyValues);
        result.put("rangeDays", days);
        return result;
    }

    @Override
    public List<Product> searchByName(String keyword) {
        String sql = """
            select id, name, price, cover_img as image_url, region
            from t_product
            where name like concat('%', ?, '%')
            """;
        return jdbcTemplate.query(sql, (rs, rowNum) -> {
            Product p = new Product();
            p.setId(rs.getLong("id"));
            p.setName(rs.getString("name"));
            p.setPrice(rs.getBigDecimal("price"));
            p.setImageUrl(rs.getString("image_url"));
            p.setRegion(rs.getString("region"));
            return p;
        }, keyword);
    }
}
