# 🎂 MyCakeMall - Stella's Patisserie

**一个功能完整的 B2C 蛋糕店电商平台，基于 Java Web 技术栈构建**

A fully-featured B2C cake e-commerce platform built with Java Web technologies.

---

## 📖 项目简介 / About

### 中文

MyCakeMall 是一个以 **法式甜点蛋糕店** 为背景的 **B2C 电商平台**。

项目从零开始，逐步演进为一个功能完整的在线购物系统，涵盖用户认证、商品展示、购物车、订单管理、收货地址管理等核心电商功能。同时配备了 **BI 商业智能数据仪表盘** 管理后台，支持销售数据分析与可视化图表展示。

本项目旨在成为 **Java Web 开发的完整实践案例**，探索经典 MVC 分层架构设计、数据库设计与优化、会话管理、文件上传等核心技术。

技术栈采用 **纯 Servlet + JSP + 原生 JDBC**，无任何第三方框架依赖，让每一行代码都清晰可控，非常适合学习 Java Web 开发原理。

### English

MyCakeMall is a **B2C e-commerce platform** themed around a French patisserie (cake shop).

Starting from scratch, the project has evolved into a full-featured online shopping system with core e-commerce functionalities including user authentication, product display, shopping cart, order management, and address management. It also features an **BI (Business Intelligence) dashboard** admin panel with sales data analytics and visualization charts.

This project serves as a **complete practice case for Java Web development**, exploring classic MVC layered architecture design, database design and optimization, session management, file upload, and other core technologies.

The tech stack uses **pure Servlet + JSP + native JDBC** without any third-party framework dependencies, making every line of code clear and controllable — ideal for learning Java Web development principles.

---

## ✨ 核心功能 / Features

### 🛒 前台用户系统 (Customer Portal)

| 模块 | 功能 | 描述 |
|------|------|------|
| 🔐 用户系统 | 注册/登录/登出 | 邮箱唯一性校验、角色区分(用户/管理员)、账号冻结检测 |
| 👤 个人中心 | 资料编辑/头像上传 | 密码修改、手机号绑定、生日设置 |
| 📦 商品浏览 | 列表/搜索/分类筛选 | 关键词搜索、分类导航、商品详情多图展示 |
| 🛒 购物车 | 添加/修改/删除/清空 | Session 级存储、数量实时计算、小计金额自动算 |
| 💳 结账下单 | 地址选择/支付方式 | 支持支付宝/微信/余额/货到付款、积分奖励机制 |
| 📍 地址管理 | 收货地址 CRUD | 默认地址设置、省市区详细地址 |
| 💰 资产管理 | 充值/积分查询 | 余额充值、消费积分累计 |

### 📊 后台管理系统 (Admin Panel)

| 模块 | 功能 | 描述 |
|------|------|------|
| 📈 BI 仪表盘 | 销售数据分析 | KPI 卡片、支付方式饼图、销售趋势折线图 |
| 👥 用户管理 | 分页查询/冻结解冻 | 用户列表搜索、账号状态管理 |
| 🎂 商品管理 | CRUD + 批量操作 | 商品上下架、批量调价、折扣设置、多图上传 |
| 📂 分类管理 | 树形分类 | 无限级分类、父子关系维护 |

---

## 🛠️ 技术栈 / Tech Stack

| 层次 / Layer | 技术 / Technology | 版本 / Version |
|-------------|-------------------|----------------|
| 开发语言 / Language | **Java** (JDK) | 8 |
| Web 容器 / Server | **Apache Tomcat** | 8.5+ / 9.x |
| Web 框架 / Framework | **Servlet API + JSP** | Servlet 3.1 / JSP 2.3 |
| 模板引擎 / Template | **JSTL + EL** | 1.2.1 |
| ORM / Data Access | **Native JDBC** (PreparedStatement) | - |
| 连接池 / Connection Pool | **C3P0** | 0.9.5.5 |
| 数据库 / Database | **MySQL** (InnoDB, utf8mb4) | 8.0+ |
| 文件上传 / Upload | **Apache Commons FileUpload** | 1.2.2 |
| 构建工具 / Build Tool | **Maven** | 3.x |
| 版本控制 / VCS | **Git** | - |

