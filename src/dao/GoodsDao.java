package dao;

import pojo.Goods;
import pojo.GoodsImage;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

public class GoodsDao {

    /**
     * 根据关键字查询商品
     */
    public List<Goods> findGoods(String keyword) {
        List<Goods> list = new ArrayList<>();
        String sql = "SELECT * FROM goods WHERE status = 1 AND keywords LIKE ?";
        try (Connection conn = C3p0Utils.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            String searchKey = (keyword == null) ? "%%" : "%" + keyword + "%";
            pstmt.setString(1, searchKey);
            try (ResultSet rs = pstmt.executeQuery()) {
                while (rs.next()) list.add(row2object(rs));
            }
        } catch (SQLException e) { e.printStackTrace(); }
        return list;
    }

    /**
     * 根据类别ID查询商品
     */
    public List<Goods> findByCategory(int categoryId) {
        List<Goods> list = new ArrayList<>();
        String sql = "SELECT * FROM goods WHERE status = 1 AND category_id = ?";
        try (Connection conn = C3p0Utils.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            pstmt.setInt(1, categoryId);
            try (ResultSet rs = pstmt.executeQuery()) {
                while (rs.next()) list.add(row2object(rs));
            }
        } catch (SQLException e) { e.printStackTrace(); }
        return list;
    }

    /**
     * 根据ID查询单个商品
     */
    public Goods findGoodsById(int id) {
        String sql = "SELECT * FROM goods WHERE status = 1 AND id = ?";
        try (Connection conn = C3p0Utils.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            pstmt.setInt(1, id);
            try (ResultSet rs = pstmt.executeQuery()) {
                if (rs.next()) return row2object(rs);
            }
        } catch (SQLException e) { e.printStackTrace(); }
        return null;
    }

    /** 管理端：按ID查商品（不过滤status，可查已下架商品） */
    public Goods adminFindGoodsById(int id) {
        String sql = "SELECT * FROM goods WHERE id = ?";
        try (Connection conn = C3p0Utils.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            pstmt.setInt(1, id);
            try (ResultSet rs = pstmt.executeQuery()) {
                if (rs.next()) return row2object(rs);
            }
        } catch (SQLException e) { e.printStackTrace(); }
        return null;
    }

    /**
    public List<Goods> findAll() {
        List<Goods> list = new ArrayList<>();
        String sql = "SELECT * FROM goods WHERE status = 1 ORDER BY id DESC";
        try (Connection conn = C3p0Utils.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql);
             ResultSet rs = pstmt.executeQuery()) {
            while (rs.next()) list.add(row2object(rs));
        } catch (SQLException e) { e.printStackTrace(); }
        return list;
    }

    /**
     * 根据分类ID查询所有商品
     */
    public List<Goods> findByCategoryId(int categoryId) {
        return findByCategory(categoryId);
    }

    // ==========================================
    // 管理后台方法
    // ==========================================

    /** 获取总销售额 (t_order 在 account 库) */
    public double getTotalSales() {
        String sql = "SELECT COALESCE(SUM(total_price), 0) FROM t_order";
        try (Connection conn = AccountC3p0Utils.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            if (rs.next()) return rs.getDouble(1);
        } catch (SQLException e) { e.printStackTrace(); }
        return 0;
    }

    /** 获取商品总数 */
    public int getTotalCount() {
        String sql = "SELECT COUNT(*) FROM goods";
        try (Connection conn = C3p0Utils.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            if (rs.next()) return rs.getInt(1);
        } catch (SQLException e) { e.printStackTrace(); }
        return 0;
    }

