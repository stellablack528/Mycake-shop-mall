# MyCakeMall 系统架构文档

## 项目概述

MyCakeMall（Stella's Patisserie）是一个功能完整的 **B2C 蛋糕店电商平台**，采用经典 Java Web 技术栈开发。

---

## 技术栈

| 层次 | 技术 | 版本 |
|------|------|------|
| 开发语言 | Java | JDK 8 |
| Web 容器 | Apache Tomcat | 8.5+ |
| Web 框架 | Servlet + JSP | Servlet 3.1 / JSP 2.3 |
| ORM | 原生 JDBC (PreparedStatement) | - |
| 连接池 | C3P0 | 0.9.5.5 |
| 数据库 | MySQL (InnoDB, utf8mb4) | 8.0+ |
| 模板引擎 | JSTL + EL | 1.2.1 |
| 文件上传 | Apache Commons FileUpload | 1.2.2 |
| 构建工具 | Maven | 3.x |

---

## 五层架构设计

本项目采用经典的 **分层架构** 设计模式，将系统划分为五个清晰的层次：

```
┌─────────────────────────────────────────────────────────────┐
│                      浏览器 / 客户端                          │
└─────────────────────────┬───────────────────────────────────┘
                          │ HTTP Request/Response
┌─────────────────────────▼───────────────────────────────────┐
│                                                             │
│   ① Controller 层 (控制器层)                                 │
│   ┌─────────────────────────────────────────────────────┐   │
│   │ • 接收 HTTP 请求，提取参数                              │   │
│   │ • 调用 Service 进行业务处理                            │   │
│   │ • 选择视图进行响应（转发/重定向/JSON）                  │   │
│   │ • Session 管理、权限校验                               │   │
│   └─────────────────────────────────────────────────────┘   │
│                                                             │
├─────────────────────────┬───────────────────────────────────┤
│                                                         ↑   │
│   ② Service 层 (业务逻辑层)                              │   │
│   ┌──────────────────────────────────────────────────┐  │   │
│   │ • 封装核心业务逻辑                                  │  │   │
│   │ • 事务协调（多表操作）                               │  │   │
│   │ • 数据校验与转换                                    │  │   │
│   │ • 异常处理与日志记录                                │  │   │
│   └──────────────────────────────────────────────────┘  │   │
│                                                         │   │
├─────────────────────────┬───────────────────────────────┤     │
│                                                     ↑      │
│   ③ DAO 层 (数据访问层)                             │       │
│   ┌───────────────────────────────────────────────┐ │       │
│   │ • 执行 SQL CRUD 操作                           │ │       │
│   │ • 参数化查询（防 SQL 注入）                     │ │       │
│   │ • ResultSet → Object 映射                      │ │       │
│   │ • 连接管理（通过连接池）                         │ │       │
│   └───────────────────────────────────────────────┘ │       │
│                                                       │       │
├───────────────────────────────────┬───────────────────┤         │
│                                     │                   │         │
│   ④ DO/POJO 层 (数据对象层)        ↓                   │         │
│   ┌───────────────────────────────────────────────┐   │         │
│   │ • User, Goods, Order, Category 等实体类        │   │         │
│   │ • 与数据库表一一映射                             │   │         │
│   │ • 包含 getter/setter 和简单业务方法             │   │         │
│   └───────────────────────────────────────────────┘   │         │
│                                                         │         │
│   ⑤ VO 层 (视图对象层) - 可选扩展                       │         │
│   ┌───────────────────────────────────────────────┐   │         │
│   │ • 用于接口返回的数据封装                        │   │         │
│   │ • 前端展示所需的数据结构                        │   ↓         │
│   └───────────────────────────────────────────────┘   │           │
└───────────────────────────────────────────────────────┼───────────┘
                                                        │
                                              ┌─────────▼─────────┐
                                              │    MySQL 数据库     │
                                              │  ┌───────────────┐  │
                                              │  │ shop 库        │  │
                                              │  │  - goods       │  │
                                              │  │  - category    │  │
                                              │  │  - goods_image │  │
                                              │  ├───────────────┤  │
                                              │  │ account 库     │  │
                                              │  │  - user        │  │
                                              │  │  - t_order     │  │
                                              │  │  - user_address│  │
                                              │  └───────────────┘  │
                                              └─────────────────────┘
```

---

## 目录结构

