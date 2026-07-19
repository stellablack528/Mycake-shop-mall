# 🍰 MyCakeMall — Cake E-commerce Platform

A cake e-commerce platform built with Java Servlet, JSP, MySQL and C3P0, made to practice the classic JavaWeb stack end to end.

基于 Java Servlet + JSP + MySQL + C3P0 的蛋糕电商项目，用来把经典 JavaWeb 技术栈完整地练一遍。

![Java](https://img.shields.io/badge/Java-8+-orange)
![Servlet](https://img.shields.io/badge/Servlet-4.0-green)
![MySQL](https://img.shields.io/badge/MySQL-8.0-blue)
![License](https://img.shields.io/badge/License-MIT-lightgrey)

**[English](#english) | [中文](#中文)**

---

<a id="english"></a>
## English

### ✨ Features

**Customer Portal**

| Module | Description |
|---|---|
| 🔐 User System | Register / Login / Profile management |
| 🛒 Product Browsing | Category filter / Search / Pagination |
| 📦 Shopping Cart | Add / Remove / Quantity adjustment |
| 💳 Checkout | Order creation / Address selection |
| 📋 Order Management | View orders / Order details / Status tracking |
| 👤 User Center | Avatar upload / Password change / Address book |

**Admin Panel**

| Module | Description |
|---|---|
| 📊 Dashboard | Statistics overview / Data visualization |
| 🎂 Product CRUD | Add / Edit / Delete products with images |
| 🏷️ Category Management | Multi-level category system |
| 📦 Order Processing | View / Update order status |
| 👥 User Management | User list / Role assignment |
| 🎟️ Coupon System | Create / Manage discount coupons |

### 🛠 Tech Stack

| Layer | Technology |
|---|---|
| Frontend | JSP + EL/JSTL + Bootstrap + jQuery + AJAX |
| Backend | Java Servlet (MVC pattern) |
| Database | MySQL 8.0 (two databases: `shop` + `account`) |
| Connection Pool | C3P0 |
| Build Tool | Apache Maven |
| Server | Apache Tomcat 9.0+ |

### 🏗 Architecture

```
┌─────────────────────────────────────────────┐
│              Browser (JSP Pages)             │
└─────────────────────┬───────────────────────┘
                       │ HTTP Request
┌─────────────────────▼───────────────────────┐
│           Controller (Servlet)               │
│   ┌──────────┬──────────┬──────────┐        │
│   │ Login    │ Goods    │ Order    │ ...    │
│   └──────────┴──────────┴──────────┘        │
├─────────────────────┬───────────────────────┤
│            Service (Business Logic)          │
│   ┌──────────┬──────────┬──────────┐        │
│   │UserService│GoodsService│OrderSvc│       │
│   └──────────┴──────────┴──────────┘        │
├─────────────────────┬───────────────────────┤
│         DAO (Data Access Object)              │
│   ┌──────────┬──────────┬──────────┐        │
│   │ UserDAO  │GoodsDAO  │OrderDAO  │...     │
│   └──────────┴──────────┴──────────┘        │
├─────────────────────┬───────────────────────┤
│            DO / POJO (Data Model)             │
│   User │ Goods │ Order │ Category │ CartItem │
└─────────────────────┬───────────────────────┘
                       │
               ┌───────┴───────┐
               │  C3P0 Pool    │
               └───────┬───────┘
                       │
         ┌─────────────┼─────────────┐
         ▼             ▼             ▼
     [shop] DB    [account] DB   (Redis planned)
```

### 🚀 Quick Start

**Prerequisites**
- JDK 8+
- MySQL 8.0+
- Apache Tomcat 9.0+
- Maven 3.6+

**1. Clone**
```bash
git clone https://github.com/stellablack528/Mycake-shop-mall.git
cd Mycake-shop-mall
```

**2. Database Setup**
```sql
CREATE DATABASE shop DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;
CREATE DATABASE account DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;

-- schema
source src/shop_schema.sql;
source src/account_schema.sql;
-- seed data (optional)
source src/goods_upgrade.sql;
source src/user_upgrade.sql;
source src/coupon_design.sql;
source src/bi_upgrade.sql;
```

**3. Configure Database Connection**

Edit `src/c3p0-config.xml`:
```xml
<property name="jdbcUrl">jdbc:mysql://localhost:3306/shop?useSSL=false&serverTimezone=Asia/Shanghai&characterEncoding=UTF-8</property>
<property name="user">root</property>
<property name="password">YOUR_PASSWORD_HERE</property>
```
Or via environment variable:
```bash
export DB_PASSWORD=your_password
```

**4. Build & Deploy**
```bash
mvn clean package
# deploy the WAR to tomcat/webapps/
# or run directly from your IDE with a configured Tomcat server
```

**5. Access**
```
http://localhost:8080/MyCakeMall/
```

**Test Accounts**

| Role | Username | Password |
|---|---|---|
| Customer | user | 123456 |
| Admin | admin | 123456 |

### 📁 Project Structure
```
MyCakeMall/
├── src/
│   ├── controller/        # Servlet controllers (MVC)
│   ├── services/          # Business logic layer
│   ├── dao/                # Data access objects
│   ├── pojo/                # Domain entities (DO)
│   ├── util/                # Utility classes
│   ├── filter/               # Filters (auth, encoding)
│   └── listener/           # Context listeners
├── web/
│   ├── WEB-INF/
│   │   ├── web.xml           # Deployment descriptor
│   │   └── lib/               # JAR dependencies
│   ├── css/                    # Stylesheets
│   ├── js/                      # JavaScript files
│   ├── images/                # Static images
│   └── *.jsp                    # JSP pages
├── lib/                             # External libraries
├── pom.xml                     # Maven configuration
├── ARCHITECTURE.md      # Architecture notes
└── README.md
```

### 🔒 Security

- Password hashing (MD5 + Salt)
- SQL injection prevention (PreparedStatement)
- XSS protection (input validation & output encoding)
- Authentication filter for protected pages
- CSRF token for form submissions
- Sensitive config excluded from version control (`.gitignore`)

### 🗺 Roadmap

- [x] Core e-commerce features (products, cart, orders)
- [x] Admin panel with full CRUD
- [x] Coupon & promotion system
- [x] Database security hardening
- [ ] Redis caching
- [ ] Alipay sandbox payment
- [ ] REST API migration (Spring Boot)
- [ ] Frontend separation (Vue.js)

### 📊 Branches

```
main  ← stable, runnable as-is
dev   ← active development / experiments
```

### About

This started as a practice project while learning the JavaWeb stack — a way to build a Servlet + JSP + MySQL app end to end and get the layering right.

It's not polished production code, so feedback and issues are welcome, and feel free to fork it for your own learning.

### License

MIT — see [LICENSE](LICENSE) for details.

---

<a id="中文"></a>
## 中文

### ✨ 功能

**前台功能**

| 模块 | 说明 |
|---|---|
| 🔐 用户系统 | 注册 / 登录 / 个人中心 |
| 🛒 商品浏览 | 分类筛选 / 搜索 / 分页显示 |
| 📦 购物车 | 添加商品 / 修改数量 / 删除 |
| 💳 结算下单 | 选择地址 / 提交订单 |
| 📋 订单管理 | 查看订单 / 订单详情 / 物流跟踪 |
| 👤 个人中心 | 头像上传 / 修改密码 / 收货地址 |

**后台功能**

| 模块 | 说明 |
|---|---|
| 📊 数据看板 | 销售统计 / 数据可视化 |
| 🎂 商品管理 | 上架 / 编辑 / 下架 / 图片管理 |
| 🏷️ 分类管理 | 多级分类体系 |
| 📦 订单处理 | 查看 / 更新订单状态 |
| 👥 用户管理 | 用户列表 / 角色分配 |
| 🎟️ 优惠管理 | 优惠券生成 / 使用管理 |

### 🛠 技术栈

| 层级 | 技术选型 |
|---|---|
| 前端 | JSP + EL/JSTL + Bootstrap + jQuery + AJAX |
| 后端 | Java Servlet（MVC 模式）|
| 数据库 | MySQL 8.0（双库：`shop` + `account`）|
| 连接池 | C3P0 |
| 构建工具 | Apache Maven |
| 运行容器 | Apache Tomcat 9.0+ |

### 🏗 系统架构

架构图见上方英文部分（Controller → Service → DAO → DO/POJO 五层结构，经 C3P0 连接池访问 `shop` / `account` 两个数据库）。

### 🚀 快速开始

**环境要求**
- JDK 8+
- MySQL 8.0+
- Apache Tomcat 9.0+
- Maven 3.6+

**1. 克隆项目**
```bash
git clone https://github.com/stellablack528/Mycake-shop-mall.git
cd Mycake-shop-mall
```

**2. 初始化数据库**
```sql
CREATE DATABASE shop DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;
CREATE DATABASE account DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;

-- 表结构
source src/shop_schema.sql;
source src/account_schema.sql;
-- 种子数据（可选）
source src/goods_upgrade.sql;
source src/user_upgrade.sql;
source src/coupon_design.sql;
source src/bi_upgrade.sql;
```

**3. 修改数据库连接配置**

编辑 `src/c3p0-config.xml`：
```xml
<property name="jdbcUrl">jdbc:mysql://localhost:3306/shop?useSSL=false&serverTimezone=Asia/Shanghai&characterEncoding=UTF-8</property>
<property name="user">root</property>
<property name="password">你的MySQL密码</property>
```
或者用环境变量：
```bash
export DB_PASSWORD=你的密码
```

**4. 构建部署**
```bash
mvn clean package
# 将生成的 war 包放入 tomcat/webapps/
# 也可以直接在 IDE 里配置 Tomcat Server 运行
```

**5. 访问系统**
```
http://localhost:8080/MyCakeMall/
```

**测试账号**

| 角色 | 用户名 | 密码 |
|---|---|---|
| 普通用户 | user | 123456 |
| 管理员 | admin | 123456 |

### 📁 目录结构

结构见上方英文部分（controller / services / dao / pojo / util / filter / listener 分层，web 目录下按功能模块存放 JSP）。

### 🔒 安全机制

- 密码加密（MD5 + Salt）
- SQL 注入防护（PreparedStatement 参数化查询）
- XSS 防护（输入校验 + 输出编码）
- 登录验证 Filter
- 表单提交 CSRF Token
- 敏感配置排除在版本控制之外（`.gitignore`）

### 🗺 开发路线图

- [x] 核心电商功能（商品/购物车/订单）
- [x] 完整后台管理
- [x] 优惠券系统
- [x] 数据库安全加固
- [ ] Redis 缓存
- [ ] 支付宝沙箱支付
- [ ] REST API 改造（Spring Boot）
- [ ] 前后端分离（Vue.js）

### 📊 分支说明

```
main  ← 稳定版，clone 后可直接运行
dev   ← 开发分支，新功能和实验性代码
```

### 关于

这是我学 JavaWeb 时写的一个练习项目，想把 Servlet + JSP + MySQL 这套流程走一遍，顺便把分层架构理清楚。

代码谈不上精致，欢迎指出问题，也欢迎 fork 去改成自己的版本。

### License

MIT，详见 [LICENSE](LICENSE)。

---

<div align="center">

⭐ Star it if you find it useful / 觉得有用的话欢迎点个 Star ⭐

</div>