    /** 畅销排行 TOP N */
    public List<Goods> topSales(int n) {
        List<Goods> list = new ArrayList<>();
        String sql = "SELECT * FROM goods WHERE status = 1 ORDER BY sales DESC LIMIT ?";
        try (Connection conn = C3p0Utils.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, n);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) list.add(row2object(rs));
            }
        } catch (SQLException e) { e.printStackTrace(); }
        return list;
    }

    /** 管理端：分页查询商品（支持价格区间、销量区间筛选） */
    public List<Goods> adminFindAll(String keyword, Integer categoryId, Integer status,
                                     Double minPrice, Double maxPrice,
                                     Integer minSales, Integer maxSales,
                                     int page, int pageSize) {
        List<Goods> list = new ArrayList<>();
        StringBuilder sql = new StringBuilder("SELECT * FROM goods WHERE 1=1");
        List<Object> params = new ArrayList<>();

        if (keyword != null && !keyword.isEmpty()) {
            sql.append(" AND keywords LIKE ?"); params.add("%" + keyword + "%");
        }
        if (categoryId != null && categoryId > 0) {
            sql.append(" AND category_id = ?"); params.add(categoryId);
        }
        if (status != null) {
            sql.append(" AND status = ?"); params.add(status);
        }
        if (minPrice != null && minPrice > 0) {
            sql.append(" AND price >= ?"); params.add(minPrice);
        }
        if (maxPrice != null && maxPrice > 0) {
            sql.append(" AND price <= ?"); params.add(maxPrice);
        }
        if (minSales != null && minSales > 0) {
            sql.append(" AND sales >= ?"); params.add(minSales);
        }
        if (maxSales != null && maxSales > 0) {
            sql.append(" AND sales <= ?"); params.add(maxSales);
        }
        sql.append(" ORDER BY id DESC LIMIT ? OFFSET ?");
        params.add(pageSize);
        params.add((page - 1) * pageSize);

        try (Connection conn = C3p0Utils.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql.toString())) {
            for (int i = 0; i < params.size(); i++) {
                Object val = params.get(i);
                if (val instanceof Integer) ps.setInt(i + 1, (Integer) val);
                else if (val instanceof Double) ps.setDouble(i + 1, (Double) val);
                else ps.setString(i + 1, (String) val);
            }
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) list.add(row2object(rs));
            }
        } catch (SQLException e) { e.printStackTrace(); }
        return list;
    }

    /** 管理端：统计商品总数 */
    public int adminCount(String keyword, Integer categoryId, Integer status,
                          Double minPrice, Double maxPrice,
                          Integer minSales, Integer maxSales) {
        StringBuilder sql = new StringBuilder("SELECT COUNT(*) FROM goods WHERE 1=1");
        List<Object> params = new ArrayList<>();

        if (keyword != null && !keyword.isEmpty()) {
            sql.append(" AND keywords LIKE ?"); params.add("%" + keyword + "%");
        }
        if (categoryId != null && categoryId > 0) {
            sql.append(" AND category_id = ?"); params.add(categoryId);
        }
        if (status != null) {
            sql.append(" AND status = ?"); params.add(status);
        }
        if (minPrice != null && minPrice > 0) {
            sql.append(" AND price >= ?"); params.add(minPrice);
        }
        if (maxPrice != null && maxPrice > 0) {
            sql.append(" AND price <= ?"); params.add(maxPrice);
        }
        if (minSales != null && minSales > 0) {
            sql.append(" AND sales >= ?"); params.add(minSales);
        }
        if (maxSales != null && maxSales > 0) {
            sql.append(" AND sales <= ?"); params.add(maxSales);
        }

        try (Connection conn = C3p0Utils.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql.toString())) {
            for (int i = 0; i < params.size(); i++) {
                Object val = params.get(i);
                if (val instanceof Integer) ps.setInt(i + 1, (Integer) val);
                else if (val instanceof Double) ps.setDouble(i + 1, (Double) val);
                else ps.setString(i + 1, (String) val);
            }
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) return rs.getInt(1);
            }
        } catch (SQLException e) { e.printStackTrace(); }
        return 0;
    }

    // 保留旧版兼容方法
    public List<Goods> adminFindAll(String keyword, Integer categoryId, Integer status, int page, int pageSize) {
        return adminFindAll(keyword, categoryId, status, null, null, null, null, page, pageSize);
    }
    public int adminCount(String keyword, Integer categoryId, Integer status) {
        return adminCount(keyword, categoryId, status, null, null, null, null);
    }

    /** 添加商品（返回新ID） */
    public boolean add(Goods g) {
        String sql = "INSERT INTO goods (keywords, price, stock, taste, material, category_id, sales, description, image, discount) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?)";
        try (Connection conn = C3p0Utils.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {
            ps.setString(1, g.getKeywords());
            ps.setDouble(2, g.getPrice());
            ps.setInt(3, g.getStock());
            ps.setString(4, g.getTaste());
            ps.setString(5, g.getMaterial());
            ps.setObject(6, g.getCategoryId() > 0 ? g.getCategoryId() : null);
            ps.setInt(7, g.getSales());
            ps.setString(8, g.getDescription());
            ps.setString(9, g.getImage());
            ps.setDouble(10, g.getDiscount() > 0 ? g.getDiscount() : 1.0);
            int rows = ps.executeUpdate();
            if (rows > 0) {
                try (ResultSet rs = ps.getGeneratedKeys()) {
                    if (rs.next()) g.setId(rs.getInt(1));
                }
                return true;
            }
        } catch (SQLException e) { e.printStackTrace(); }
        return false;
    }

    /** 更新商品 */
    public boolean update(Goods g) {
        String sql = "UPDATE goods SET keywords = ?, price = ?, stock = ?, taste = ?, material = ?, category_id = ?, description = ?, image = ?, discount = ? WHERE id = ?";
        try (Connection conn = C3p0Utils.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, g.getKeywords());
            ps.setDouble(2, g.getPrice());
            ps.setInt(3, g.getStock());
            ps.setString(4, g.getTaste());
            ps.setString(5, g.getMaterial());
            ps.setObject(6, g.getCategoryId() > 0 ? g.getCategoryId() : null);
            ps.setString(7, g.getDescription());
            ps.setString(8, g.getImage());
            ps.setDouble(9, g.getDiscount() > 0 ? g.getDiscount() : 1.0);
            ps.setInt(10, g.getId());
            return ps.executeUpdate() > 0;
        } catch (SQLException e) { e.printStackTrace(); }
        return false;
    }

    /** 更新商品状态 (上架/下架) */
    public boolean updateStatus(int id, int status) {
        String sql = "UPDATE goods SET status = ? WHERE id = ?";
        try (Connection conn = C3p0Utils.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, status);
            ps.setInt(2, id);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) { e.printStackTrace(); }
        return false;
    }

    /** 批量更新状态 */
    public int batchUpdateStatus(List<Integer> ids, int status) {
        if (ids == null || ids.isEmpty()) return 0;
        StringBuilder sql = new StringBuilder("UPDATE goods SET status = ? WHERE id IN (");
        for (int i = 0; i < ids.size(); i++) {
            sql.append(i > 0 ? ",?" : "?");
        }
        sql.append(")");
        try (Connection conn = C3p0Utils.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql.toString())) {
            ps.setInt(1, status);
            for (int i = 0; i < ids.size(); i++) {
                ps.setInt(i + 2, ids.get(i));
            }
            return ps.executeUpdate();
        } catch (SQLException e) { e.printStackTrace(); }
        return 0;
    }

    /** 批量调整价格 */
    public int batchUpdatePrice(List<Integer> ids, double offset) {
        if (ids == null || ids.isEmpty()) return 0;
        StringBuilder sql = new StringBuilder("UPDATE goods SET price = price + ? WHERE id IN (");
        for (int i = 0; i < ids.size(); i++) {
            sql.append(i > 0 ? ",?" : "?");
        }
        sql.append(")");
        try (Connection conn = C3p0Utils.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql.toString())) {
            ps.setDouble(1, offset);
            for (int i = 0; i < ids.size(); i++) {
                ps.setInt(i + 2, ids.get(i));
            }
            return ps.executeUpdate();
        } catch (SQLException e) { e.printStackTrace(); }
        return 0;
    }

    /** 批量设置折扣 */
    public int batchUpdateDiscount(List<Integer> ids, double discount) {
        if (ids == null || ids.isEmpty()) return 0;
        StringBuilder sql = new StringBuilder("UPDATE goods SET discount = ? WHERE id IN (");
        for (int i = 0; i < ids.size(); i++) {
            sql.append(i > 0 ? ",?" : "?");
        }
        sql.append(")");
        try (Connection conn = C3p0Utils.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql.toString())) {
            ps.setDouble(1, discount);
            for (int i = 0; i < ids.size(); i++) {
                ps.setInt(i + 2, ids.get(i));
            }
            return ps.executeUpdate();
        } catch (SQLException e) { e.printStackTrace(); }
        return 0;
    }

    // ==========================================
    // 多图上传相关
    // ==========================================

    /** 保存商品多图 */
    public void saveImages(int goodsId, String[] imageUrls) {
        if (imageUrls == null || imageUrls.length == 0) return;
        String sql = "INSERT INTO goods_image (goods_id, image_url, is_primary, sort_order) VALUES (?, ?, ?, ?)";
        try (Connection conn = C3p0Utils.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            for (int i = 0; i < imageUrls.length; i++) {
                if (imageUrls[i] == null || imageUrls[i].trim().isEmpty()) continue;
                ps.setInt(1, goodsId);
                ps.setString(2, imageUrls[i].trim());
                ps.setInt(3, i == 0 ? 1 : 0); // 第一张为主图
                ps.setInt(4, i);
                ps.executeUpdate();
            }
        } catch (SQLException e) { e.printStackTrace(); }
    }

    /** 获取商品的所有图片 */
    public List<GoodsImage> getImages(int goodsId) {
        List<GoodsImage> list = new ArrayList<>();
        String sql = "SELECT * FROM goods_image WHERE goods_id = ? ORDER BY sort_order";
        try (Connection conn = C3p0Utils.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, goodsId);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    GoodsImage img = new GoodsImage();
                    img.setId(rs.getInt("id"));
                    img.setGoodsId(rs.getInt("goods_id"));
                    img.setImageUrl(rs.getString("image_url"));
                    img.setPrimary(rs.getInt("is_primary") == 1);
                    img.setSortOrder(rs.getInt("sort_order"));
                    list.add(img);
                }
            }
        } catch (SQLException e) { e.printStackTrace(); }
        return list;
    }

    /** 删除商品的所有图片 */
    public void deleteImages(int goodsId) {
        String sql = "DELETE FROM goods_image WHERE goods_id = ?";
        try (Connection conn = C3p0Utils.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, goodsId);
            ps.executeUpdate();
        } catch (SQLException e) { e.printStackTrace(); }
    }

    /** 更新商品图片（先删后插） */
    public void updateImages(int goodsId, String[] imageUrls) {
        deleteImages(goodsId);
        saveImages(goodsId, imageUrls);
    }

    // ==========================================
    // 商业智能数据查询
    // ==========================================

    /** 支付方式统计 */
    public Map<String, Integer> getPaymentStats() {
        Map<String, Integer> map = new HashMap<>();
        String sql = "SELECT pay_type AS payment_method, COUNT(*) cnt FROM account.t_order GROUP BY pay_type";
        try (Connection conn = AccountC3p0Utils.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                String method = rs.getString("payment_method");
                if (method == null || method.isEmpty()) method = "其他";
                map.put(method, rs.getInt("cnt"));
            }
        } catch (SQLException e) { e.printStackTrace(); }
        return map;
    }

    /** 每日销售趋势（近7天） */
    public List<Map<String, Object>> getDailySalesTrend() {
        List<Map<String, Object>> list = new ArrayList<>();
        String sql = "SELECT DATE(create_time) as day, COUNT(*) as order_count, COALESCE(SUM(total_price),0) as amount " +
                     "FROM account.t_order WHERE create_time >= DATE_SUB(CURDATE(), INTERVAL 7 DAY) " +
                     "GROUP BY DATE(create_time) ORDER BY day";
        try (Connection conn = AccountC3p0Utils.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                Map<String, Object> row = new HashMap<>();
                row.put("day", rs.getString("day"));
                row.put("orderCount", rs.getInt("order_count"));
                row.put("amount", rs.getDouble("amount"));
                list.add(row);
            }
        } catch (SQLException e) { e.printStackTrace(); }
        return list;
    }

    /** 订单总数 */
    public int getTotalOrders() {
        String sql = "SELECT COUNT(*) FROM account.t_order";
        try (Connection conn = AccountC3p0Utils.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            if (rs.next()) return rs.getInt(1);
        } catch (SQLException e) { e.printStackTrace(); }
        return 0;
    }

    /** 今日订单数 */
    public int getTodayOrders() {
        String sql = "SELECT COUNT(*) FROM account.t_order WHERE DATE(create_time) = CURDATE()";
        try (Connection conn = AccountC3p0Utils.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            if (rs.next()) return rs.getInt(1);
        } catch (SQLException e) { e.printStackTrace(); }
        return 0;
    }

    /** 今日销售额 */
    public double getTodaySales() {
        String sql = "SELECT COALESCE(SUM(total_price), 0) FROM account.t_order WHERE DATE(create_time) = CURDATE()";
        try (Connection conn = AccountC3p0Utils.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            if (rs.next()) return rs.getDouble(1);
        } catch (SQLException e) { e.printStackTrace(); }
        return 0;
    }

    // ==========================================
    // 私有辅助
    // ==========================================

    private Goods row2object(ResultSet rs) throws SQLException {
        Goods g = new Goods();
        g.setId(rs.getInt("id"));
        g.setKeywords(rs.getString("keywords"));
        g.setStock(rs.getInt("stock"));
        g.setPrice(rs.getDouble("price"));
        try { g.setBookingtime(rs.getInt("Bookingtime")); } catch (Exception e) {}
        try { g.setSales(rs.getInt("sales")); } catch (Exception e) {}
        try { g.setTaste(rs.getString("taste")); } catch (Exception e) {}
        try { g.setMaterial(rs.getString("material")); } catch (Exception e) {}
        try { g.setDescription(rs.getString("description")); } catch (Exception e) {}
        try { g.setImage(rs.getString("image")); } catch (Exception e) {}
        try { g.setCategoryId(rs.getInt("category_id")); } catch (Exception e) {}
        try { g.setStatus(rs.getInt("status")); } catch (Exception e) {}
        try { g.setDiscount(rs.getDouble("discount")); } catch (Exception e) {}
        return g;
    }
}