```
MycakeMall/
├── src/
│   ├── pojo/                    # ④ DO/数据对象层
│   │   ├── User.java            #    用户实体
│   │   ├── Goods.java           #    商品实体
│   │   ├── Order.java           #    订单实体
│   │   ├── Category.java        #    分类实体（支持树形）
│   │   ├── Address.java         #    收货地址实体
│   │   ├── CartItem.java        #    购物车条目
│   │   └── GoodsImage.java      #    商品图片实体
│   │
│   ├── dao/                     # ③ DAO/数据访问层
│   │   ├── C3p0Utils.java       #    C3P0 连接池（shop库）
│   │   ├── AccountC3p0Utils.java#    C3P0 连接池（account库）
│   │   ├── DbConfig.java        #    数据库配置（支持环境变量）
│   │   ├── GoodsDao.java        #    商品 DAO（CRUD + BI统计）
│   │   ├── UserDAO.java         #    用户 DAO（认证 + 管理）
│   │   └── CategoryDao.java     #    分类 DAO（树形操作）
│   │
│   ├── services/                # ② Service/业务逻辑层
│   │   └── GoodsService.java    #    商品搜索服务
│   │
│   ├── controller/              # ① Controller/控制层
│   │   ├── LoginServlet.java    #    登录认证
│   │   ├── HomeServlet.java     #    首页
│   │   ├── ShoppingServlet.java #    购物车操作
│   │   ├── OrderServlet.java    #    订单处理
│   │   ├── ProfileServlet.java  #    个人中心
│   │   ├── Admin*.java          #    管理后台控制器
│   │   └── ...
│   │
│   ├── c3p0-config.xml          # C3P0 连接池配置
│   ├── c3p0.properties          # C3P0 Properties 配置
│   └── sql/                     # 数据库建表脚本
│       ├── shop.sql
│       ├── account.sql
│       ├── category.sql
│       └── ...
│
├── web/                        # Web 资源目录 (JSP/CSS/JS)
│   ├── *.jsp                   # 前台页面 (18个)
│   ├── admin-*.jsp             # 后台页面 (5个)
│   └── WEB-INF/
│       └── web.xml
│
├── *.sql                       # 数据库升级脚本
├── pom.xml                     # Maven 构建配置
└── README.md                   # 项目说明文档
```

---

## 核心模块说明

### 1. 用户模块

| 功能 | 描述 | 对应代码 |
|------|------|----------|
| 注册 | 邮箱唯一性校验、密码存储 | `UserRegisterServlet` → `UserDAO.registerUser()` |
| 登录 | 用户名/密码验证、冻结检测、角色判断 | `LoginServlet` → `UserDAO.login()` |
| 个人资料 | 头像上传、信息修改 | `ProfileServlet` → `UserDAO.updateUser()` |
| 密码修改 | 原密码验证 | `PasswordChangeServlet` → `UserDAO.updatePassword()` |

### 2. 商品模块

| 功能 | 描述 | 对应代码 |
|------|------|----------|
| 商品展示 | 列表/搜索/分类筛选/详情 | `HomeServlet`, `CakeDetailServlet` → `GoodsDao.findGoods()` |
| 多图展示 | 一商品多图、主图标识 | `GoodsDao.getImages()` |
| 价格计算 | 支持折扣率，自动算实价 | `Goods.getActualPrice()` |

### 3. 购物车模块

| 功能 | 描述 | 技术实现 |
|------|------|----------|
| 添加商品 | 数量累加或新建 | Session 存储 Map\<String, CartItem\> |
| 修改数量 | 输入框直接修改 | 更新 Map 中的 count |
| 删除商品 | 单项移除 | Map.remove() |
| 清空购物车 | 一键清空 | Map.clear() |

### 4. 订单模块

| 功能 | 描述 | 对应代码 |
|------|------|----------|
| 创建订单 | 生成订单号、积分计算、购物车清理 | `OrderServlet.doPost()` |
| 结账页面 | 地址选择、支付方式 | `CheckoutServlet` |
| 订单成功 | 显示订单详情和获得的积分 | `OrderSuccessServlet` |

### 5. 管理后台 (BI Dashboard)

| 功能 | 描述 | API |
|------|------|-----|
| 销售额统计 | 总销售额、今日销售额 | `/admin/dashboard?action=sales` |
| 订单统计 | 总订单数、今日订单 | `/admin/dashboard?action=orders` |
| 图表数据 | 支付方式分布、销售趋势、性别分布、地区分布 | `/admin/dashboard?action=charts/*` |
| 商品管理 | CRUD、批量上下架、价格调整、折扣设置 | `/admin/goods` |
| 用户管理 | 分页查询、冻结/解冻 | `/admin/user` |
| 分类管理 | 树形结构的增删改 | `/admin/category` |

---

## 数据库设计

### ER 关系图

