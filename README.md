# 助农平台搭建与验收文档

## 项目概览
- 技术栈：Spring Boot 3.3.x、Spring Web、Thymeleaf、Spring Security、MyBatis、MySQL、Lombok（可选）。
- 包结构：`com.student.agri`，包含 `config/`、`controller/`、`entity/`、`service/`，启动类 `AgriApplication`。
- 资源结构：`resources/mapper/`、`static/css|js|images|map/`、`templates/common|admin|user/`、`error.html`。

## 关键文件
- 依赖：`pom.xml`
- 启动：`src/main/java/com/student/agri/AgriApplication.java`
- 安全配置：`src/main/java/com/student/agri/config/SecurityConfig.java`
  - 放行：`/`、`/login`、`/css/**`、`/js/**`、`/images/**`、`/map/**`、`/api/products/**`
  - 角色：`/seller/**` → SELLER；`/admin/**` 与 `/api/admin/**` → ADMIN；其余需登录
  - 表单登录 `/login`，默认 SavedRequest 回跳
  - JDBC 用户查询：`user_table`
- 控制器：
  - `PageController`：`/` 首页、`/login`、`/product/{id}`、`/cart`、`/admin/dashboard`、`/seller/product/add`
  - `ApiController`：`GET /api/products?region=xxx`；`GET /api/admin/stats`（ADMIN）
- 实体：User / Product / CartItem / Order / OrderItem
- 服务：`ProductService` + 示例实现 `ProductServiceImpl`（内存假数据，待接 MyBatis）
- 配置：`src/main/resources/application.yml`（MySQL 连接占位、MyBatis mapper 路径、Thymeleaf 缓存关闭）
- 初始化 SQL：`src/main/resources/schema.sql`（库表 + 三个账号 user1/seller1/admin1，{noop} 密码）

## 数据库
1) 执行 `src/main/resources/schema.sql` 建库建表
2) 示例账号：
   - user1 / {noop}123456 → ROLE_USER
   - seller1 / {noop}123456 → ROLE_SELLER
   - admin1 / {noop}123456 → ROLE_ADMIN

## 前端模板与静态资源
- 模板：`templates/common/header.html`、`admin/dashboard.html`、`admin/product-add.html`、`user/login.html`、`user/map-home.html`、`user/product-detail.html`、`user/cart.html`、`error.html`
- 静态：`static/js/jquery.js`、`echarts.js`、`map-logic.js`、`static/map/guangdong.json`、`static/css/style.css`、`static/images/` 占位
- `map-logic.js` 示例：点击地区调用 `/api/products` 渲染商品列表

## 运行步骤
1) 配置 MySQL，并在 `application.yml` 填写 `spring.datasource.url/username/password`
2) 导入 `schema.sql`
3) 启动：`mvn spring-boot:run` 或 IDE 运行 `AgriApplication`
4) 打开 `http://localhost:8080/`

## 验收要点
- 未登录访问受限页面会跳转 `/login`，登录后回跳（SavedRequest）
- 首页地图点击 → 调用 `/api/products?region=xxx` 返回列表
- user1：可加购并访问 `/cart`
- seller1：可访问 `/seller/product/add`
- admin1：可访问 `/admin/dashboard`，页面自动请求 `/api/admin/stats`
- 管理员禁用账号可通过更新 `user_table.enabled` 验证

## 后续开发指引
- 编写 MyBatis Mapper XML（放 `resources/mapper/`），替换 `ProductServiceImpl` 示例数据为真实查询
- 实现购物车/订单接口与页面表单提交
- 将 `static/js/jquery.js`、`echarts.js` 换成真实库或 CDN
- 丰富模板数据绑定：商品详情页传入真实 `productId`，购物车页渲染真实列表与结算表单