---

## 🏗️ 系统架构 / Architecture

### 分层架构设计 (Layered Architecture)

```
┌─────────────────────────────────────────────────────────────┐
│                     Browser / Client                         │
└─────────────────────────┬───────────────────────────────────┘
                          │ HTTP Request/Response
                          ▼
┌─────────────────────────────────────────────────────────────┐
│                                                             │
│   ┌─────────────────────────────────────────────────────┐   │
│   │ ① Controller 层 (控制器层)                           │   │
│   │    接收请求 → 参数提取 → 调用Service → 选择视图响应    │   │
│   └──────────────────────────┬──────────────────────────┘   │
│                              │                               │
│   ┌──────────────────────────▼──────────────────────────┐   │
│   │ ② Service 层 (业务逻辑层)                            │   │
│   │    业务规则封装 → 数据校验 → 事务协调                 │   │
│   └──────────────────────────┬──────────────────────────┘   │
│                              │                               │
│   ┌──────────────────────────▼──────────────────────────┐   │
│   │ ③ DAO 层 (数据访问层)                                │   │
│   │    SQL 执行 → 参数化查询 → ResultSet 映射             │   │
│   └──────────────────────────┬──────────────────────────┘   │
│                              │                               │
│   ┌──────────────────────────▼──────────────────────────┐   │
│   │ ④ DO/POJO 层 (数据对象层)                             │   │
│   │    User · Goods · Order · Category · Address          │   │
│   └──────────────────────────┬──────────────────────────┘   │
│                              │                               │
│                              ▼                               │
│   ┌─────────────────────────────────────────────────────┐   │
│   │              MySQL 双数据库架构                        │   │
│   │         ┌──────────┐    ┌──────────┐                │   │
│   │         │ shop 库   │    │account 库 │               │   │
│   │         │ 商品/分类  │    │用户/订单   │              │   │
│   │         └──────────┘    └──────────┘                │   │
│   └─────────────────────────────────────────────────────┘   │
│                                                             │
└─────────────────────────────────────────────────────────────┘
```

> 详细架构文档请查看 [ARCHITECTURE.md](./ARCHITECTURE.md)

---

## 🚀 快速开始 / Quick Start

### 环境要求 / Prerequisites

| 软件 | 版本要求 | 说明 |
|------|----------|------|
| JDK | 1.8+ | 推荐 JDK 8 或 JDK 11 |
| Maven | 3.6+ | 用于项目构建和依赖管理 |
| MySQL | 5.7+ / 8.0+ | 推荐 MySQL 8.0 |
| Tomcat | 8.5+ / 9.x | Web 容器 |
| IDE | IntelliJ IDEA / Eclipse | 推荐 IDEA |

---

### 第一步：克隆项目 / Clone the Repository

```bash
git clone https://github.com/YOUR_USERNAME/MycakeMall.git
cd MycakeMall
```

---

### 第二步：配置数据库 / Database Setup

#### 2.1 创建数据库

在 MySQL 中执行以下命令创建两个数据库：

```sql
-- 创建商品数据库
CREATE DATABASE IF NOT EXISTS shop DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- 创建用户/订单数据库
CREATE DATABASE IF NOT EXISTS account DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
```

#### 2.2 导入初始数据

```bash
# 方式一：使用 MySQL 命令行导入
mysql -u root -p shop < src/sql/shop.sql
mysql -u root -p account < src/sql/account.sql
mysql -u root -p shop < src/sql/category.sql
mysql -u root -p account < src/sql/t_order.sql
mysql -u root -p account < src/sql/user_address.sql

# 方式二：使用 Navicat/DBeaver 等 GUI 工具导入 SQL 文件
```

#### 2.3 运行升级脚本（补全字段）

```bash
mysql -u root -p account < user_upgrade.sql
mysql -u root -p shop < goods_upgrade.sql
mysql -u root -p account < bi_upgrade.sql
```

---

### 第三步：配置数据库连接 / Configure Database Connection