```
┌─────────────────────────────────────────────────────────────────┐
│                        account 数据库                            │
│                                                                 │
│  ┌──────────────┐       1:N       ┌──────────────┐              │
│  │     user     │────────────────▶│   t_order    │              │
│  │──────────────│                 │──────────────│              │
│  │ PK id        │                 │ PK id        │              │
│  │    username  │                 │    order_id  │              │
│  │    password  │                 │    user_id   │──┐           │
│  │    email     │                 │    total_price│  │           │
│  │    balance   │                 │    pay_type   │  │           │
│  │    points    │                 │    status     │  │           │
│  │    role      │                 │    address    │  │           │
│  │    status    │                 └──────────────┘  │           │
│  └──────┬───────┘                                   │           │
│         │                                           │           │
│         │ 1:N                                       │           │
│         ▼                                           │           │
│  ┌──────────────┐                                   │           │
│  │ user_address │                                   │           │
│  │──────────────│                                   │           │
│  │ PK id        │                                   │           │
│  │    user_id   │───────────────────────────────────┘           │
│  │    receiver_ │                                               │
│  │    phone     │                                               │
│  │    province  │                                               │
│  │    ...       │                                               │
│  └──────────────┘                                               │
└─────────────────────────────────────────────────────────────────┘

┌─────────────────────────────────────────────────────────────────┐
│                         shop 数据库                             │
│                                                                 │
│  ┌──────────────┐       N:1       ┌──────────────┐              │
│  │    goods     │────────────────▶│   category   │              │
│  │──────────────│                 │──────────────│              │
│  │ PK id        │                 │ PK id        │              │
│  │    keywords  │                 │    name      │              │
│  │    price     │                 │    pid       │              │
│  │    stock     │                 └──────┬───────┘              │
│  │    sales     │                                                    │
│  │    discount  │       1:N                                          │
│  │    status    │───────────────┐                                     │
│  │    category_ │               │                                     │
│  └──────┬───────┘               ▼                                     │
│         │               ┌──────────────┐                              │
│         │ 1:N           │  goods_image │                              │
│         ▼               │──────────────│                              │
│  ┌──────────────┐       │ PK id        │                              │
│  │  goods_image │       │    goods_id  │                              │
│  │──────────────│       │    image_url │                              │
│  │ PK id        │       │    is_primary│                              │
│  │    goods_id  │──┘     │    sort_order│                              │
│  │    image_url │        └──────────────┘                              │
│  └──────────────┘                                                      │
└─────────────────────────────────────────────────────────────────┘
```

### 双数据库设计说明

项目采用**双数据库物理隔离**设计：

| 数据库 | 用途 | 包含表 | 连接池 |
|--------|------|--------|--------|
| **shop** | 业务数据（商品相关） | goods, category, goods_image | 默认连接池 |
| **account** | 用户数据（账户相关） | user, t_order, user_address | account 命名连接池 |

**设计优势：**
- 安全隔离：用户敏感信息与业务数据分离
- 易于备份：可独立备份用户数据
- 扩展性好：未来可部署到不同服务器

---

## 安全机制

### 1. SQL 注入防护
- 所有 SQL 使用 `PreparedStatement` 参数化查询
- 动态拼接 SQL 时使用参数绑定 (`?` 占位符)

### 2. 会话管理
- 登录后 User 对象存入 Session
- 敏感操作检查登录状态 (`session.getAttribute("user")`)
- 管理员通过 `role == 1` 权限判断

### 3. 密码安全
- 生产环境建议使用 BCrypt 加密存储
- 当前版本使用明文存储（仅用于学习演示）

### 4. CSRF 防护
- 关键操作（下单）使用 POST 请求
- 表单 Token 机制（建议后续添加）

---

## 部署配置

### 环境变量配置

项目支持通过环境变量配置数据库连接：

```bash
# 必填
export DB_PASSWORD=your_mysql_password

# 可选（有默认值）
export DB_HOST=localhost
export DB_PORT=3306
export DB_USER=root
export SHOP_DB_NAME=shop
export ACCOUNT_DB_NAME=account
```

### C3P0 连接池配置

详见 `src/c3p0-config.xml.example.xml`

---

## 扩展方向

### 短期优化
- [ ] 密码加密（BCrypt/SHA256）
- [ ] Redis 缓存（热门商品、分类）
- [ ] 日志框架集成（SLF4J + Logback）
- [ ] 统一异常处理
- [ ] 输入校验（JSR-303）

### 中期规划
- [ ] RESTful API（前后端分离）
- [ ] Spring Boot 迁移
- [ ] MyBatis/Hibernate ORM
- [ ] 单元测试完善（JUnit + Mockito）

### 长期愿景
- [ ] 微服务拆分
- [ ] 消息队列（订单异步处理）
- [ ] Elasticsearch（商品搜索）
- [ ] 分布式缓存（Redis Cluster）
