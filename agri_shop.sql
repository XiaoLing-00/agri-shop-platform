/*
 Navicat Premium Data Transfer

 Source Server         : root
 Source Server Type    : MySQL
 Source Server Version : 80039
 Source Host           : localhost:3306
 Source Schema         : agri_shop

 Target Server Type    : MySQL
 Target Server Version : 80039
 File Encoding         : 65001

 Date: 24/12/2025 20:50:17
*/

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- ----------------------------
-- Table structure for cart_table
-- ----------------------------
DROP TABLE IF EXISTS `cart_table`;
CREATE TABLE `cart_table`  (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `user_id` bigint NOT NULL,
  `product_id` bigint UNSIGNED NOT NULL,
  `quantity` int NOT NULL DEFAULT 1,
  `created_at` datetime NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `uk_user_product`(`user_id` ASC, `product_id` ASC) USING BTREE,
  INDEX `idx_cart_user`(`user_id` ASC) USING BTREE,
  INDEX `fk_cart_product`(`product_id` ASC) USING BTREE,
  CONSTRAINT `fk_cart_product` FOREIGN KEY (`product_id`) REFERENCES `t_product` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `fk_cart_user` FOREIGN KEY (`user_id`) REFERENCES `user_table` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 7 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of cart_table
-- ----------------------------

-- ----------------------------
-- Table structure for order_item_table
-- ----------------------------
DROP TABLE IF EXISTS `order_item_table`;
CREATE TABLE `order_item_table`  (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `order_id` bigint NOT NULL,
  `product_id` bigint NOT NULL,
  `seller_id` bigint NOT NULL,
  `price` decimal(10, 2) NOT NULL,
  `quantity` int NOT NULL DEFAULT 1,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 5 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of order_item_table
-- ----------------------------
INSERT INTO `order_item_table` VALUES (1, 1, 271, 0, 39.00, 1);
INSERT INTO `order_item_table` VALUES (2, 2, 275, 0, 15.00, 3);
INSERT INTO `order_item_table` VALUES (3, 3, 275, 0, 15.00, 4);
INSERT INTO `order_item_table` VALUES (4, 4, 19, 2, 69.90, 3);
INSERT INTO `order_item_table` VALUES (5, 5, 32, 2, 49.90, 2);
INSERT INTO `order_item_table` VALUES (6, 5, 192, 2, 19.90, 4);
INSERT INTO `order_item_table` VALUES (8, 6, 2, 2, 39.80, 5);
INSERT INTO `order_item_table` VALUES (9, 6, 10, 2, 118.00, 10);
INSERT INTO `order_item_table` VALUES (10, 6, 35, 2, 1280.00, 2);
INSERT INTO `order_item_table` VALUES (11, 6, 49, 2, 88.00, 100);

-- ----------------------------
-- Table structure for order_table
-- ----------------------------
DROP TABLE IF EXISTS `order_table`;
CREATE TABLE `order_table`  (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `user_id` bigint NOT NULL,
  `status` int NOT NULL DEFAULT 0,
  `address` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `created_at` datetime NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 5 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of order_table
-- ----------------------------
INSERT INTO `order_table` VALUES (1, 1, 0, '广州商学院', '2025-12-22 22:37:24');
INSERT INTO `order_table` VALUES (2, 1, 0, '广州商学院', '2025-12-22 22:43:18');
INSERT INTO `order_table` VALUES (3, 1, 0, '广州商学院', '2025-12-22 22:47:45');
INSERT INTO `order_table` VALUES (4, 1, 2, '广州商学院', '2025-12-22 22:49:01');
INSERT INTO `order_table` VALUES (5, 1, 2, '广州商学院', '2025-12-24 19:09:20');
INSERT INTO `order_table` VALUES (6, 1, 2, '广州商学院', '2025-12-24 20:40:04');

-- ----------------------------
-- Table structure for product_table
-- ----------------------------
DROP TABLE IF EXISTS `product_table`;
CREATE TABLE `product_table`  (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `seller_id` bigint NOT NULL,
  `name` varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `region` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `price` decimal(10, 2) NOT NULL DEFAULT 0.00,
  `stock` int NOT NULL DEFAULT 0,
  `description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL,
  `image_url` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `created_at` datetime NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of product_table
-- ----------------------------

-- ----------------------------
-- Table structure for t_product
-- ----------------------------
DROP TABLE IF EXISTS `t_product`;
CREATE TABLE `t_product`  (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT COMMENT '主键，自增',
  `name` varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '商品名称',
  `category` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '类别',
  `region` varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '产地（用于地图展示与筛选）',
  `cover_img` varchar(512) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '封面图片地址（可选）',
  `farmer_story` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL COMMENT '农户故事（文本）',
  `price` double NULL DEFAULT NULL,
  `stock` int NOT NULL DEFAULT 0 COMMENT '库存',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `idx_category`(`category` ASC) USING BTREE,
  INDEX `idx_region`(`region` ASC) USING BTREE,
  INDEX `idx_name`(`name` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 277 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '中国特产商品表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of t_product
-- ----------------------------
INSERT INTO `t_product` VALUES (1, '烟台红富士苹果', '水果', '山东省 烟台市', 'https://example.com/img/yantai_apple.jpg', '我们在丘陵果园坚持疏花疏果，用草生栽培减少化肥依赖，秋天分批采摘只挑成熟果。', 29.9, 520);
INSERT INTO `t_product` VALUES (2, '赣南脐橙', '水果', '江西省 赣州市', 'https://example.com/img/gannan_orange.jpg', '果园多为红壤丘陵地，雨后及时排水控裂果；每年冬季修剪，保证来年透光与糖度。', 39.8, 425);
INSERT INTO `t_product` VALUES (3, '阿克苏冰糖心苹果', '水果', '新疆维吾尔自治区 阿克苏地区', 'https://example.com/img/aksu_apple.jpg', '昼夜温差大让果子慢慢积糖，我们用滴灌精细控水，采后低温短储直发。', 49.9, 260);
INSERT INTO `t_product` VALUES (4, '库尔勒香梨', '水果', '新疆维吾尔自治区 巴音郭楞州 库尔勒市', 'https://example.com/img/korla_pear.jpg', '老梨园以有机肥改土，春季人工授粉提高坐果率，成熟后分级挑选发货。', 45, 300);
INSERT INTO `t_product` VALUES (5, '攀枝花凯特芒果', '水果', '四川省 攀枝花市', 'https://example.com/img/pzh_mango.jpg', '金沙江干热河谷光照足，我们采用套袋减少虫斑，分批采摘保证香气。', 58, 180);
INSERT INTO `t_product` VALUES (6, '蒲江猕猴桃', '水果', '四川省 成都市 蒲江县', 'https://example.com/img/pujiang_kiwi.jpg', '棚架栽培便于管理，花期控负载，采后预冷锁鲜，酸甜平衡更稳定。', 42, 240);
INSERT INTO `t_product` VALUES (7, '西湖龙井（明前）', '茶叶', '浙江省 杭州市 西湖区', 'https://example.com/img/xihu_longjing.jpg', '我们只采一芽一叶，手工摊青、杀青、辉锅，火候全靠师傅手感。', 168, 90);
INSERT INTO `t_product` VALUES (8, '安溪铁观音', '茶叶', '福建省 泉州市 安溪县', 'https://example.com/img/anxi_tgy.jpg', '山场云雾多，做青看天做茶；轻焙保兰花香，回甘更耐泡。', 128, 140);
INSERT INTO `t_product` VALUES (9, '祁门红茶', '茶叶', '安徽省 黄山市 祁门县', 'https://example.com/img/qimen_blacktea.jpg', '高山小叶种香气细，我们坚持传统工艺，蜜香与花果香更突出。', 99, 210);
INSERT INTO `t_product` VALUES (10, '普洱熟茶（云南勐海）', '茶叶', '云南省 西双版纳州 勐海县', 'https://example.com/img/menghai_puer.jpg', '渥堆发酵控温控湿，陈香干净；压饼后仓储通风，越放越醇。', 118, 150);
INSERT INTO `t_product` VALUES (11, '武夷岩茶·肉桂', '茶叶', '福建省 南平市 武夷山市', 'https://example.com/img/wuyi_rougui.jpg', '岩韵来自山场与火工，足火慢焙让桂皮香更稳，汤感更厚。', 158, 110);
INSERT INTO `t_product` VALUES (12, '宁夏枸杞（中宁）', '干货', '宁夏回族自治区 中卫市 中宁县', 'https://example.com/img/zhongning_gouqi.jpg', '我们早晨采摘，低温烘干保色保甜；筛选去杂后真空封装。', 59.9, 380);
INSERT INTO `t_product` VALUES (13, '陇南花椒', '干货', '甘肃省 陇南市', 'https://example.com/img/longnan_huajiao.jpg', '山地梯田种植，采椒后阴干慢脱水，麻香更正。', 46, 250);
INSERT INTO `t_product` VALUES (14, '东北黑木耳', '干货', '黑龙江省 牡丹江市', 'https://example.com/img/heilongjiang_muer.jpg', '椴木栽培周期更长，耳片厚实；采后晒干，泡发率高。', 39.9, 420);
INSERT INTO `t_product` VALUES (15, '福建古田银耳', '干货', '福建省 宁德市 古田县', 'https://example.com/img/gutian_yiner.jpg', '标准化菌房控温控湿，朵型完整；烘干后锁住胶质。', 52, 260);
INSERT INTO `t_product` VALUES (16, '临安山核桃', '坚果', '浙江省 杭州市 临安区', 'https://example.com/img/linan_hickory.jpg', '秋季山林采收，低温烘焙不焦苦；分级挑选去瘪果。', 88, 190);
INSERT INTO `t_product` VALUES (17, '阿坝牦牛肉干（风干）', '肉类熟食', '四川省 阿坝州', 'https://example.com/img/aba_beefjerky.jpg', '高海拔放牧牦牛，传统风干工艺少添加，肉香更浓。', 76, 220);
INSERT INTO `t_product` VALUES (18, '五常大米', '粮油', '黑龙江省 哈尔滨市 五常市', 'https://example.com/img/wuchang_rice.jpg', '黑土地种植，收割后低温仓储；米香明显，蒸煮更软糯。', 79.9, 300);
INSERT INTO `t_product` VALUES (19, '盘锦大米', '粮油', '辽宁省 盘锦市', 'https://example.com/img/panjin_rice.jpg', '稻田与湿地相邻，水质较好；精选抛光，出米率稳定。', 69.9, 260);
INSERT INTO `t_product` VALUES (20, '金龙鱼芝麻香油（手工小作坊款）', '粮油', '河南省 驻马店市', NULL, '村里沿用石磨芝麻与低温压榨，香气更足；每批小量生产。', 35, 150);
INSERT INTO `t_product` VALUES (21, '郫县豆瓣酱', '调味', '四川省 成都市 郫都区', 'https://example.com/img/pixian_douban.jpg', '日晒夜露发酵，时间换来酱香；炒菜红亮提味。', 22.5, 600);
INSERT INTO `t_product` VALUES (22, '镇江香醋', '调味', '江苏省 镇江市', 'https://example.com/img/zhenjiang_vinegar.jpg', '固态发酵后陈酿，酸而不刺；适合蘸食与凉拌。', 18.8, 520);
INSERT INTO `t_product` VALUES (23, '老干妈风味辣椒酱（贵州风味）', '调味', '贵州省 贵阳市', NULL, '我们参考贵州糟辣椒思路做复合辣酱，突出香辣与颗粒感。', 16.9, 800);
INSERT INTO `t_product` VALUES (24, '涪陵榨菜', '酱菜', '重庆市 涪陵区', 'https://example.com/img/fuling_zhacai.jpg', '青菜头腌制脱水后分段发酵，脆爽咸香，下饭百搭。', 12.9, 900);
INSERT INTO `t_product` VALUES (25, '稻香村京式糕点礼盒', '糕点', '北京市 东城区', 'https://example.com/img/daoxiangcun.jpg', '师傅每天现烤，控制油糖比例；传统口味更耐吃不腻。', 68, 140);
INSERT INTO `t_product` VALUES (26, '桂花糕（苏式）', '糕点', '江苏省 苏州市', 'https://example.com/img/suzhou_guihua_cake.jpg', '桂花糖渍自制，糯米粉蒸制后压模，清香软糯。', 26.8, 260);
INSERT INTO `t_product` VALUES (27, '云南鲜花饼（玫瑰）', '零食', '云南省 昆明市', 'https://example.com/img/yunnan_flowercake.jpg', '可食用玫瑰低温糖渍，现烤酥皮；花香浓郁不冲。', 33, 320);
INSERT INTO `t_product` VALUES (28, '内蒙古奶酪（原味）', '乳制品', '内蒙古自治区 呼和浩特市', 'https://example.com/img/inner_mongolia_cheese.jpg', '牧区鲜奶慢熬浓缩，成型后自然风干；奶香足、口感更扎实。', 45, 200);
INSERT INTO `t_product` VALUES (29, '绍兴黄酒（花雕风味）', '饮品', '浙江省 绍兴市', 'https://example.com/img/shaoxing_huangjiu.jpg', '糯米酿造后陶坛陈放，温饮更香；做菜去腥提鲜也常用。', 58, 120);
INSERT INTO `t_product` VALUES (30, '舟山带鱼段', '海产', '浙江省 舟山市', 'https://example.com/img/zhoushan_fish.jpg', '近海捕捞后迅速冷冻锁鲜，肉质细嫩；分切包装更省事。', 62, 170);
INSERT INTO `t_product` VALUES (31, '阳澄湖大闸蟹（礼券）', '水产', '江苏省 苏州市 相城区', 'https://example.com/img/yangcheng_crab.jpg', '合作养殖塘口按规格出蟹，活力足；礼券便于节日送礼。', 298, 80);
INSERT INTO `t_product` VALUES (32, '广式腊肠', '腊味', '广东省 广州市', 'https://example.com/img/guangzhou_lachang.jpg', '肥瘦配比控制在黄金比例，低温风干；蒸饭炒菜都很香。', 49.9, 258);
INSERT INTO `t_product` VALUES (33, '宣威火腿', '腊味', '云南省 曲靖市 宣威市', 'https://example.com/img/xuanwei_ham.jpg', '传统自然发酵与风干，咸香醇厚；切片煮汤鲜味明显。', 168, 110);
INSERT INTO `t_product` VALUES (34, '长白山人参（园参）', '滋补', '吉林省 白山市', 'https://example.com/img/changbaishan_ginseng.jpg', '林下园参生长周期更长，采挖后清洗烘干；整支品相更好。', 299, 60);
INSERT INTO `t_product` VALUES (35, '西藏那曲虫草（精选）', '滋补', '西藏自治区 那曲市', NULL, '高海拔地区采集，按规格分级；全程干燥保存以防霉变。', 1280, 13);
INSERT INTO `t_product` VALUES (36, '平谷大桃', '水果', '北京市 平谷区', 'https://example.com/img/pinggu_peach.jpg', '昼夜温差大，果肉细腻香甜，成熟期人工分批采摘。', 39.9, 260);
INSERT INTO `t_product` VALUES (37, '山西老陈醋', '调味', '山西省 太原市', 'https://example.com/img/shanxi_vinegar.jpg', '高粱发酵，陈酿多年，酸香浓郁。', 18, 500);
INSERT INTO `t_product` VALUES (38, '宣化葡萄', '水果', '河北省 张家口市 宣化区', 'https://example.com/img/xuanhua_grape.jpg', '沙地栽培，糖分积累充分，果粒饱满。', 29.8, 300);
INSERT INTO `t_product` VALUES (39, '延边大米', '粮油', '吉林省 延边州', 'https://example.com/img/yanbian_rice.jpg', '寒地水稻生长期长，米香浓。', 72, 220);
INSERT INTO `t_product` VALUES (40, '查干湖胖头鱼', '水产', '吉林省 松原市', 'https://example.com/img/chagan_fish.jpg', '冬捕鲜鱼，肉质紧实。', 128, 90);
INSERT INTO `t_product` VALUES (41, '大连海参（淡干）', '海产', '辽宁省 大连市', 'https://example.com/img/dalian_haishen.jpg', '冷水海域生长，营养丰富。', 398, 60);
INSERT INTO `t_product` VALUES (42, '金华火腿', '腊味', '浙江省 金华市', 'https://example.com/img/jinhua_ham.jpg', '自然风干发酵，香味浓郁。', 188, 120);
INSERT INTO `t_product` VALUES (43, '南汇水蜜桃', '水果', '上海市 浦东新区', 'https://example.com/img/nanhui_peach.jpg', '果肉细软多汁，甜度高。', 45, 200);
INSERT INTO `t_product` VALUES (44, '无锡酱排骨', '熟食', '江苏省 无锡市', 'https://example.com/img/wuxi_ribs.jpg', '甜而不腻，传统红烧工艺。', 56, 180);
INSERT INTO `t_product` VALUES (45, '信阳毛尖', '茶叶', '河南省 信阳市', 'https://example.com/img/xinyang_tea.jpg', '春茶一芽一叶，清香鲜爽。', 118, 140);
INSERT INTO `t_product` VALUES (46, '武昌鱼', '水产', '湖北省 武汉市', 'https://example.com/img/wuchang_fish.jpg', '淡水鱼鲜，肉质细嫩。', 68, 160);
INSERT INTO `t_product` VALUES (47, '湘西腊肉', '腊味', '湖南省 湘西州', 'https://example.com/img/xiangxi_larou.jpg', '柴火烟熏，咸香耐储存。', 52, 230);
INSERT INTO `t_product` VALUES (48, '德庆贡柑', '水果', '广东省 肇庆市 德庆县', 'https://example.com/img/deqing_gan.jpg', '皮薄多汁，清甜爽口。', 36, 300);
INSERT INTO `t_product` VALUES (49, '化州橘红', '滋补', '广东省 茂名市 化州市', 'https://example.com/img/juhong.jpg', '传统中药材，理气润肺。', 88, 20);
INSERT INTO `t_product` VALUES (50, '柳州螺蛳粉（袋装）', '零食', '广西壮族自治区 柳州市', 'https://example.com/img/luosifen.jpg', '酸辣鲜香，地方特色明显。', 19.9, 500);
INSERT INTO `t_product` VALUES (51, '都江堰猕猴桃', '水果', '四川省 成都市 都江堰市', 'https://example.com/img/djy_kiwi.jpg', '高山种植，酸甜平衡。', 42, 210);
INSERT INTO `t_product` VALUES (52, '贵州刺梨干', '零食', '贵州省 安顺市', 'https://example.com/img/cili.jpg', '富含维C，酸甜开胃。', 28, 260);
INSERT INTO `t_product` VALUES (53, '昭通苹果', '水果', '云南省 昭通市', 'https://example.com/img/zhaotong_apple.jpg', '高原日照充足，果香浓。', 33, 280);
INSERT INTO `t_product` VALUES (54, '哈密大枣', '干货', '新疆维吾尔自治区 哈密市', 'https://example.com/img/hami_date.jpg', '日照充足，果肉厚实。', 49.9, 240);
INSERT INTO `t_product` VALUES (55, '青海枸杞', '滋补', '青海省 海西州', 'https://example.com/img/qh_gouqi.jpg', '高原生长，颗粒饱满。', 65, 190);
INSERT INTO `t_product` VALUES (56, '定西马铃薯粉条', '干货', '甘肃省 定西市', 'https://example.com/img/dingxi_fentiao.jpg', '淀粉含量高，口感筋道。', 22, 360);
INSERT INTO `t_product` VALUES (57, '蔚县小米', '粮油', '河北省 张家口市 蔚县', 'https://example.com/img/yuxian_millet.jpg', '高寒地区种植，小米颗粒饱满，熬粥香甜。', 26, 420);
INSERT INTO `t_product` VALUES (58, '沁州黄小米', '粮油', '山西省 长治市 沁县', 'https://example.com/img/qinzhou_millet.jpg', '国家地理标志产品，口感细腻。', 32, 380);
INSERT INTO `t_product` VALUES (59, '五大连池矿泉豆腐', '豆制品', '黑龙江省 黑河市 五大连池市', 'https://example.com/img/wdlc_tofu.jpg', '矿泉水点制，口感嫩滑。', 18, 260);
INSERT INTO `t_product` VALUES (60, '盘锦河蟹', '水产', '辽宁省 盘锦市', 'https://example.com/img/panjin_crab.jpg', '稻田蟹共养，肉质肥美。', 168, 110);
INSERT INTO `t_product` VALUES (61, '黄山烧饼', '糕点', '安徽省 黄山市', 'https://example.com/img/huangshan_bing.jpg', '梅干菜馅，外酥里香。', 15, 500);
INSERT INTO `t_product` VALUES (62, '绍兴梅干菜', '干货', '浙江省 绍兴市', 'https://example.com/img/shaoxing_meigan.jpg', '自然晾晒，咸香耐煮。', 22, 340);
INSERT INTO `t_product` VALUES (63, '连云港紫菜', '海产', '江苏省 连云港市', 'https://example.com/img/lyg_zicai.jpg', '近海养殖，色深味鲜。', 28, 260);
INSERT INTO `t_product` VALUES (64, '洪湖莲藕', '蔬菜', '湖北省 荆州市 洪湖市', 'https://example.com/img/honghu_lotus.jpg', '湖区淤泥深厚，藕节脆甜。', 19.8, 300);
INSERT INTO `t_product` VALUES (65, '常德酱板鸭', '熟食', '湖南省 常德市', 'https://example.com/img/changde_duck.jpg', '香辣入味，风干工艺。', 49, 210);
INSERT INTO `t_product` VALUES (66, '徐闻菠萝', '水果', '广东省 湛江市 徐闻县', 'https://example.com/img/xuwen_pineapple.jpg', '火山土壤种植，甜度高。', 23, 360);
INSERT INTO `t_product` VALUES (67, '海南文昌鸡（风味制品）', '肉类熟食', '海南省 文昌市', 'https://example.com/img/wenchang_chicken.jpg', '肉质细嫩，地方名吃。', 68, 180);
INSERT INTO `t_product` VALUES (68, '宜宾芽菜', '酱菜', '四川省 宜宾市', 'https://example.com/img/yibin_yacai.jpg', '传统发酵腌制，咸香爽脆。', 16, 420);
INSERT INTO `t_product` VALUES (69, '遵义红茶', '茶叶', '贵州省 遵义市', 'https://example.com/img/zunyi_tea.jpg', '高山茶园，汤色红亮。', 96, 150);
INSERT INTO `t_product` VALUES (70, '建水紫陶茶具（工艺品）', '工艺品', '云南省 红河州 建水县', 'https://example.com/img/jianshui_pottery.jpg', '传统手工制作，透气性好。', 128, 80);
INSERT INTO `t_product` VALUES (71, '延安红枣', '干货', '陕西省 延安市', 'https://example.com/img/yanan_date.jpg', '黄土高原日照足，甜度高。', 36, 300);
INSERT INTO `t_product` VALUES (72, '宁夏滩羊肉', '肉类', '宁夏回族自治区 吴忠市', 'https://example.com/img/tanyang.jpg', '肉质细嫩，膻味轻。', 98, 140);
INSERT INTO `t_product` VALUES (73, '青海牦牛酸奶', '乳制品', '青海省 西宁市', 'https://example.com/img/qh_yogurt.jpg', '传统发酵，酸香浓郁。', 18, 260);
INSERT INTO `t_product` VALUES (74, '恩施玉露', '茶叶', '湖北省 恩施州', 'https://example.com/img/enshi_tea.jpg', '蒸青绿茶，清香甘醇。', 138, 120);
INSERT INTO `t_product` VALUES (75, '阿勒泰蜂蜜', '滋补', '新疆维吾尔自治区 阿勒泰地区', 'https://example.com/img/alt_honey.jpg', '高山野花蜜，香味纯正。', 78, 200);
INSERT INTO `t_product` VALUES (76, '六必居酱菜', '酱菜', '北京市 东城区', 'https://example.com/img/bj_liubiju.jpg', '老字号酱菜，咸香爽脆，配粥下饭。', 18.8, 320);
INSERT INTO `t_product` VALUES (77, '门头沟京白梨', '水果', '北京市 门头沟区', 'https://example.com/img/bj_baili.jpg', '山地果园日照足，果肉细甜多汁。', 29.9, 220);
INSERT INTO `t_product` VALUES (78, '密云蜂蜜', '滋补', '北京市 密云区', 'https://example.com/img/bj_miyun_honey.jpg', '山区野花蜜，香气自然，口感清甜。', 66, 180);
INSERT INTO `t_product` VALUES (79, '延庆有机草莓', '水果', '北京市 延庆区', 'https://example.com/img/bj_yq_strawberry.jpg', '冷凉气候栽培，甜度高、果香足。', 39, 200);
INSERT INTO `t_product` VALUES (80, '北京烤鸭（真空装）', '熟食', '北京市 朝阳区', 'https://example.com/img/bj_kaoya.jpg', '传统挂炉工艺风味，开袋即食更方便。', 88, 120);
INSERT INTO `t_product` VALUES (81, '怀柔板栗', '坚果', '北京市 怀柔区', 'https://example.com/img/bj_huairou_chestnut.jpg', '山林散生板栗，粉糯香甜。', 32, 260);
INSERT INTO `t_product` VALUES (82, '牛街酱牛肉', '熟食', '北京市 西城区', 'https://example.com/img/bj_jiangniurou.jpg', '卤制入味，肉质紧实，切片即食。', 58, 150);
INSERT INTO `t_product` VALUES (83, '狗不理包子（速冻）', '熟食', '天津市 和平区', 'https://example.com/img/tj_goubuli.jpg', '经典津味，皮薄馅足，蒸热即食。', 39.9, 240);
INSERT INTO `t_product` VALUES (84, '十八街麻花', '零食', '天津市 河西区', 'https://example.com/img/tj_mahua.jpg', '酥脆香甜，传统手工搓制。', 22.9, 360);
INSERT INTO `t_product` VALUES (85, '耳朵眼炸糕', '糕点', '天津市 南开区', 'https://example.com/img/tj_zhagao.jpg', '糯香软糯，外酥内甜。', 19.8, 280);
INSERT INTO `t_product` VALUES (86, '小站稻', '粮油', '天津市 津南区', 'https://example.com/img/tj_xiaozhan_rice.jpg', '稻香清雅，蒸煮软糯。', 69, 200);
INSERT INTO `t_product` VALUES (87, '沙窝萝卜', '蔬菜', '天津市 西青区', 'https://example.com/img/tj_luobo.jpg', '清甜脆爽，生吃凉拌都合适。', 16.8, 320);
INSERT INTO `t_product` VALUES (88, '津味酱牛肉', '熟食', '天津市 河北区', 'https://example.com/img/tj_jiangniu.jpg', '酱香浓郁，口感紧实。', 49, 160);
INSERT INTO `t_product` VALUES (89, '迁西板栗', '坚果', '河北省 唐山市 迁西县', 'https://example.com/img/he_qianxi_chestnut.jpg', '山地板栗粉糯，适合蒸煮烘烤。', 36, 300);
INSERT INTO `t_product` VALUES (90, '赵县雪花梨', '水果', '河北省 石家庄市 赵县', 'https://example.com/img/he_zhaoxian_pear.jpg', '汁多清甜，口感细腻。', 28.8, 260);
INSERT INTO `t_product` VALUES (91, '衡水老白干（风味）', '饮品', '河北省 衡水市', 'https://example.com/img/he_hengshui.jpg', '地方传统风味饮品，适合礼赠。', 58, 120);
INSERT INTO `t_product` VALUES (92, '保定驴肉火烧（半成品）', '熟食', '河北省 保定市', 'https://example.com/img/he_lvrouhuoshao.jpg', '驴肉卤香浓，复热即食。', 35, 260);
INSERT INTO `t_product` VALUES (93, '承德山楂条', '零食', '河北省 承德市', 'https://example.com/img/he_shanzhatiao.jpg', '酸甜开胃，口感筋道。', 14.9, 420);
INSERT INTO `t_product` VALUES (94, '唐山棋子烧饼', '糕点', '河北省 唐山市', 'https://example.com/img/he_qizi_bing.jpg', '层次分明，咸香耐嚼。', 18, 350);
INSERT INTO `t_product` VALUES (95, '蔚县黄糕（黄米糕）', '主食', '河北省 张家口市 蔚县', 'https://example.com/img/he_huanggao.jpg', '黄米蒸制，软糯香甜。', 16, 300);
INSERT INTO `t_product` VALUES (96, '平遥牛肉', '熟食', '山西省 晋中市 平遥县', 'https://example.com/img/sx_pingyao_niurou.jpg', '卤香浓郁，切片即食。', 68, 180);
INSERT INTO `t_product` VALUES (97, '太谷饼', '糕点', '山西省 晋中市 太谷区', 'https://example.com/img/sx_taigu_bing.jpg', '酥香微甜，传统点心。', 22, 320);
INSERT INTO `t_product` VALUES (98, '忻州莜面', '粮油', '山西省 忻州市', 'https://example.com/img/sx_youmi.jpg', '高寒作物，筋道耐煮。', 19.9, 420);
INSERT INTO `t_product` VALUES (99, '临猗冬枣', '水果', '山西省 运城市 临猗县', 'https://example.com/img/sx_dongzao.jpg', '脆甜多汁，果香明显。', 29, 260);
INSERT INTO `t_product` VALUES (100, '晋南油茶', '饮品', '山西省 运城市', 'https://example.com/img/sx_youcha.jpg', '谷物坚果熬制，香浓暖胃。', 26, 240);
INSERT INTO `t_product` VALUES (101, '运城柿饼', '零食', '山西省 运城市', 'https://example.com/img/sx_shibing.jpg', '自然晾晒，软糯甘甜。', 24.8, 300);
INSERT INTO `t_product` VALUES (102, '科尔沁牛肉干', '肉类熟食', '内蒙古自治区 通辽市', 'https://example.com/img/nmg_niurougan.jpg', '风干少添加，肉香浓。', 78, 220);
INSERT INTO `t_product` VALUES (103, '河套面粉', '粮油', '内蒙古自治区 巴彦淖尔市', 'https://example.com/img/nmg_mianfen.jpg', '小麦品质好，面香足。', 42, 260);
INSERT INTO `t_product` VALUES (104, '锡林郭勒羊肉', '肉类', '内蒙古自治区 锡林郭勒盟', 'https://example.com/img/nmg_yangrou.jpg', '草原放牧，肉质细嫩。', 96, 180);
INSERT INTO `t_product` VALUES (105, '包头黄芪', '滋补', '内蒙古自治区 包头市', 'https://example.com/img/nmg_huangqi.jpg', '道地产区，切片泡水煲汤皆可。', 55, 200);
INSERT INTO `t_product` VALUES (106, '鄂尔多斯黄河鲤鱼（干制）', '水产', '内蒙古自治区 鄂尔多斯市', 'https://example.com/img/nmg_liyu.jpg', '河鲜风味，适合炖煮。', 68, 120);
INSERT INTO `t_product` VALUES (107, '呼伦贝尔蓝莓果酱', '零食', '内蒙古自治区 呼伦贝尔市', 'https://example.com/img/nmg_blueberry_jam.jpg', '冷凉气候果香足，酸甜适口。', 28, 280);
INSERT INTO `t_product` VALUES (108, '丹东草莓', '水果', '辽宁省 丹东市', 'https://example.com/img/ln_dandong_strawberry.jpg', '海洋性气候，果香浓甜。', 45, 200);
INSERT INTO `t_product` VALUES (109, '大连樱桃', '水果', '辽宁省 大连市', 'https://example.com/img/ln_dalian_cherry.jpg', '果粒饱满，酸甜平衡。', 58, 160);
INSERT INTO `t_product` VALUES (110, '沟帮子熏鸡', '熟食', '辽宁省 锦州市 北镇市', 'https://example.com/img/ln_xunji.jpg', '熏香浓郁，肉质紧实。', 42, 240);
INSERT INTO `t_product` VALUES (111, '营口海蜇', '海产', '辽宁省 营口市', 'https://example.com/img/ln_haizhe.jpg', '口感脆爽，凉拌佳。', 39.9, 200);
INSERT INTO `t_product` VALUES (112, '岫岩玉挂件（工艺品）', '工艺品', '辽宁省 鞍山市 岫岩县', 'https://example.com/img/ln_xiuyan_yu.jpg', '地方玉石工艺，适合纪念。', 128, 80);
INSERT INTO `t_product` VALUES (113, '辽阳榛子', '坚果', '辽宁省 辽阳市', 'https://example.com/img/ln_zhenzi.jpg', '坚果香浓，适合烘焙零食。', 36, 260);
INSERT INTO `t_product` VALUES (114, '吉林鹿茸片', '滋补', '吉林省 吉林市', 'https://example.com/img/jl_lurong.jpg', '传统滋补食材，按需泡酒煲汤。', 199, 40);
INSERT INTO `t_product` VALUES (115, '延吉冷面（袋装）', '零食', '吉林省 延边州 延吉市', 'https://example.com/img/jl_lengmian.jpg', '酸甜清爽，复热即食。', 19.9, 360);
INSERT INTO `t_product` VALUES (116, '通化山葡萄汁', '饮品', '吉林省 通化市', 'https://example.com/img/jl_putaozhi.jpg', '山葡萄风味浓郁，酸甜适口。', 28, 220);
INSERT INTO `t_product` VALUES (117, '白城绿豆', '粮油', '吉林省 白城市', 'https://example.com/img/jl_lvdu.jpg', '颗粒饱满，煮粥做糕都好。', 18, 420);
INSERT INTO `t_product` VALUES (118, '松原扶余花生', '干货', '吉林省 松原市 扶余市', 'https://example.com/img/jl_huasheng.jpg', '油香足，口感酥脆。', 22, 380);
INSERT INTO `t_product` VALUES (119, '长白山蓝莓干', '零食', '吉林省 白山市', 'https://example.com/img/jl_lanmei.jpg', '冷凉产区，果酸香明显。', 35, 240);
INSERT INTO `t_product` VALUES (120, '哈尔滨红肠', '熟食', '黑龙江省 哈尔滨市', 'https://example.com/img/hlj_hongchang.jpg', '欧式风味，烟熏香浓。', 38, 300);
INSERT INTO `t_product` VALUES (121, '北安大豆', '粮油', '黑龙江省 黑河市 北安市', 'https://example.com/img/hlj_dadou.jpg', '蛋白含量高，适合豆浆豆腐。', 16, 500);
INSERT INTO `t_product` VALUES (122, '饶河黑蜂蜜', '滋补', '黑龙江省 双鸭山市 饶河县', 'https://example.com/img/hlj_honey.jpg', '林区蜜源丰富，口感醇厚。', 78, 160);
INSERT INTO `t_product` VALUES (123, '伊春榛蘑（干货）', '干货', '黑龙江省 伊春市', 'https://example.com/img/hlj_zhenmo.jpg', '林下菌菇，香味浓郁。', 45, 220);
INSERT INTO `t_product` VALUES (124, '齐齐哈尔烤肉调料', '调味', '黑龙江省 齐齐哈尔市', 'https://example.com/img/hlj_kaorou.jpg', '复合香辛料，烤肉更入味。', 12.9, 600);
INSERT INTO `t_product` VALUES (125, '抚远鳇鱼籽酱（风味）', '海产', '黑龙江省 佳木斯市 抚远市', 'https://example.com/img/hlj_yuzi.jpg', '冷水鱼风味，咸鲜适口。', 98, 80);
INSERT INTO `t_product` VALUES (126, '南翔小笼（速冻）', '熟食', '上海市 嘉定区', 'https://example.com/img/sh_xiaolong.jpg', '皮薄汁多，蒸热即食。', 35, 240);
INSERT INTO `t_product` VALUES (127, '梨膏糖', '零食', '上海市 黄浦区', 'https://example.com/img/sh_ligaotang.jpg', '清甜润口，传统糖果。', 19.9, 360);
INSERT INTO `t_product` VALUES (128, '枫泾丁蹄（卤味）', '熟食', '上海市 金山区', 'https://example.com/img/sh_dingti.jpg', '酱香浓郁，肥而不腻。', 68, 150);
INSERT INTO `t_product` VALUES (129, '奉贤黄桃', '水果', '上海市 奉贤区', 'https://example.com/img/sh_huangtao.jpg', '果肉细腻，甜香明显。', 29.9, 220);
INSERT INTO `t_product` VALUES (130, '崇明老白酒糟卤', '调味', '上海市 崇明区', 'https://example.com/img/sh_zao.jpg', '糟香独特，适合卤味腌制。', 16, 260);
INSERT INTO `t_product` VALUES (131, '青浦茭白', '蔬菜', '上海市 青浦区', 'https://example.com/img/sh_jiaobai.jpg', '水乡种植，脆嫩清甜。', 12.9, 320);
INSERT INTO `t_product` VALUES (132, '南京盐水鸭', '熟食', '江苏省 南京市', 'https://example.com/img/js_yanshuiya.jpg', '咸鲜适口，肉质细嫩。', 58, 220);
INSERT INTO `t_product` VALUES (133, '太湖白虾', '水产', '江苏省 苏州市', 'https://example.com/img/js_baixia.jpg', '鲜甜弹牙，适合清蒸白灼。', 68, 160);
INSERT INTO `t_product` VALUES (134, '盱眙小龙虾（熟制）', '熟食', '江苏省 淮安市 盱眙县', 'https://example.com/img/js_xiaolongxia.jpg', '麻辣鲜香，开袋即食。', 79, 140);
INSERT INTO `t_product` VALUES (135, '苏州碧螺春', '茶叶', '江苏省 苏州市 吴中区', 'https://example.com/img/js_biluochun.jpg', '春茶鲜爽，花果香明显。', 138, 120);
INSERT INTO `t_product` VALUES (136, '扬州狮子头（半成品）', '熟食', '江苏省 扬州市', 'https://example.com/img/js_shizitou.jpg', '肉香浓郁，复热即食。', 39, 260);
INSERT INTO `t_product` VALUES (137, '江都酱菜', '酱菜', '江苏省 扬州市 江都区', 'https://example.com/img/js_jiangcai.jpg', '传统腌制，脆爽下饭。', 12, 420);
INSERT INTO `t_product` VALUES (138, '连云港海苔夹心', '零食', '江苏省 连云港市', 'https://example.com/img/js_haitai.jpg', '海苔脆香，夹心甜咸适口。', 16.9, 500);
INSERT INTO `t_product` VALUES (139, '安吉白茶', '茶叶', '浙江省 湖州市 安吉县', 'https://example.com/img/zj_baicha.jpg', '清鲜回甘，香气清雅。', 168, 90);
INSERT INTO `t_product` VALUES (140, '龙井虾仁（半成品）', '熟食', '浙江省 杭州市', 'https://example.com/img/zj_longjing_xiaren.jpg', '茶香入菜，复热更方便。', 48, 180);
INSERT INTO `t_product` VALUES (141, '嵊州香榧', '坚果', '浙江省 绍兴市 嵊州市', 'https://example.com/img/zj_xiangfei.jpg', '坚果香浓，口感酥脆。', 88, 140);
INSERT INTO `t_product` VALUES (142, '衢州鸭头', '熟食', '浙江省 衢州市', 'https://example.com/img/zj_yatou.jpg', '卤香浓郁，微辣入味。', 29.9, 260);
INSERT INTO `t_product` VALUES (143, '龙泉青瓷（工艺品）', '工艺品', '浙江省 丽水市 龙泉市', 'https://example.com/img/zj_qingci.jpg', '传统瓷艺，釉色温润。', 199, 60);
INSERT INTO `t_product` VALUES (144, '温州鱼丸', '熟食', '浙江省 温州市', 'https://example.com/img/zj_yuwan.jpg', 'Q弹鲜香，煮汤火锅都合适。', 25, 320);
INSERT INTO `t_product` VALUES (145, '台州杨梅', '水果', '浙江省 台州市 仙居县', 'https://example.com/img/zj_yangmei.jpg', '酸甜多汁，果香浓郁。', 45, 180);
INSERT INTO `t_product` VALUES (146, '六安瓜片', '茶叶', '安徽省 六安市', 'https://example.com/img/ah_guapian.jpg', '清香鲜爽，耐泡回甘。', 128, 140);
INSERT INTO `t_product` VALUES (147, '砀山酥梨', '水果', '安徽省 宿州市 砀山县', 'https://example.com/img/ah_suli.jpg', '清甜多汁，果香自然。', 26.8, 260);
INSERT INTO `t_product` VALUES (148, '符离集烧鸡', '熟食', '安徽省 宿州市 埇桥区', 'https://example.com/img/ah_shaiji.jpg', '卤香入味，肉质紧实。', 46, 200);
INSERT INTO `t_product` VALUES (149, '徽州臭鳜鱼（风味制品）', '熟食', '安徽省 黄山市 徽州区', 'https://example.com/img/ah_guixian.jpg', '发酵风味，蒸煎皆宜。', 79, 120);
INSERT INTO `t_product` VALUES (150, '芜湖铁画（工艺品）', '工艺品', '安徽省 芜湖市', 'https://example.com/img/ah_tiehua.jpg', '锻打成形，富有地方特色。', 158, 80);
INSERT INTO `t_product` VALUES (151, '太和贡椿（香椿酱）', '调味', '安徽省 阜阳市 太和县', 'https://example.com/img/ah_xiangchun.jpg', '香椿风味浓，拌面拌饭都好。', 19.9, 300);
INSERT INTO `t_product` VALUES (152, '福鼎白茶', '茶叶', '福建省 宁德市 福鼎市', 'https://example.com/img/fj_baicha.jpg', '清甜回甘，香气柔和。', 158, 110);
INSERT INTO `t_product` VALUES (153, '平和琯溪蜜柚', '水果', '福建省 漳州市 平和县', 'https://example.com/img/fj_miyou.jpg', '果肉细嫩，清甜多汁。', 32, 240);
INSERT INTO `t_product` VALUES (154, '连城地瓜干', '零食', '福建省 龙岩市 连城县', 'https://example.com/img/fj_diguagan.jpg', '自然烘晒，甜糯耐嚼。', 22, 340);
INSERT INTO `t_product` VALUES (155, '福州鱼丸', '熟食', '福建省 福州市', 'https://example.com/img/fj_yuwan.jpg', 'Q弹鲜香，煮汤火锅皆宜。', 26, 320);
INSERT INTO `t_product` VALUES (156, '沙县拌面（半成品）', '主食', '福建省 三明市 沙县区', 'https://example.com/img/fj_banmian.jpg', '面条劲道，花生酱香浓。', 16.9, 420);
INSERT INTO `t_product` VALUES (157, '厦门馅饼', '糕点', '福建省 厦门市', 'https://example.com/img/fj_xianbing.jpg', '酥皮多层，馅香不腻。', 18.8, 350);
INSERT INTO `t_product` VALUES (158, '莆田桂圆干', '干货', '福建省 莆田市', 'https://example.com/img/fj_guiyuan.jpg', '果肉厚实，甜香浓郁。', 39, 260);
INSERT INTO `t_product` VALUES (159, '南丰蜜桔', '水果', '江西省 抚州市 南丰县', 'https://example.com/img/jx_miju.jpg', '皮薄汁多，酸甜适口。', 29.9, 260);
INSERT INTO `t_product` VALUES (160, '婺源绿茶', '茶叶', '江西省 上饶市 婺源县', 'https://example.com/img/jx_lvcha.jpg', '清香鲜爽，回甘明显。', 98, 160);
INSERT INTO `t_product` VALUES (161, '景德镇青花瓷（工艺品）', '工艺品', '江西省 景德镇市', 'https://example.com/img/jx_ciqi.jpg', '瓷都工艺，釉色雅致。', 199, 60);
INSERT INTO `t_product` VALUES (162, '鄱阳湖银鱼干', '干货', '江西省 上饶市 鄱阳县', 'https://example.com/img/jx_yinyu.jpg', '湖鲜风味，煲汤更鲜。', 58, 120);
INSERT INTO `t_product` VALUES (163, '萍乡腊肉', '腊味', '江西省 萍乡市', 'https://example.com/img/jx_larou.jpg', '烟熏风味，咸香耐存。', 49.9, 240);
INSERT INTO `t_product` VALUES (164, '吉安豆豉辣酱', '调味', '江西省 吉安市', 'https://example.com/img/jx_douchi.jpg', '豆豉香浓，微辣提味。', 15, 520);
INSERT INTO `t_product` VALUES (165, '章丘大葱', '蔬菜', '山东省 济南市 章丘区', 'https://example.com/img/sd_dacong.jpg', '葱白长、辛香足，适合爆香提味。', 12.9, 600);
INSERT INTO `t_product` VALUES (166, '德州扒鸡', '熟食', '山东省 德州市', 'https://example.com/img/sd_paji.jpg', '卤香浓郁，肉质酥烂。', 49, 260);
INSERT INTO `t_product` VALUES (167, '莱阳梨', '水果', '山东省 烟台市 莱阳市', 'https://example.com/img/sd_laiyang_pear.jpg', '清甜多汁，口感细腻。', 28, 240);
INSERT INTO `t_product` VALUES (168, '日照绿茶', '茶叶', '山东省 日照市', 'https://example.com/img/sd_rizhao_tea.jpg', '海风茶园，香气清爽。', 118, 150);
INSERT INTO `t_product` VALUES (169, '胶东海带', '海产', '山东省 威海市', 'https://example.com/img/sd_haidai.jpg', '近海养殖，肉厚鲜香。', 22, 380);
INSERT INTO `t_product` VALUES (170, '临沂煎饼', '主食', '山东省 临沂市', 'https://example.com/img/sd_jianbing.jpg', '薄而韧，耐储存，百搭。', 19.9, 420);
INSERT INTO `t_product` VALUES (171, '潍坊萝卜干', '干货', '山东省 潍坊市', 'https://example.com/img/sd_luobogan.jpg', '晒制脱水，脆爽咸香。', 16, 500);
INSERT INTO `t_product` VALUES (172, '道口烧鸡', '熟食', '河南省 新乡市 滑县', 'https://example.com/img/hn_shaiji.jpg', '卤香入味，肉质细嫩。', 52, 240);
INSERT INTO `t_product` VALUES (173, '新郑红枣', '干货', '河南省 郑州市 新郑市', 'https://example.com/img/hn_hongzao.jpg', '枣香浓郁，肉厚甜润。', 28, 360);
INSERT INTO `t_product` VALUES (174, '焦作怀山药', '滋补', '河南省 焦作市', 'https://example.com/img/hn_huai_shanyao.jpg', '道地产区，粉糯适合煲汤。', 36, 260);
INSERT INTO `t_product` VALUES (175, '西峡香菇', '干货', '河南省 南阳市 西峡县', 'https://example.com/img/hn_xianggu.jpg', '菌盖厚实，香气浓。', 45, 220);
INSERT INTO `t_product` VALUES (176, '开封花生糕', '糕点', '河南省 开封市', 'https://example.com/img/hn_huashenggao.jpg', '花生香浓，口感酥软。', 18.8, 420);
INSERT INTO `t_product` VALUES (177, '郑州烩面（半成品）', '主食', '河南省 郑州市', 'https://example.com/img/hn_huimian.jpg', '汤底浓香，复热即食。', 16.9, 520);
INSERT INTO `t_product` VALUES (178, '孝感麻糖', '零食', '湖北省 孝感市', 'https://example.com/img/hb_matang.jpg', '芝麻香浓，酥脆不粘牙。', 16.9, 480);
INSERT INTO `t_product` VALUES (179, '潜江小龙虾（熟制）', '熟食', '湖北省 潜江市', 'https://example.com/img/hb_qianjiang_xiaolongxia.jpg', '麻辣鲜香，开袋即食。', 88, 150);
INSERT INTO `t_product` VALUES (180, '随州香菇', '干货', '湖北省 随州市', 'https://example.com/img/hb_suizhou_mushroom.jpg', '肉厚香浓，煲汤更鲜。', 46, 220);
INSERT INTO `t_product` VALUES (181, '宜昌蜜桔', '水果', '湖北省 宜昌市', 'https://example.com/img/hb_yichang_miju.jpg', '果香清甜，汁多爽口。', 25, 260);
INSERT INTO `t_product` VALUES (182, '襄阳牛肉面（调理包）', '主食', '湖北省 襄阳市', 'https://example.com/img/hb_niuroumian.jpg', '汤底醇厚，复热即食。', 19.9, 420);
INSERT INTO `t_product` VALUES (183, '荆州鱼糕', '熟食', '湖北省 荆州市', 'https://example.com/img/hb_yugao.jpg', '口感细嫩，蒸煮皆宜。', 28, 260);
INSERT INTO `t_product` VALUES (184, '长沙臭豆腐（风味）', '零食', '湖南省 长沙市', 'https://example.com/img/hnn_choudoufu.jpg', '外脆里嫩，香辣开胃。', 16.9, 500);
INSERT INTO `t_product` VALUES (185, '安化黑茶', '茶叶', '湖南省 益阳市 安化县', 'https://example.com/img/hnn_heicha.jpg', '陈香醇厚，耐泡回甘。', 138, 120);
INSERT INTO `t_product` VALUES (186, '靖州杨梅干', '零食', '湖南省 怀化市 靖州县', 'https://example.com/img/hnn_yangmei.jpg', '酸甜开胃，果香浓。', 22, 360);
INSERT INTO `t_product` VALUES (187, '东江鱼（鱼干）', '水产', '湖南省 郴州市 资兴市', 'https://example.com/img/hnn_dongjiang_fish.jpg', '小鱼风干，香辣下饭。', 35, 260);
INSERT INTO `t_product` VALUES (188, '湘阴辣椒酱', '调味', '湖南省 岳阳市 湘阴县', 'https://example.com/img/hnn_lajiaojiang.jpg', '香辣浓郁，拌饭拌面提味。', 12.9, 600);
INSERT INTO `t_product` VALUES (189, '洞庭银鱼干', '干货', '湖南省 岳阳市', 'https://example.com/img/hnn_yinyu.jpg', '湖鲜风味，煲汤更鲜。', 58, 150);
INSERT INTO `t_product` VALUES (190, '新会陈皮', '滋补', '广东省 江门市 新会区', 'https://example.com/img/gd_chenpi.jpg', '陈化香气足，泡水煲汤皆宜。', 88, 160);
INSERT INTO `t_product` VALUES (191, '潮汕牛肉丸', '熟食', '广东省 汕头市', 'https://example.com/img/gd_niurouwan.jpg', '手打弹牙，汤煮火锅都好。', 45, 260);
INSERT INTO `t_product` VALUES (192, '顺德双皮奶（粉/预拌）', '乳制品', '广东省 佛山市 顺德区', 'https://example.com/img/gd_shuangpinai.jpg', '奶香浓郁，制作方便。', 19.9, 416);
INSERT INTO `t_product` VALUES (193, '阳江豆豉', '调味', '广东省 阳江市', 'https://example.com/img/gd_douchi.jpg', '豆豉香浓，蒸排骨炒菜都香。', 12, 520);
INSERT INTO `t_product` VALUES (194, '梅州金柚', '水果', '广东省 梅州市', 'https://example.com/img/gd_jinyou.jpg', '果肉清甜，汁多爽口。', 32, 240);
INSERT INTO `t_product` VALUES (195, '湛江沙虫干', '海产', '广东省 湛江市', 'https://example.com/img/gd_shachong.jpg', '海味浓郁，煲汤提鲜。', 98, 120);
INSERT INTO `t_product` VALUES (196, '广宁竹笋干', '干货', '广东省 肇庆市 广宁县', 'https://example.com/img/gd_zhusungan.jpg', '山林竹笋晒干，炖煮更香。', 28, 300);
INSERT INTO `t_product` VALUES (197, '桂林米粉（干米粉）', '主食', '广西壮族自治区 桂林市', 'https://example.com/img/gx_mifen.jpg', '米香足，烫煮后爽滑。', 16.9, 600);
INSERT INTO `t_product` VALUES (198, '融安金桔', '水果', '广西壮族自治区 柳州市 融安县', 'https://example.com/img/gx_jinju.jpg', '酸甜清香，皮薄汁多。', 29, 260);
INSERT INTO `t_product` VALUES (199, '梧州六堡茶', '茶叶', '广西壮族自治区 梧州市', 'https://example.com/img/gx_liubaocha.jpg', '陈香醇厚，回甘耐泡。', 118, 160);
INSERT INTO `t_product` VALUES (200, '横州茉莉花茶', '茶叶', '广西壮族自治区 南宁市 横州市', 'https://example.com/img/gx_moli.jpg', '花香清雅，口感鲜爽。', 68, 220);
INSERT INTO `t_product` VALUES (201, '北海沙虫干', '海产', '广西壮族自治区 北海市', 'https://example.com/img/gx_shachong.jpg', '海味浓，煲汤提鲜。', 88, 140);
INSERT INTO `t_product` VALUES (202, '柳州酸笋', '酱菜', '广西壮族自治区 柳州市', 'https://example.com/img/gx_suansun.jpg', '发酵酸香，嗦粉必备。', 12, 520);
INSERT INTO `t_product` VALUES (203, '桂平腐竹', '干货', '广西壮族自治区 贵港市 桂平市', 'https://example.com/img/gx_fuzhu.jpg', '豆香浓，泡发后口感筋道。', 22, 380);
INSERT INTO `t_product` VALUES (204, '琼中绿橙', '水果', '海南省 琼中县', 'https://example.com/img/hn_green_orange.jpg', '山地种植，果香清甜。', 29.9, 240);
INSERT INTO `t_product` VALUES (205, '万宁东山羊（风味制品）', '肉类熟食', '海南省 万宁市', 'https://example.com/img/hn_dongshan_yang.jpg', '肉质细嫩，风味独特。', 88, 120);
INSERT INTO `t_product` VALUES (206, '海口椰子糖', '零食', '海南省 海口市', 'https://example.com/img/hn_coconut_candy.jpg', '椰香浓郁，甜而不腻。', 16.9, 500);
INSERT INTO `t_product` VALUES (207, '儋州粽子', '主食', '海南省 儋州市', 'https://example.com/img/hn_zongzi.jpg', '糯香足，咸甜口味多样。', 22, 360);
INSERT INTO `t_product` VALUES (208, '陵水圣女果', '水果', '海南省 陵水县', 'https://example.com/img/hn_tomato.jpg', '果皮薄，酸甜可口。', 18, 320);
INSERT INTO `t_product` VALUES (209, '临高烤乳猪（风味）', '熟食', '海南省 临高县', 'https://example.com/img/hn_kaoruzhu.jpg', '皮脆肉香，风味浓。', 99, 80);
INSERT INTO `t_product` VALUES (210, '三亚芒果干', '零食', '海南省 三亚市', 'https://example.com/img/hn_mango_dry.jpg', '果香浓郁，软糯耐嚼。', 26, 420);
INSERT INTO `t_product` VALUES (211, '重庆小面（调料包）', '主食', '重庆市 渝中区', 'https://example.com/img/cq_xiaomian.jpg', '麻辣鲜香，复热即食。', 12.9, 800);
INSERT INTO `t_product` VALUES (212, '合川桃片', '糕点', '重庆市 合川区', 'https://example.com/img/cq_taopian.jpg', '酥松香甜，传统糕点。', 18.8, 500);
INSERT INTO `t_product` VALUES (213, '江津米花糖', '零食', '重庆市 江津区', 'https://example.com/img/cq_mihuatang.jpg', '米香酥脆，甜而不腻。', 16.9, 520);
INSERT INTO `t_product` VALUES (214, '永川秀芽', '茶叶', '重庆市 永川区', 'https://example.com/img/cq_xiuyacha.jpg', '清香鲜爽，回甘明显。', 88, 160);
INSERT INTO `t_product` VALUES (215, '巫山脆李', '水果', '重庆市 巫山县', 'https://example.com/img/cq_cuili.jpg', '脆甜多汁，果香足。', 29.9, 240);
INSERT INTO `t_product` VALUES (216, '城口老腊肉', '腊味', '重庆市 城口县', 'https://example.com/img/cq_larou.jpg', '烟熏风味，咸香耐存。', 58, 200);
INSERT INTO `t_product` VALUES (217, '自贡冷吃兔', '熟食', '四川省 自贡市', 'https://example.com/img/sc_lengchitu.jpg', '麻辣鲜香，开袋即食。', 39.9, 360);
INSERT INTO `t_product` VALUES (218, '乐山甜皮鸭', '熟食', '四川省 乐山市', 'https://example.com/img/sc_tianpiya.jpg', '外皮酥香，甜咸适口。', 58, 200);
INSERT INTO `t_product` VALUES (219, '雅安藏茶', '茶叶', '四川省 雅安市', 'https://example.com/img/sc_zangcha.jpg', '醇厚陈香，适合久煮。', 98, 160);
INSERT INTO `t_product` VALUES (220, '泸州桂圆干', '干货', '四川省 泸州市', 'https://example.com/img/sc_guiyuan.jpg', '肉厚甜香，泡水煲汤皆宜。', 36, 260);
INSERT INTO `t_product` VALUES (221, '成都兔头（卤味）', '熟食', '四川省 成都市', 'https://example.com/img/sc_tutou.jpg', '卤香麻辣，风味十足。', 16.9, 500);
INSERT INTO `t_product` VALUES (222, '广元核桃饼', '糕点', '四川省 广元市', 'https://example.com/img/sc_hetaobing.jpg', '核桃香浓，酥脆可口。', 18.8, 420);
INSERT INTO `t_product` VALUES (223, '眉山泡菜', '酱菜', '四川省 眉山市', 'https://example.com/img/sc_paocai.jpg', '乳酸发酵，酸脆开胃。', 12.9, 600);
INSERT INTO `t_product` VALUES (224, '都匀毛尖', '茶叶', '贵州省 黔南州 都匀市', 'https://example.com/img/gz_maojian.jpg', '清香鲜爽，回甘明显。', 118, 150);
INSERT INTO `t_product` VALUES (225, '赤水竹荪', '干货', '贵州省 遵义市 赤水市', 'https://example.com/img/gz_zhusun.jpg', '菌香清雅，煲汤更鲜。', 88, 120);
INSERT INTO `t_product` VALUES (226, '毕节天麻', '滋补', '贵州省 毕节市', 'https://example.com/img/gz_tianma.jpg', '道地产区，切片煲汤泡水。', 128, 80);
INSERT INTO `t_product` VALUES (227, '黔东南香禾糯', '粮油', '贵州省 黔东南州', 'https://example.com/img/gz_xianghenuo.jpg', '糯香浓，适合蒸饭做糍粑。', 36, 260);
INSERT INTO `t_product` VALUES (228, '兴义薏仁米', '粮油', '贵州省 黔西南州 兴义市', 'https://example.com/img/gz_yiren.jpg', '颗粒均匀，煮粥搭配佳。', 22, 420);
INSERT INTO `t_product` VALUES (229, '凯里酸汤底料', '调味', '贵州省 黔东南州 凯里市', 'https://example.com/img/gz_suantang.jpg', '发酵酸香，煮鱼火锅风味浓。', 16.9, 600);
INSERT INTO `t_product` VALUES (230, '普洱咖啡豆', '饮品', '云南省 普洱市', 'https://example.com/img/yn_coffee.jpg', '高原咖啡，坚果香明显。', 68, 200);
INSERT INTO `t_product` VALUES (231, '云南松茸（干片）', '干货', '云南省 迪庆州 香格里拉市', 'https://example.com/img/yn_songrong.jpg', '山林菌菇，香气浓郁。', 158, 60);
INSERT INTO `t_product` VALUES (232, '大理乳扇', '乳制品', '云南省 大理州 大理市', 'https://example.com/img/yn_rushan.jpg', '奶香浓，煎烤更香。', 22, 300);
INSERT INTO `t_product` VALUES (233, '丽江腊排骨', '腊味', '云南省 丽江市', 'https://example.com/img/yn_lapaigu.jpg', '风干腌制，咸香耐煮。', 69, 180);
INSERT INTO `t_product` VALUES (234, '腾冲饵丝', '主食', '云南省 保山市 腾冲市', 'https://example.com/img/yn_ersi.jpg', '米香足，烫煮后爽滑。', 12.9, 600);
INSERT INTO `t_product` VALUES (235, '元阳红米', '粮油', '云南省 红河州 元阳县', 'https://example.com/img/yn_hongmi.jpg', '梯田种植，米香独特。', 39, 260);
INSERT INTO `t_product` VALUES (236, '西双版纳菠萝蜜干', '零食', '云南省 西双版纳州 景洪市', 'https://example.com/img/yn_boluomi.jpg', '热带果香浓，软糯耐嚼。', 26, 420);
INSERT INTO `t_product` VALUES (237, '青稞糌粑', '粮油', '西藏自治区 拉萨市', 'https://example.com/img/xz_zanba.jpg', '青稞炒粉，香浓耐饱。', 22, 380);
INSERT INTO `t_product` VALUES (238, '昌都酥油', '乳制品', '西藏自治区 昌都市', 'https://example.com/img/xz_suyou.jpg', '奶香浓郁，做酥油茶常用。', 48, 200);
INSERT INTO `t_product` VALUES (239, '山南藏红花（风味）', '滋补', '西藏自治区 山南市', 'https://example.com/img/xz_zanghonghua.jpg', '用量少，泡水煲汤皆可。', 128, 80);
INSERT INTO `t_product` VALUES (240, '林芝松茸（干片）', '干货', '西藏自治区 林芝市', 'https://example.com/img/xz_songrong.jpg', '高海拔林区菌菇，香气足。', 168, 50);
INSERT INTO `t_product` VALUES (241, '拉萨牦牛肉干', '肉类熟食', '西藏自治区 拉萨市', 'https://example.com/img/xz_niurougan.jpg', '风干少添加，肉香浓。', 88, 160);
INSERT INTO `t_product` VALUES (242, '日喀则青稞面', '粮油', '西藏自治区 日喀则市', 'https://example.com/img/xz_qingkemian.jpg', '适合做面食和糌粑，口感独特。', 19.9, 420);
INSERT INTO `t_product` VALUES (243, '西安肉夹馍（半成品）', '主食', '陕西省 西安市', 'https://example.com/img/sn_roujiamo.jpg', '馍香肉香，复热即食。', 16.9, 600);
INSERT INTO `t_product` VALUES (244, '岐山臊子面（调理包）', '主食', '陕西省 宝鸡市 岐山县', 'https://example.com/img/sn_saozimian.jpg', '酸香开胃，汤底浓。', 19.9, 520);
INSERT INTO `t_product` VALUES (245, '汉中仙毫', '茶叶', '陕西省 汉中市', 'https://example.com/img/sn_xianhao.jpg', '高山茶园，清香鲜爽。', 118, 140);
INSERT INTO `t_product` VALUES (246, '洛川苹果', '水果', '陕西省 延安市 洛川县', 'https://example.com/img/sn_luochuan_apple.jpg', '高原日照足，果香浓。', 39, 220);
INSERT INTO `t_product` VALUES (247, '秦岭蜂蜜', '滋补', '陕西省 西安市 周至县', 'https://example.com/img/sn_honey.jpg', '山林蜜源丰富，口感醇厚。', 78, 160);
INSERT INTO `t_product` VALUES (248, '榆林羊肉', '肉类', '陕西省 榆林市', 'https://example.com/img/sn_yulin_yangrou.jpg', '肉质细嫩，膻味轻。', 98, 120);
INSERT INTO `t_product` VALUES (249, '韩城花椒油', '调味', '陕西省 渭南市 韩城市', 'https://example.com/img/sn_huajiao_oil.jpg', '麻香浓郁，拌菜蘸食提味。', 22, 320);
INSERT INTO `t_product` VALUES (250, '兰州百合', '滋补', '甘肃省 兰州市', 'https://example.com/img/gs_baihe.jpg', '甜糯清香，煲汤熬粥皆宜。', 39, 260);
INSERT INTO `t_product` VALUES (251, '静宁苹果', '水果', '甘肃省 平凉市 静宁县', 'https://example.com/img/gs_jingning_apple.jpg', '高原产区，口感脆甜。', 36, 220);
INSERT INTO `t_product` VALUES (252, '敦煌葡萄干', '干货', '甘肃省 酒泉市 敦煌市', 'https://example.com/img/gs_putaogan.jpg', '日照充足，甜度高。', 28, 320);
INSERT INTO `t_product` VALUES (253, '天水呱呱（半成品）', '主食', '甘肃省 天水市', 'https://example.com/img/gs_guagua.jpg', '豌豆制品，口感细滑。', 12.9, 500);
INSERT INTO `t_product` VALUES (254, '武威凉皮（调料包）', '主食', '甘肃省 武威市', 'https://example.com/img/gs_liangpi.jpg', '酸辣开胃，复热即食。', 12.9, 600);
INSERT INTO `t_product` VALUES (255, '临夏牦牛肉干', '肉类熟食', '甘肃省 临夏州', 'https://example.com/img/gs_niurougan.jpg', '风干工艺，肉香浓郁。', 86, 160);
INSERT INTO `t_product` VALUES (256, '柴达木藜麦', '粮油', '青海省 海西州 德令哈市', 'https://example.com/img/qh_limai.jpg', '高原作物，口感Q弹。', 36, 260);
INSERT INTO `t_product` VALUES (257, '门源油菜蜂蜜', '滋补', '青海省 海北州 门源县', 'https://example.com/img/qh_honey.jpg', '花香浓郁，口感清甜。', 72, 180);
INSERT INTO `t_product` VALUES (258, '互助青稞', '粮油', '青海省 海东市 互助县', 'https://example.com/img/qh_qingke.jpg', '适合做糌粑和青稞粥。', 22, 380);
INSERT INTO `t_product` VALUES (259, '青海湖裸鲤（加工品）', '水产', '青海省 海北州', 'https://example.com/img/qh_luoli.jpg', '高原湖鲜风味，适合炖煮。', 68, 90);
INSERT INTO `t_product` VALUES (260, '玉树牦牛肉干', '肉类熟食', '青海省 玉树州', 'https://example.com/img/qh_yushu_niurougan.jpg', '风干少添加，肉香浓。', 88, 140);
INSERT INTO `t_product` VALUES (261, '西宁甜醅（风味）', '饮品', '青海省 西宁市', 'https://example.com/img/qh_tianpei.jpg', '青稞发酵甜香，冰镇更佳。', 12, 420);
INSERT INTO `t_product` VALUES (262, '灵武长枣', '干货', '宁夏回族自治区 银川市 灵武市', 'https://example.com/img/nx_changzao.jpg', '枣肉厚甜，耐储存。', 32, 260);
INSERT INTO `t_product` VALUES (263, '吴忠八宝茶', '饮品', '宁夏回族自治区 吴忠市', 'https://example.com/img/nx_babaocha.jpg', '枸杞红枣桂圆搭配，香甜暖胃。', 22, 320);
INSERT INTO `t_product` VALUES (264, '固原马铃薯', '蔬菜', '宁夏回族自治区 固原市', 'https://example.com/img/nx_potato.jpg', '淀粉足，口感绵密。', 12.9, 500);
INSERT INTO `t_product` VALUES (265, '泾源黄牛肉', '肉类', '宁夏回族自治区 固原市 泾源县', 'https://example.com/img/nx_niurou.jpg', '肉质细嫩，适合炖煮。', 98, 120);
INSERT INTO `t_product` VALUES (266, '贺兰山葡萄汁', '饮品', '宁夏回族自治区 银川市', 'https://example.com/img/nx_putaozhi.jpg', '果香浓郁，酸甜适口。', 28, 200);
INSERT INTO `t_product` VALUES (267, '盐池荞麦面', '粮油', '宁夏回族自治区 吴忠市 盐池县', 'https://example.com/img/nx_qiaomian.jpg', '面香足，适合做凉面热汤面。', 18, 380);
INSERT INTO `t_product` VALUES (268, '吐鲁番葡萄干', '干货', '新疆维吾尔自治区 吐鲁番市', 'https://example.com/img/xj_putaogan.jpg', '日照充足，甜度高。', 36, 320);
INSERT INTO `t_product` VALUES (269, '新疆巴旦木', '坚果', '新疆维吾尔自治区 阿克苏地区', 'https://example.com/img/xj_badanmu.jpg', '坚果香浓，口感酥脆。', 58, 240);
INSERT INTO `t_product` VALUES (270, '喀什石榴', '水果', '新疆维吾尔自治区 喀什地区', 'https://example.com/img/xj_shiliu.jpg', '籽粒饱满，酸甜多汁。', 45, 200);
INSERT INTO `t_product` VALUES (271, '天山雪菊', '茶饮', '新疆维吾尔自治区 昌吉州', 'https://example.com/img/xj_xueju.jpg', '花香清雅，泡水清润。', 39, 260);
INSERT INTO `t_product` VALUES (272, '和田红枣', '干货', '新疆维吾尔自治区 和田地区', 'https://example.com/img/xj_hongzao.jpg', '枣肉厚甜，耐储存。', 42, 240);
INSERT INTO `t_product` VALUES (273, '昌吉面粉', '粮油', '新疆维吾尔自治区 昌吉州 昌吉市', 'https://example.com/img/xj_mianfen.jpg', '麦香足，适合面食烘焙。', 39, 260);
INSERT INTO `t_product` VALUES (274, '伊犁薰衣草香包（工艺品）', '工艺品', '新疆维吾尔自治区 伊犁州 伊宁市', 'https://example.com/img/xj_xunyicao.jpg', '香气清新，具有地方特色。', 18.8, 300);
INSERT INTO `t_product` VALUES (275, '高州荔枝', '水果', '广东省 茂名市 高州市', NULL, NULL, 15, 1100);

-- ----------------------------
-- Table structure for user_table
-- ----------------------------
DROP TABLE IF EXISTS `user_table`;
CREATE TABLE `user_table`  (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `username` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `password` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `role` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `enabled` tinyint NOT NULL DEFAULT 1,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `username`(`username` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 4 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of user_table
-- ----------------------------
INSERT INTO `user_table` VALUES (1, 'user1', '{noop}123456', 'ROLE_USER', 1);
INSERT INTO `user_table` VALUES (2, 'seller1', '{noop}123456', 'ROLE_SELLER', 1);
INSERT INTO `user_table` VALUES (3, 'admin1', '{noop}123456', 'ROLE_ADMIN', 1);
INSERT INTO `user_table` VALUES (4, 'user2', '{bcrypt}$2a$10$3SZJopqYiVpYz0TKJfXAD.CDhi/CwMaQhK1tygLqaCjbKQO2SgJCG', 'ROLE_USER', 1);

SET FOREIGN_KEY_CHECKS = 1;