#### 方式 A：使用环境变量（推荐用于生产环境）

创建 `.env` 文件或配置系统环境变量：

```bash
# Windows PowerShell
$env:DB_PASSWORD = "你的MySQL密码"

# Linux / macOS
export DB_PASSWORD="你的MySQL密码"
```

完整的可选环境变量：
```bash
DB_HOST=localhost      # 数据库主机地址 (默认: localhost)
DB_PORT=3306          # 数据库端口 (默认: 3306)
DB_USER=root           # 数据库用户名 (默认: root)
DB_PASSWORD=xxx        # 数据库密码 (**必填**)
SHOP_DB_NAME=shop      # 商品库名 (默认: shop)
ACCOUNT_DB_NAME=account  # 账户库名 (默认: account)
```

#### 方式 B：直接修改配置文件（开发环境快速启动）

复制配置模板并修改：

```bash
cp src/c3p0-config.example.xml src/c3p0-config.xml
```

然后编辑 `src/c3p0-config.xml`，将 `${DB_PASSWORD}` 替换为你的实际密码：

```xml
<property name="password">你的MySQL密码</property>
```

---

### 第四步：Maven 构建 / Build with Maven

```bash
# 清理并编译项目
mvn clean compile

# 打包为 WAR 文件
mvn clean package

# 输出文件: target/MycakeMall-1.0-SNAPSHOT.war
```

或在 IDEA 中：
1. 右键 `pom.xml` → Maven → Download Sources
2. 菜单 Build → Build Project
3. 确保 `target` 目录生成编译后的 classes

---

### 第五步：部署到 Tomcat / Deploy to Tomcat

#### 方式 A：IDEA 内置 Tomcat（推荐用于开发）

1. **配置 Tomcat**
   - 打开 Run → Edit Configurations
   - 点击 `+` → Tomcat Server → Local
   - 配置 Tomcat 安装路径
   
2. **配置 Deployment**
   - Deployment 标签 → `+` → Artifact
   - 选择 `MycakeMall:war exploded`
   - Application context 设为 `/` 或 `/MycakeMall`
   
3. **启动服务**
   - 点击绿色运行按钮 ▶️
   - 访问 http://localhost:8080

#### 方式 B：外部 Tomcat 部署

```bash
# 复制 WAR 到 Tomcat webapps 目录
cp target/MycakeMall-1.0-SNAPSHOT.war $TOMCAT_HOME/webapps/

# 启动 Tomcat
$TOMCAT_HOME/bin/startup.sh   # Linux/macOS
$TOMCAT_HOME/bin/startup.bat   # Windows

# 访问应用
open http://localhost:8080/MycakeMall-1.0-SNAPSHOT/
```

---

### 第六步：访问系统 / Access the System

启动成功后，打开浏览器访问：

| 页面 | URL | 说明 |
|------|-----|------|
| 首页/欢迎页 | http://localhost:8080/welcome | 入口页面 |
| 登录页 | http://localhost:8080/login | 用户登录 |
| 注册页 | http://localhost:8080/reg | 新用户注册 |
| 商品列表 | http://localhost:8080/Patisserie | 法式甜点展示 |
| 管理后台 | http://localhost:8080/admin | 需要管理员账号 |

#### 测试账号

| 角色 | 用户名 | 密码 | 说明 |
|------|--------|------|------|
| 管理员 | Vanni | 你的密码 | 可访问后台 |
| 普通用户 | stella | 你的密码 | 普通顾客 |

> **注意**：请将 "你的密码" 替换为你在数据库中设置的密码（SQL 脚本中的初始密码）

---

## 📁 项目结构 / Project Structure

