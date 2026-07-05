package dao;

import pojo.User;
import java.math.BigDecimal;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

/**
 * Stella's Patisserie / MycakeMall - 最终无错全线通车版 UserDAO
 * 已全面切换至 AccountC3p0Utils 专连 account 数据库
 */
public class UserDAO {

    // ==========================================
    // 1. 登录与查询业务
    // ==========================================

    /** 对应 LoginServlet：根据用户名查找用户 */
    public User findUserByName(String name) {
        String sql = "SELECT * FROM user WHERE username = ?";
        try (Connection conn = AccountC3p0Utils.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, name);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return row2object(rs);
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }

    /** 基础登录验证方法 */
    public User login(String username, String password) {
        String sql = "SELECT * FROM user WHERE username = ? AND password = ?";
        try (Connection conn = AccountC3p0Utils.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, username);
            ps.setString(2, password);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) return row2object(rs);
            }
        } catch (SQLException e) { e.printStackTrace(); }
        return null;
    }

    /** 根据用户 ID 获取最新数据 (用于刷新 Session) */
    public User findById(int userId) {
        String sql = "SELECT * FROM user WHERE id = ?";
        try (Connection conn = AccountC3p0Utils.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, userId);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) return row2object(rs);
            }
        } catch (SQLException e) { e.printStackTrace(); }
        return null;
    }


    // ==========================================
    // 2. 账号与邮箱查重业务
    // ==========================================

    /** 对应 CheckUserServlet / 注册页面：检查邮箱是否存在 */
    public boolean checkEmailExists(String email) {
        String sql = "SELECT id FROM user WHERE email = ?";
        try (Connection conn = AccountC3p0Utils.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, email);
            try (ResultSet rs = ps.executeQuery()) {
                return rs.next();
            }
        } catch (SQLException e) { e.printStackTrace(); }
        return false;
    }

    /** 对应 Servlet 中的 userDao.checkUserExists(username) */
    public boolean checkUserExists(String username) {
        return checkUser(username);
    }

    /** 基础用户名查重 */
    public boolean checkUser(String username) {
        String sql = "SELECT id FROM user WHERE username = ?";
        try (Connection conn = AccountC3p0Utils.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, username);
            try (ResultSet rs = ps.executeQuery()) {
                return rs.next();
            }
        } catch (SQLException e) { e.printStackTrace(); }
        return false;
    }


    // ==========================================
    // 3. 用户注册业务
    // ==========================================

    /** 对应 UserRegisterServlet：新用户注册 */
    public int registerUser(User user) {
        String sql = "INSERT INTO user (username, password, email, balance, points, birthday, create_time, phone, gender, role, avatar, status) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)";
        try (Connection conn = AccountC3p0Utils.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, user.getUsername());
            ps.setString(2, user.getPassword());
            ps.setString(3, user.getEmail());
            ps.setBigDecimal(4, user.getBalance() != null ? user.getBalance() : BigDecimal.ZERO);
            ps.setInt(5, user.getPoints());
            ps.setString(6, user.getBirthday());
            ps.setString(7, user.getCreateTime());
            ps.setString(8, user.getPhone());
            ps.setString(9, user.getGender());
            ps.setInt(10, user.getRole());
            ps.setString(11, user.getAvatar());
            ps.setInt(12, user.getStatus());

            return ps.executeUpdate();
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return 0;
    }

    /** 备用兼容版注册 */
    public boolean register(User user) {
        return registerUser(user) > 0;
    }


    // ==========================================
    // 4. 个人资料更新业务
    // ==========================================

    /** 对应 UpdateProfileServlet / ProfileServlet：全面更新用户信息 */
    public boolean updateUser(User user) {
        String sql = "UPDATE user SET email = ?, birthday = ?, phone = ?, gender = ?, avatar = ? WHERE id = ?";
        try (Connection conn = AccountC3p0Utils.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, user.getEmail());
            ps.setString(2, user.getBirthday());
            ps.setString(3, user.getPhone());
            ps.setString(4, user.getGender());
            ps.setString(5, user.getAvatar());
            ps.setInt(6, user.getId());

            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }

    /** 更新头像 */
    public boolean updateAvatar(int userId, String avatar) {
        String sql = "UPDATE user SET avatar = ? WHERE id = ?";
        try (Connection conn = AccountC3p0Utils.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, avatar);
            ps.setInt(2, userId);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) { e.printStackTrace(); }
        return false;
    }

    /** 检查手机号是否被其他用户占用 */
    public boolean checkPhoneExists(String phone, int excludeUserId) {
        String sql = "SELECT id FROM user WHERE phone = ? AND id != ?";
        try (Connection conn = AccountC3p0Utils.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, phone);
            ps.setInt(2, excludeUserId);
            try (ResultSet rs = ps.executeQuery()) {
                return rs.next();
            }
        } catch (SQLException e) { e.printStackTrace(); }
        return false;
    }

    /** 检查邮箱是否被其他用户占用 */
    public boolean checkEmailExistsExcludeSelf(String email, int excludeUserId) {
        String sql = "SELECT id FROM user WHERE email = ? AND id != ?";
        try (Connection conn = AccountC3p0Utils.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, email);
            ps.setInt(2, excludeUserId);
            try (ResultSet rs = ps.executeQuery()) {
                return rs.next();
            }
        } catch (SQLException e) { e.printStackTrace(); }
        return false;
    }

    /** 修改密码 */
    public boolean updatePassword(int userId, String newPassword) {
        String sql = "UPDATE user SET password = ? WHERE id = ?";
        try (Connection conn = AccountC3p0Utils.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, newPassword);
            ps.setInt(2, userId);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) { e.printStackTrace(); }
        return false;
    }

    /** 兼容历史方法名 */
    public boolean updateProfile(User user) {
        return updateUser(user);
    }


    // ==========================================
    // 5. 资产与钱包变更业务 (专供 AssetServlet)
    // ==========================================

    /** 对应 AssetServlet：充值更新余额 */
    public boolean updateBalance(int userId, BigDecimal amount) {
        String sql = "UPDATE user SET balance = balance + ? WHERE id = ?";
        try (Connection conn = AccountC3p0Utils.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setBigDecimal(1, amount);
            ps.setInt(2, userId);

            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }

    /** 对应 AssetServlet：积分变动扣减 */
    public boolean updatePoints(int userId, int points) {
        String sql = "UPDATE user SET points = points + ? WHERE id = ?";
        try (Connection conn = AccountC3p0Utils.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setInt(1, points);
            ps.setInt(2, userId);

            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }


    // ==========================================
    // 6. 管理后台专用方法
    // ==========================================

    /** 管理端：分页查询所有用户 */
    public List<User> adminFindAll(String keyword, int page, int pageSize) {
        List<User> list = new ArrayList<>();
        StringBuilder sql = new StringBuilder("SELECT * FROM user WHERE 1=1");
        if (keyword != null && !keyword.isEmpty()) {
            sql.append(" AND (username LIKE ? OR email LIKE ? OR phone LIKE ?)");
        }
        sql.append(" ORDER BY id DESC LIMIT ? OFFSET ?");

        try (Connection conn = AccountC3p0Utils.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql.toString())) {
            int idx = 1;
            if (keyword != null && !keyword.isEmpty()) {
                String kw = "%" + keyword + "%";
                ps.setString(idx++, kw);
                ps.setString(idx++, kw);
                ps.setString(idx++, kw);
            }
            ps.setInt(idx++, pageSize);
            ps.setInt(idx++, (page - 1) * pageSize);

            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) list.add(row2object(rs));
            }
        } catch (SQLException e) { e.printStackTrace(); }
        return list;
    }

    /** 管理端：统计用户总数 */
    public int adminCount(String keyword) {
        StringBuilder sql = new StringBuilder("SELECT COUNT(*) FROM user WHERE 1=1");
        if (keyword != null && !keyword.isEmpty()) {
            sql.append(" AND (username LIKE ? OR email LIKE ? OR phone LIKE ?)");
        }
        try (Connection conn = AccountC3p0Utils.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql.toString())) {
            if (keyword != null && !keyword.isEmpty()) {
                String kw = "%" + keyword + "%";
                ps.setString(1, kw);
                ps.setString(2, kw);
                ps.setString(3, kw);
            }
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) return rs.getInt(1);
            }
        } catch (SQLException e) { e.printStackTrace(); }
        return 0;
    }

    /** 冻结/解冻用户 */
    public boolean updateStatus(int userId, int status) {
        String sql = "UPDATE user SET status = ? WHERE id = ?";
        try (Connection conn = AccountC3p0Utils.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, status);
            ps.setInt(2, userId);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) { e.printStackTrace(); }
        return false;
    }

    /** 获取注册用户总数 */
    public int getTotalUserCount() {
        try (Connection conn = AccountC3p0Utils.getConnection();
             PreparedStatement ps = conn.prepareStatement("SELECT COUNT(*) FROM user");
             ResultSet rs = ps.executeQuery()) {
            if (rs.next()) return rs.getInt(1);
        } catch (SQLException e) { e.printStackTrace(); }
        return 0;
    }

    /** 获取今日新增用户数 */
    public int getTodayNewUsers() {
        try (Connection conn = AccountC3p0Utils.getConnection();
             PreparedStatement ps = conn.prepareStatement("SELECT COUNT(*) FROM user WHERE DATE(create_time) = CURDATE()");
             ResultSet rs = ps.executeQuery()) {
            if (rs.next()) return rs.getInt(1);
        } catch (SQLException e) { e.printStackTrace(); }
        return 0;
    }

    /** 性别分布统计 [男, 女, 保密] */
    public int[] getGenderDistribution() {
        int[] result = new int[]{0, 0, 0};
        try (Connection conn = AccountC3p0Utils.getConnection();
             PreparedStatement ps = conn.prepareStatement("SELECT gender, COUNT(*) as cnt FROM user GROUP BY gender");
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                String gender = rs.getString("gender");
                int cnt = rs.getInt("cnt");
                if ("1".equals(gender)) result[0] = cnt;
                else if ("2".equals(gender)) result[1] = cnt;
                else result[2] += cnt;
            }
        } catch (SQLException e) { e.printStackTrace(); }
        return result;
    }

    /** 获取最近注册的用户 */
    public List<User> getRecentUsers(int count) {
        List<User> list = new ArrayList<>();
        try (Connection conn = AccountC3p0Utils.getConnection();
             PreparedStatement ps = conn.prepareStatement("SELECT * FROM user ORDER BY id DESC LIMIT ?");
        ) {
            ps.setInt(1, count);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) list.add(row2object(rs));
            }
        } catch (SQLException e) { e.printStackTrace(); }
        return list;
    }

    /** 地区分布统计 */
    public java.util.Map<String, Integer> getRegionDistribution() {
        java.util.Map<String, Integer> map = new java.util.HashMap<>();
        String sql = "SELECT COALESCE(region, '未知') as region, COUNT(*) as cnt FROM user WHERE region IS NOT NULL GROUP BY region";
        try (Connection conn = AccountC3p0Utils.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                map.put(rs.getString("region"), rs.getInt("cnt"));
            }
        } catch (SQLException e) { e.printStackTrace(); }
        return map;
    }

    /** 冻结用户数 */
    public int getFrozenCount() {
        try (Connection conn = AccountC3p0Utils.getConnection();
             PreparedStatement ps = conn.prepareStatement("SELECT COUNT(*) FROM user WHERE status = 0");
             ResultSet rs = ps.executeQuery()) {
            if (rs.next()) return rs.getInt(1);
        } catch (SQLException e) { e.printStackTrace(); }
        return 0;
    }


    // ==========================================
    // 7. 核心数据结果集映射
    // ==========================================

    private User row2object(ResultSet rs) throws SQLException {
        User user = new User();
        user.setId(rs.getInt("id"));
        user.setUsername(rs.getString("username"));
        user.setPassword(rs.getString("password"));
        user.setEmail(rs.getString("email"));
        user.setBalance(rs.getBigDecimal("balance"));
        user.setPoints(rs.getInt("points"));
        user.setCreateTime(rs.getString("create_time"));

        try { user.setBirthday(rs.getString("birthday")); } catch (Exception e) {}
        try { user.setAddress(rs.getString("address")); } catch (Exception e) {}
        try { user.setPhone(rs.getString("phone")); } catch (Exception e) {}
        try { user.setGender(rs.getString("gender")); } catch (Exception e) {}
        try { user.setMemberLevel(rs.getString("member_level")); } catch (Exception e) {}
        try { user.setRole(rs.getInt("role")); } catch (Exception e) {}
        try { user.setAvatar(rs.getString("avatar")); } catch (Exception e) {}
        try { user.setStatus(rs.getInt("status")); } catch (Exception e) {}

        return user;
    }
}
