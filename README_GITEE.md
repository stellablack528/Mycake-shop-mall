# 🍰 MyCakeMall 甜心蛋糕商城

<p align="center">
  <strong>基于 Java Servlet + JSP + MySQL 的全功能蛋糕电商平台</strong>
</p>

<p align="center">
  <img src="https://img.shields.io/badge/Java-8+-orange" alt="Java">
  <img src="https://img.shields.io/badge/Servlet-4.0-green" alt="Servlet">
  <img src="https://img.shields.io/badge/MySQL-8.0-blue" alt="MySQL">
  <img src="https://img.shields.io/badge/%E9%80%82%E5%90%88-%E6%AF%95%E4%B8%9A%E8%AE%BE%E8%AE%A1-red" alt="毕设">
</p>

---

## ✨ 项目简介

**MyCakeMall（甜心蛋糕商城）** 是一个功能完整的 JavaWeb 电商平台项目，模拟真实蛋糕店的在线销售业务。

从用户注册登录、商品浏览选购、购物车管理、订单支付，到后台的商品管理、订单处理、优惠券系统、数据统计，覆盖了电商系统的完整业务流程。

### 🎯 适用场景

| 场景 | 说明 |
|------|------|
| 📚 **课程设计** | JavaWeb / JSP 课程大作业 |
| 🎓 **毕业设计** | 计算机专业本科毕设参考 |
| 💼 **作品集** | 求职展示全栈开发能力 |
| 🔧 **学习练手** | Servlet / MVC / MySQL 实战练习 |

---

## 🛠 功能模块

### 前台功能（顾客端）

```
┌─────────────────────────────────────────────────────┐
│  🍰 MyCakeMall 甜心蛋糕商城                          │
├─────────────────────────────────────────────────────┤
│                                                     │
│  🔐 用户系统     注册 / 登录 / 个人中心               │
│  🛒 商品浏览     分类筛选 / 搜索 / 分页显示            │
│  📦 购物车       添加商品 / 修改数量 / 删除             │
│  💳 结算下单     选择地址 / 提交订单                   │
│  📋 订单管理     查看订单 / 订单详情 / 物流跟踪          │
│  👤 个人中心     头像上传 / 修改密码 / 收货地址          │
│                                                     │
└─────────────────────────────────────────────────────┘
```

### 后台功能（管理员）

```
┌─────────────────────────────────────────────────────┐
│  ⚙️ 管理员后台                                       │
├──────────────────┬──────────────────────────────────┤
│ 📊 数据看板        │ 销售统计 / 用户增长 / 热销商品      │
├──────────────────┼──────────────────────────────────┤
│ 🎂 商品管理        │ 上架 / 编辑 / 下架 / 图片管理       │
├──────────────────┼──────────────────────────────────┤
│ 🏷️ 分类管理        │ 多级分类体系 / 排序调整             │
├──────────────────┼──────────────────────────────────┤
│ 📦 订单处理        │ 查看 / 发货 / 完成 / 退款           │
├──────────────────┼──────────────────────────────────┤
│ 👥 用户管理        │ 用户列表 / 角色分配 / 状态管理       │
├──────────────────┼──────────────────────────────────┤
│ 🎟️ 优惠管理        │ 优惠券生成 / 使用统计               │
└──────────────────┴──────────────────────────────────┘
```

---

## 💻 技术栈

| 层级 | 技术选型 |
|:----:|----------|
| **前端页面** | JSP + EL/JSTL + Bootstrap + jQuery + AJAX |
| **后端控制** | Java Servlet (MVC 设计模式) |
| **数据库** | MySQL 8.0（双库：`shop` 商品库 + `account` 用户库）|
| **连接池** | C3P0 数据库连接池 |
| **构建工具** | Apache Maven |
| **运行容器** | Apache Tomcat 9.0+ |

---

## 🏗 系统架构

```
                        ┌─────────────────────┐
                        │   浏览器 (JSP 页面)   │
                        └──────────┬──────────┘
                                   │ HTTP 请求
                        ┌──────────▼──────────┐
                        │  Controller (Servlet) │ ← 路由控制层
                        │  Login │ Goods │ Order│
                        ├──────────┬──────────┤
                        │ Service (业务逻辑层)   │ ← 核心业务
                        │UserService│OrderService│
                        ├──────────┬──────────┤
                        │    DAO (数据访问层)    │ ← 数据库操作
                        │ UserDAO │ GoodsDAO   │
                        ├──────────┬──────────┤
                        │ DO / POJO (数据模型)  │ ← 实体类
                        │ User │ Order │ Goods  │
                        └──────────┬──────────┘
                                   │
                           ┌───────▼───────┐
                           │   C3P0 连接池   │
                           └───────┬───────┘
                                   │
                       ┌───────────┼───────────┐
                       ▼           ▼           ▼
                    [shop]     [account]   (Redis规划中)
```

---

## 🚀 快速开始

### 环境要求