```
MycakeMall/
├── src/                          # Java 源代码根目录
│   ├── pojo/                     # ④ DO/数据对象层
│   │   ├── User.java             #    用户实体
│   │   ├── Goods.java            #    商品实体
│   │   ├── Order.java            #    订单实体
│   │   ├── Category.java         #    分类实体（支持树形）
│   │   ├── Address.java          #    收货地址实体
│   │   ├── CartItem.java         #    购物车条目
│   │   └── GoodsImage.java       #    商品图片实体
│   │
│   ├── dao/                      # ③ DAO/数据访问层
│   │   ├── C3p0Utils.java        #    C3P0 连接池（shop库）
│   │   ├── AccountC3p0Utils.java #    C3P0 连接池（account库）
│   │   ├── DbConfig.java         #    数据库配置工具类
│   │   ├── GoodsDao.java         #    商品DAO（CRUD + 统计）
│   │   ├── UserDAO.java          #    用户DAO（认证 + 管理）
│   │   └── CategoryDao.java      #    分类DAO（树形操作）
│   │
│   ├── services/                 # ② Service/业务逻辑层
│   │   └── GoodsService.java     #    商品搜索服务
│   │
│   ├── controller/               # ① Controller/控制层
│   │   ├── LoginServlet.java     #    登录认证
│   │   ├── HomeServlet.java      #    首页控制器
│   │   ├── WelcomeServlet.java   #    欢迎页
│   │   ├── ShoppingServlet.java  #    购物车操作
│   │   ├── CheckoutServlet.java  #    结账页面
│   │   ├── OrderServlet.java     #    订单处理
│   │   ├── ProfileServlet.java   #    个人中心
│   │   ├── CakeDetailServlet.java#    商品详情
│   │   ├── Patisserie.java       #    法式甜点页
│   │   ├── AssetServlet.java     #    资产管理
│   │   ├── AddressServlet.java   #    地址CRUD
│   │   └── Admin*.java           #    管理后台控制器
│   │
│   ├── c3p0-config.xml           # C3P0 连接池配置
│   ├── c3p0-config.example.xml   # 配置模板（供参考）
│   ├── c3p0.properties           # Properties 格式配置
│   └── sql/                      # SQL 建表脚本
│       ├── shop.sql              #    商品表 + 示例数据
│       ├── account.sql           #    用户表
│       ├── category.sql          #    分类表
│       ├── t_order.sql           #    订单表 + 示例数据
│       └── user_address.sql      #    地址表
│
├── web/                          # Web 资源目录
│   ├── *.jsp                     # 前台页面 (18个)
│   │   ├── index.jsp             #    入口重定向
│   │   ├── welcome.jsp           #    欢迎/落地页
│   │   ├── login.jsp             #    登录页
│   │   ├── reg.jsp               #    注册页
│   │   ├── home.jsp              #    首页
│   │   ├── patisserie.jsp        #    法式甜点展示
│   │   ├── cakeDetail.jsp        #    商品详情
│   │   ├── shoppingCar.jsp       #    购物车
│   │   ├── checkout.jsp          #    结账页面
│   │   ├── order_success.jsp     #    订单成功
│   │   ├── profile.jsp           #    个人中心
│   │   ├── address.jsp           #    地址管理
│   │   └── forgotPassword.jsp    #    忘记密码
│   │
│   ├── admin.jsp                 # 管理后台框架
│   ├── admin-dashboard.jsp       # BI 数据仪表盘
│   ├── admin-goods.jsp           # 商品管理
│   ├── admin-category.jsp        # 分类管理
│   ├── admin-user.jsp            # 用户管理
│   │
│   └── WEB-INF/
│       └── web.xml               # Web 部署描述符
│
├── *.sql                         # 数据库升级脚本
│   ├── bi_upgrade.sql            # BI 功能升级
│   ├── goods_upgrade.sql         # 商品字段补全
│   └── user_upgrade.sql          # 用户字段补全
│
├── lib/                          # 本地依赖库
├── pom.xml                       # Maven 构建配置
├── ARCHITECTURE.md               # 系统架构文档
├── .env.example                  # 环境变量示例
├── .gitignore                    # Git 忽略规则
└── README.md                     # 项目说明文档（本文件）
```

---

## 🗄️ 数据库设计 / Database Design

### ER 关系简图

