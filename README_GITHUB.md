# 🍰 MyCakeMall - Cake E-commerce Platform

<p align="center">
  <strong>A full-featured cake e-commerce platform built with Java Servlet, JSP, MySQL and C3P0</strong>
</p>

<p align="center">
  <img src="https://img.shields.io/badge/Java-8+-orange" alt="Java">
  <img src="https://img.shields.io/badge/Servlet-4.0-green" alt="Servlet">
  <img src="https://img.shields.io/badge/MySQL-8.0-blue" alt="MySQL">
  <img src="https://img.shields.io/badge/License-MIT-yellow" alt="License">
</p>

---

## ✨ Features

### Customer Portal (前台)
| Module | Description |
|--------|-------------|
| 🔐 User System | Register / Login / Profile management |
| 🛒 Product Browsing | Category filter / Search / Pagination |
| 📦 Shopping Cart | Add / Remove / Quantity adjustment |
| 💳 Checkout | Order creation / Address selection |
| 📋 Order Management | View orders / Order details / Status tracking |
| 👤 User Center | Avatar upload / Password change / Address book |

### Admin Panel (后台管理)
| Module | Description |
|--------|-------------|
| 📊 Dashboard | Statistics overview / Data visualization |
| 🎂 Product CRUD | Add / Edit / Delete products with images |
| 🏷️ Category Management | Multi-level category system |
| 📦 Order Processing | View / Update order status |
| 👥 User Management | User list / Role assignment |
| 🎟️ Coupon System | Create / Manage discount coupons |

---

## 🛠 Tech Stack

| Layer | Technology |
|-------|-----------|
| **Frontend** | JSP + EL/JSTL + Bootstrap + jQuery + AJAX |
| **Backend** | Java Servlet (MVC Pattern) |
| **Database** | MySQL 8.0 (Dual DB: `shop` + `account`) |
| **Connection Pool** | C3P0 |
| **Build Tool** | Apache Maven |
| **Server** | Apache Tomcat 9.0+ |

---

## 🏗 Architecture

```
┌─────────────────────────────────────────────┐
│              Browser (JSP Pages)            │
└─────────────────────┬───────────────────────┘
                      │ HTTP Request
┌─────────────────────▼───────────────────────┐
│           Controller (Servlet)               │
│   ┌──────────┬──────────┬──────────┐        │
│   │ Login    │ Goods    │ Order    │ ...     │
│   └──────────┴──────────┴──────────┘        │
├─────────────────────┬───────────────────────┤
│            Service (Business Logic)          │
│   ┌──────────┬──────────┬──────────┐        │
│   │ UserService│GoodsService│OrderSvc│      │
│   └──────────┴──────────┴──────────┘        │
├─────────────────────┬───────────────────────┤
│         DAO (Data Access Object)             │
│   ┌──────────┬──────────┬──────────┐        │
│   │ UserDAO  │GoodsDAO  │OrderDAO  │...     │
│   └──────────┴──────────┴──────────┘        │
├─────────────────────┬───────────────────────┤
│            DO / POJO (Data Model)            │
│   User │ Goods │ Order │ Category │ CartItem │
└─────────────────────┬───────────────────────┘
                      │
              ┌───────┴───────┐
              │  C3P0 Pool    │
              └───────┬───────┘
                      │
        ┌─────────────┼─────────────┐
        ▼             ▼             ▼
    [shop] DB    [account] DB   (Redis Planned)
```

---

## 🚀 Quick Start

### Prerequisites
- JDK 8+
- MySQL 8.0+
- Apache Tomcat 9.0+
- Maven 3.6+

### 1. Clone & Configure

```bash
git clone https://github.com/stellablack528/Mycake-shop-mall.git
cd Mycake-shop-mall
```

### 2. Database Setup

```sql
-- Create databases
CREATE DATABASE shop DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;
CREATE DATABASE account DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;

-- Import SQL files (located in src/)
source src/shop_schema.sql;
source src/account_schema.sql;
-- Import seed data if needed
source src/goods_upgrade.sql;
source src/user_upgrade.sql;
source src/coupon_design.sql;
source src/bi_upgrade.sql;
```

### 3. Configure Database Connection

Edit `src/c3p0-config.xml`:

```xml
<property name="jdbcUrl">jdbc:mysql://localhost:3306/shop?useSSL=false&serverTimezone=Asia/Shanghai&characterEncoding=UTF-8</property>
<property name="user">root</property>
<property name="password">YOUR_PASSWORD_HERE</property>
```

Or use environment variables:
```bash
export DB_PASSWORD=your_password
```

### 4. Build & Deploy

```bash
# Build with Maven
mvn clean package

# Deploy WAR to Tomcat webapps/
# Or run in IDE: configure Tomcat server → deploy
```

### 5. Access the Application

```
http://localhost:8080/MyCakeMall/
```

### Test Accounts
| Role | Username | Password |
|------|----------|----------|
| Customer | user | 123456 |
| Admin | admin | 123456 |

---

## 📁 Project Structure

```
MyCakeMall/
├── src/
│   ├── controller/        # Servlet controllers (MVC)
│   ├── services/          # Business logic layer
│   ├── dao/               # Data access objects
│   ├── pojo/              # Domain entities (DO)
│   ├── util/              # Utility classes
│   ├── filter/            # Filters (auth, encoding)
│   └── listener/          # Context listeners
├── web/
│   ├── WEB-INF/
│   │   ├── web.xml        # Deployment descriptor
│   │   └── lib/           # JAR dependencies
│   ├── css/               # Stylesheets
│   ├── js/                # JavaScript files
│   ├── images/            # Static images
│   └── *.jsp              # JSP pages
├── lib/                   # External libraries
├── pom.xml                # Maven configuration
├── ARCHITECTURE.md        # Detailed architecture doc
└── README.md              # This file
```

---

## 🔒 Security Features

- ✅ Password hashing (MD5+Salt)
- ✅ SQL injection prevention (PreparedStatement)
- ✅ XSS protection (input validation & encoding)
- ✅ Authentication filter for protected pages
- ✅ CSRF token for form submissions
- ✅ Sensitive data excluded from version control (.gitignore)

---

## 🗺 Roadmap

- [x] Core e-commerce features (products, cart, orders)
- [x] Admin panel with full CRUD
- [x] Coupon & promotion system
- [x] Database security optimization
- [ ] Redis caching integration
- [ ] Alipay sandbox payment
- [ ] REST API migration (Spring Boot)
- [ ] Frontend separation (Vue.js)

---

## 📊 Branch Strategy

```
main  ← Stable production-ready code (clone this to run)
dev   ← Development branch (new features, experiments)
```

---

## 👤 Author

**Stella Green**  
CS Student | Java Developer | Aspiring Backend Engineer

> Building this as a portfolio project to demonstrate full-stack Java Web development skills.

---

## 📄 License

This project is licensed under the MIT License - see details.

---

<div align="center">

**⭐ If you find this helpful, please give it a star! ⭐**

</div>