- JDK 1.8 或更高版本
- MySQL 8.0+
- Apache Tomcat 9.0+
- Maven 3.6+（或 IDEA 内置 Maven）
- IDE 推荐：IntelliJ IDEA / Eclipse

### 第一步：克隆项目

```bash
git clone https://gitee.com/stella-green/javaweb--cake-mall-system.git
cd javaweb--cake-mall-system
```

### 第二步：数据库初始化

```sql
-- 创建两个数据库
CREATE DATABASE shop DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;
CREATE DATABASE account DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;

-- 导入 SQL 文件（在 src/ 目录下）
source src/shop_schema.sql;      -- shop 库表结构
source src/account_schema.sql;   -- account 库表结构
source src/goods_upgrade.sql;    -- 商品种子数据
source src/user_upgrade.sql;     -- 用户种子数据
source src/coupon_design.sql;    -- 优惠券表
source src/bi_upgrade.sql;       -- 统计相关表
```

### 第三步：修改数据库配置

编辑 `src/c3p0-config.xml`，将密码改为你自己的：

```xml
<default-config>
    <property name="jdbcUrl">jdbc:mysql://localhost:3306/shop?useSSL=false&serverTimezone=Asia/Shanghai</property>
    <property name="user">root</property>
    <!-- 修改下面的密码 -->
    <property name="password">你的MySQL密码</property>
</default-config>

<!-- 同样修改 named-config name="account" 的密码 -->
```

### 第四步：构建部署

**方式一：IDEA 直接运行**
1. File → Open → 选择项目目录
2. 配置 Tomcat Server
3. 添加 Artifact: `MyCakeMall:war exploded`
4. 启动 Tomcat

**方式二：命令行构建**
```bash
mvn clean package
# 将生成的 war 包放入 tomcat/webapps/ 目录
# 启动 tomcat
```

### 第五步：访问系统

```
前台地址：http://localhost:8080/MyCakeMall/
后台地址：http://localhost:8080/MyCakeMall/admin/
```

### 测试账号

| 角色 | 用户名 | 密码 |
|------|--------|------|
| 普通用户 | user | 123456 |
| 管理员 | admin | 123456 |

---

## 📂 项目目录结构

```
MyCakeMall/
├── src/
│   ├── controller/         # Servlet 控制器（MVC 的 C 层）
│   ├── services/           # 业务逻辑服务层（MVC 的 S 层）
│   ├── dao/                # 数据访问对象（DAO 层）
│   ├── pojo/               # 数据实体对象（DO 层）
│   ├── util/               # 工具类
│   ├── filter/             # 过滤器（登录验证、字符编码）
│   └── listener/           # 监听器
├── web/
│   ├── WEB-INF/web.xml     # Web 部署描述符
│   ├── css/                # 样式文件
│   ├── js/                 # JavaScript 文件
│   ├── images/             # 图片资源
│   └── *.jsp               # JSP 页面文件
│       ├── home/           # 首页
│       ├── goods/          # 商品页
│       ├── cart/           # 购物车
│       ├── order/          # 订单页
│       ├── user/           # 用户中心
│       └── admin/          # 管理后台
├── lib/                    # 第三方 JAR 包
├── pom.xml                 # Maven 构建配置
├── ARCHITECTURE.md         # 详细架构文档
└── README.md              # 本文件
```

---

## 🔒 安全机制

| 安全措施 | 实现方式 |
|---------|---------|
| 密码加密 | MD5 + Salt 散列存储 |
| SQL注入防护 | 全局使用 PreparedStatement 参数化查询 |
| XSS防护 | 输入过滤 + 输出编码 |
| 登录验证 | Filter 过滤器拦截未登录请求 |
| 敏感信息保护 | .gitignore 排除配置文件 |

---

## 🗺 开发路线图

- [x] 核心电商功能（商品/购物车/订单）
- [x] 完整后台管理系统
- [x] 优惠券促销系统
- [x] 数据库安全优化
- [ ] Redis 缓存集成
- [ ] 支付宝沙箱支付接入
- [ ] REST API 改造（Spring Boot）
- [ ] 前后端分离（Vue.js）

---

## 📊 分支说明

```
main  ← 稳定版分支，clone 此分支可直接运行
dev   ← 开发分支，新功能和实验性代码
```

---

## 👨‍💻 关于作者

**Stella Green**  
计算机专业学生 | Java 开发爱好者 | 后端工程师预备役

> 本项目作为个人作品集项目，用于展示 Java Web 全栈开发能力。

---

## 📝 更新日志

### v2.0 - Portfolio Optimization (2025)
- 移除硬编码数据库密码，支持环境变量配置
- 新增 DbConfig 统一配置管理
- 完善五层架构文档和双语 README
- 优化 .gitignore 安全规则

### v1.0 - Core Release
- 实现完整的电商业务流程
- 前台 + 后台双端管理
- 优惠券与数据统计模块

---

<div align="center">

**觉得有用的话，请点个 Star ⭐ 支持一下！**

</div>
