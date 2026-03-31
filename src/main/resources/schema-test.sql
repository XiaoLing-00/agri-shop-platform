-- 创建用户表
CREATE TABLE IF NOT EXISTS user_table (
                                          id BIGINT AUTO_INCREMENT PRIMARY KEY,
                                          username VARCHAR(50) NOT NULL UNIQUE,
    password VARCHAR(100) NOT NULL,
    role VARCHAR(20) NOT NULL,
    enabled BOOLEAN DEFAULT TRUE
    );

-- 创建商品表
CREATE TABLE IF NOT EXISTS t_product (
                                         id BIGINT AUTO_INCREMENT PRIMARY KEY,
                                         name VARCHAR(100) NOT NULL,
    region VARCHAR(50),
    price DECIMAL(10,2) NOT NULL,
    stock INT DEFAULT 0,
    category VARCHAR(50),
    cover_img VARCHAR(200),
    description TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
    );

-- 创建购物车表
CREATE TABLE IF NOT EXISTS cart_table (
                                          id BIGINT AUTO_INCREMENT PRIMARY KEY,
                                          user_id BIGINT NOT NULL,
                                          product_id BIGINT NOT NULL,
                                          quantity INT DEFAULT 1,
                                          UNIQUE KEY uk_user_product (user_id, product_id),
    FOREIGN KEY (user_id) REFERENCES user_table(id),
    FOREIGN KEY (product_id) REFERENCES t_product(id)
    );

-- 创建订单表
CREATE TABLE IF NOT EXISTS order_table (
                                           id BIGINT AUTO_INCREMENT PRIMARY KEY,
                                           user_id BIGINT NOT NULL,
                                           status INT DEFAULT 0,
                                           address VARCHAR(200),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES user_table(id)
    );

-- 创建订单项表
CREATE TABLE IF NOT EXISTS order_item_table (
                                                id BIGINT AUTO_INCREMENT PRIMARY KEY,
                                                order_id BIGINT NOT NULL,
                                                product_id BIGINT NOT NULL,
                                                seller_id BIGINT NOT NULL,
                                                price DECIMAL(10,2) NOT NULL,
    quantity INT NOT NULL,
    FOREIGN KEY (order_id) REFERENCES order_table(id),
    FOREIGN KEY (product_id) REFERENCES t_product(id),
    FOREIGN KEY (seller_id) REFERENCES user_table(id)
    );

-- 插入测试用户数据
INSERT INTO user_table (username, password, role, enabled) VALUES
                                                               ('user1', '{noop}123456', 'ROLE_USER', 1),
                                                               ('seller1', '{noop}123456', 'ROLE_SELLER', 1),
                                                               ('admin1', '{noop}123456', 'ROLE_ADMIN', 1);

-- 插入测试商品数据
INSERT INTO t_product (name, region, price, stock, category) VALUES
                                                                 ('高州荔枝', '广东', 25.00, 100, '水果'),
                                                                 ('潮汕牛肉丸', '广东', 48.00, 50, '肉类'),
                                                                 ('新疆哈密瓜', '新疆', 35.00, 80, '水果'),
                                                                 ('红富士苹果', '山东', 12.50, 200, '水果'),
                                                                 ('五常大米', '黑龙江', 68.00, 150, '粮食');