```
┌──────────┐       ┌──────────┐       ┌──────────┐
│   user   │──1:N─▶│ t_order  │       │category  │
│ (账户库) │       │ (账户库)  │       │ (商品库)  │
└────┬─────┘       └──────────┘       └────▲─────┘
     │                                   │
     │ 1:N                        N:1   │ 1:N
     ▼                                   │
┌──────────┐                      ┌─────┴─────┐
│user_addr  │                      │   goods   │
│ (账户库)  │                      │  (商品库)  │
└──────────┘                      └─────┬─────┘
                                       │ 1:N
                                       ▼
                                  ┌──────────┐
                                  │goods_image│
                                  │ (商品库)  │
                                  └──────────┘
```

> 完整的数据库设计文档请查看 [ARCHITECTURE.md](./ARCHITECTURE.md) 的"数据库设计"章节

---

## 📊 功能演示 / Screenshots

### 前台页面

| 页面 | 描述 |
|------|------|
| **欢迎页** | 精美的落地页，品牌展示 |
| **首页** | 商品轮播、分类导航、热销推荐、今日精选 |
| **商品详情** | 多图展示、价格折扣计算、加入购物车 |
| **购物车** | 数量修改、小计计算、全选/取消 |
| **结账页** | 地址选择、支付方式、订单确认 |
| **订单成功** | 订单号、积分奖励、配送信息 |

### 管理后台

| 页面 | 描述 |
|------|------|
| **BI 仪表盘** | KPI 卡片（销售额/订单数/用户数）、图表分析 |
| **商品管理** | 列表/搜索/新增/编辑/批量操作/多图上传 |
| **分类管理** | 树形结构展示、拖拽调整 |
| **用户管理** | 分页查询、冻结/解冻操作 |

---

## 🔒 安全机制 / Security

| 安全措施 | 实现方式 |
|----------|----------|
| **SQL 注入防护** | 全部使用 PreparedStatement 参数化查询 |
| **会话管理** | 登录状态 Session 存储，敏感操作鉴权 |
| **权限控制** | 基于 role 字段的 RBAC 权限判断 |
| **密码存储** | 当前明文（生产环境建议 BCrypt） |
| **XSS 防护** | JSTL `<c:out>` 转义输出 |

---

## 📈 扩展规划 / Roadmap

### 已完成 ✅

- [x] 用户注册/登录/个人中心
- [x] 商品展示/搜索/分类筛选
- [x] 购物车完整功能
- [x] 订单创建/结算流程
- [x] 收货地址管理
- [x] 管理后台 CRUD
- [x] BI 数据仪表盘
- [x] 多图上传功能
- [x] 折扣/促销功能

### 规划中 🚧

- [ ] Redis 缓存集成（热门商品/分类）
- [ ] Spring Boot 迁移
- [ ] MyBatis ORM 替换原生 JDBC
- [ ] RESTful API（前后端分离）
- [ ] 单元测试覆盖
- [ ] Docker 容器化部署

---

## ❤️ 致谢 / Acknowledgments

- 感谢 **Apache Tomcat** 团队提供优秀的 Servlet 容器
- 感谢 **MySQL** 团队提供稳定的关系型数据库
- 感谢所有 **开源社区** 的贡献者

---

## 📝 许可证 / License

MIT License

Copyright (c) 2024 Stella's Patisserie (MyCakeMall)

Permission is hereby granted, free of charge, to any person obtaining a copy
of this software and associated documentation files (the "Software"), to deal
in the Software without restriction, including without limitation the rights
to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
copies of the Software, and to permit persons to whom the Software is
furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in all
copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT.

---

## 👩‍💻 作者 / Author

**Stella (Vanni)**

Java Developer · Full Stack Learner

目前专注于：
- Java Web 开发 (Servlet/JSP/Spring Boot)
- 数据库设计 (MySQL/Redis)
- 系统架构与设计模式

本项目作为 **长期作品集项目**，用于展示 Java 全栈开发能力和工程实践积累。

---

## 📞 联系方式 / Contact

- **GitHub**: [YOUR_GITHUB_URL](https://github.com/YOUR_USERNAME)
- **Email**: your.email@example.com

---

<div align="center">

**如果这个项目对你有帮助，请给一个 ⭐ Star 支持！**

If this project helps you, please give it a ⭐ Star!

</div>
