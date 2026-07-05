package dao;

import pojo.Category;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.List;

public class CategoryDao {

    /**
     * 查询所有一级分类（pid = 0）
     */
    public List<Category> findParentCategories() {
        return findByParentId(0);
    }

    /**
     * 根据父级ID查询子分类
     */
    public List<Category> findByParentId(int parentId) {
        List<Category> list = new ArrayList<>();
        String sql = "SELECT * FROM category WHERE pid = ? ORDER BY id";
        try (Connection conn = C3p0Utils.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            pstmt.setInt(1, parentId);
            try (ResultSet rs = pstmt.executeQuery()) {
                while (rs.next()) {
                    list.add(row2object(rs));
                }
            }
        } catch (SQLException e) { e.printStackTrace(); }
        return list;
    }

    /**
     * 查询所有分类（用于首页分类导航）
     */
    public List<Category> findAllCategories() {
        List<Category> list = new ArrayList<>();
        String sql = "SELECT * FROM category ORDER BY pid, id";
        try (Connection conn = C3p0Utils.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql);
             ResultSet rs = pstmt.executeQuery()) {
            while (rs.next()) {
                list.add(row2object(rs));
            }
        } catch (SQLException e) { e.printStackTrace(); }
        return list;
    }

    /** 兼容旧方法名 */
    public List<Category> findAll() {
        return findAllCategories();
    }

    /**
     * 构建分类树（带子节点）
     */
    public List<Category> buildTree() {
        List<Category> all = findAllCategories();
        List<Category> roots = new ArrayList<>();
        for (Category c : all) {
            if (c.getParent_id() == 0) {
                roots.add(c);
                buildChildren(c, all);
            }
        }
        return roots;
    }

    private void buildChildren(Category parent, List<Category> all) {
        List<Category> children = new ArrayList<>();
        for (Category c : all) {
            if (c.getParent_id() == parent.getId()) {
                children.add(c);
                buildChildren(c, all);
            }
        }
        parent.setChildren(children);
        parent.setHasChildren(!children.isEmpty());
    }

    /**
     * 添加分类
     */
    public boolean add(Category cat) {
        String sql = "INSERT INTO category (name, pid) VALUES (?, ?)";
        try (Connection conn = C3p0Utils.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {
            ps.setString(1, cat.getName());
            ps.setInt(2, cat.getParent_id());
            int rows = ps.executeUpdate();
            if (rows > 0) {
                try (ResultSet rs = ps.getGeneratedKeys()) {
                    if (rs.next()) cat.setId(rs.getInt(1));
                }
                return true;
            }
        } catch (SQLException e) { e.printStackTrace(); }
        return false;
    }

    /**
     * 更新分类
     */
    public boolean update(Category cat) {
        String sql = "UPDATE category SET name = ?, pid = ? WHERE id = ?";
        try (Connection conn = C3p0Utils.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, cat.getName());
            ps.setInt(2, cat.getParent_id());
            ps.setInt(3, cat.getId());
            return ps.executeUpdate() > 0;
        } catch (SQLException e) { e.printStackTrace(); }
        return false;
    }

    /**
     * 移动分类到新父级（仅修改 pid，不触碰 name）
     */
    public boolean move(int id, int newParentId) {
        String sql = "UPDATE category SET pid = ? WHERE id = ?";
        try (Connection conn = C3p0Utils.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, newParentId);
            ps.setInt(2, id);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) { e.printStackTrace(); }
        return false;
    }

    /**
     * 删除分类（需确保没有子分类和商品）
     */
    public boolean delete(int id) {
        String sql = "DELETE FROM category WHERE id = ?";
        try (Connection conn = C3p0Utils.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, id);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) { e.printStackTrace(); }
        return false;
    }

    /**
     * 统计分类下的商品数量
     */
    public int getGoodsCount(int categoryId) {
        String sql = "SELECT COUNT(*) FROM goods WHERE category_id = ?";
        try (Connection conn = C3p0Utils.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, categoryId);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) return rs.getInt(1);
            }
        } catch (SQLException e) { e.printStackTrace(); }
        return 0;
    }

    private Category row2object(ResultSet rs) throws SQLException {
        Category c = new Category();
        c.setId(rs.getInt("id"));
        c.setName(rs.getString("name"));
        c.setParent_id(rs.getInt("pid"));
        return c;
    }
}
