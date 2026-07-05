# MycakeMall 全面体检报告

## 日期：2025-06-25

---

## 🔴 P0 关键修复：个人页面修改不同步数据库

### 问题
ProfileServlet 的所有修改操作（电话、邮箱、性别、生日、头像）在 Python 测试脚本中均无法同步到 MySQL 数据库。

### 根因
`UserDAO.updateUser()` 的 SQL 语句：
```sql
UPDATE user SET email=?, birthday=?, address=?, phone=?, gender=?, avatar=? WHERE id=?
```
`account` 数据库的 `user` 表中**没有 `address` 列**（地址存储在独立的 `user_address` 表），导致整条 UPDATE 语句抛出 `SQLSyntaxErrorException: Unknown column 'address' in 'field list'`，所有字段更新全部失败。

### 修复
从 `updateUser()` 和 `registerUser()` 中移除 `address` 字段：
```sql
-- 修复后
UPDATE user SET email=?, birthday=?, phone=?, gender=?, avatar=? WHERE id=?
INSERT INTO user (username, password, email, balance, points, birthday, create_time, phone, gender, role, avatar, status) VALUES (...)
```

### 影响范围
- ✅ 电话修改
- ✅ 邮箱修改
- ✅ 性别修改
- ✅ 生日修改
- ✅ 头像更换
- ✅ 密码修改
- ✅ 账户充值

---

## 已确认的先前修复

| 问题 | 文件 | 修复 |
|------|------|------|
| ShoppingServlet 重定向 404 | ShoppingServlet.java | `sendRedirect("shoppingCar")` → `"shoppingCar.jsp"` (5处) |
| GoodsDao SQL 字段名错误 | GoodsDao.java | `payment_method` → `pay_type` |
| Order.class 缺少 getAddress() | Order.java | 重新编译 |
| 头像文件不存在 | web/static/images/ | 创建 avatar1-4.svg |
| profile.jsp 引用 .png | profile.jsp | `.png` → `.svg` |

---

## 测试验证

全面体检 v2 全部通过：
- ✅ 登录 (stella)
- ✅ 修改电话 → 数据库同步 13912345678
- ✅ 修改邮箱 → 数据库同步 test@stella.com
- ✅ 修改性别 → 数据库同步 2(女)
- ✅ 修改生日 → 数据库同步 2000-05-20
- ✅ 更换头像 → 数据库同步 /static/images/avatar1.svg
- ✅ 页面刷新后所有修改正确显示
- ✅ 头像文件可访问 (HTTP 200)
- ✅ 数据恢复成功
