package controller;

import dao.C3p0Utils;
import pojo.Address;
import pojo.User;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

/**
 * 收货地址 CRUD Servlet
 * 供 profile.jsp 调用（Ajax POST）
 */
@WebServlet("/AddressServlet")
public class AddressServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        doPost(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        response.setContentType("text/plain;charset=UTF-8");

        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");
        if (user == null) {
            response.getWriter().write("未登录");
            return;
        }

        String action = request.getParameter("action");
        if (action == null) action = "";

        try {
            switch (action) {
                case "add":
                    handleAdd(request, response, user.getId());
                    break;
                case "update":
                    handleUpdate(request, response, user.getId());
                    break;
                case "delete":
                    handleDelete(request, response, user.getId());
                    break;
                case "setDefault":
                    handleSetDefault(request, response, user.getId());
                    break;
                default:
                    response.getWriter().write("未知操作");
            }
        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().write("操作失败：" + e.getMessage());
        }
    }

    private void handleAdd(HttpServletRequest req, HttpServletResponse resp, int userId) throws Exception {
        String name   = req.getParameter("receiverName");
        String phone  = req.getParameter("receiverPhone");
        String prov   = req.getParameter("province");
        String city   = req.getParameter("city");
        String dist   = req.getParameter("district");
        String detail = req.getParameter("detailAddress");
        String isDef  = req.getParameter("isDefault");

        // 如果设为默认，先清除旧默认
        if ("1".equals(isDef)) {
            clearDefault(userId);
        }

        String sql = "INSERT INTO user_address (user_id, receiver_name, receiver_phone, province, city, district, detail_address, is_default) VALUES (?,?,?,?,?,?,?,?)";
        try (Connection conn = C3p0Utils.getAccountConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, userId);
            ps.setString(2, name);
            ps.setString(3, phone);
            ps.setString(4, prov);
            ps.setString(5, city);
            ps.setString(6, dist);
            ps.setString(7, detail);
            ps.setInt(8, "1".equals(isDef) ? 1 : 0);
            ps.executeUpdate();
        }
        refreshAddressSession(req, userId);
        resp.getWriter().write("success");
    }

    private void handleUpdate(HttpServletRequest req, HttpServletResponse resp, int userId) throws Exception {
        int addrId    = Integer.parseInt(req.getParameter("addressId"));
        String name   = req.getParameter("receiverName");
        String phone  = req.getParameter("receiverPhone");
        String prov   = req.getParameter("province");
        String city   = req.getParameter("city");
        String dist   = req.getParameter("district");
        String detail = req.getParameter("detailAddress");
        String isDef  = req.getParameter("isDefault");

        if ("1".equals(isDef)) {
            clearDefault(userId);
        }

        String sql = "UPDATE user_address SET receiver_name=?, receiver_phone=?, province=?, city=?, district=?, detail_address=?, is_default=? WHERE id=? AND user_id=?";
        try (Connection conn = C3p0Utils.getAccountConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, name);
            ps.setString(2, phone);
            ps.setString(3, prov);
            ps.setString(4, city);
            ps.setString(5, dist);
            ps.setString(6, detail);
            ps.setInt(7, "1".equals(isDef) ? 1 : 0);
            ps.setInt(8, addrId);
            ps.setInt(9, userId);
            ps.executeUpdate();
        }
        refreshAddressSession(req, userId);
        resp.getWriter().write("success");
    }

    private void handleDelete(HttpServletRequest req, HttpServletResponse resp, int userId) throws Exception {
        int addrId = Integer.parseInt(req.getParameter("id"));
        String sql = "DELETE FROM user_address WHERE id = ? AND user_id = ?";
        try (Connection conn = C3p0Utils.getAccountConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, addrId);
            ps.setInt(2, userId);
            ps.executeUpdate();
        }
        refreshAddressSession(req, userId);
        resp.getWriter().write("success");
    }

    private void handleSetDefault(HttpServletRequest req, HttpServletResponse resp, int userId) throws Exception {
        int addrId = Integer.parseInt(req.getParameter("id"));
        clearDefault(userId);
        String sql = "UPDATE user_address SET is_default = 1 WHERE id = ? AND user_id = ?";
        try (Connection conn = C3p0Utils.getAccountConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, addrId);
            ps.setInt(2, userId);
            ps.executeUpdate();
        }
        refreshAddressSession(req, userId);
        resp.getWriter().write("success");
    }

    private void clearDefault(int userId) throws Exception {
        String sql = "UPDATE user_address SET is_default = 0 WHERE user_id = ?";
        try (Connection conn = C3p0Utils.getAccountConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, userId);
            ps.executeUpdate();
        }
    }

    /** 操作完成后刷新 Session 中的地址列表 */
    private void refreshAddressSession(HttpServletRequest req, int userId) throws Exception {
        List<Address> list = new ArrayList<>();
        Address defaultAddress = null;
        String sql = "SELECT * FROM user_address WHERE user_id = ? ORDER BY is_default DESC, create_time DESC";
        try (Connection conn = C3p0Utils.getAccountConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, userId);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    Address addr = new Address(
                        rs.getInt("id"),
                        rs.getInt("user_id"),
                        rs.getString("receiver_name"),
                        rs.getString("receiver_phone"),
                        rs.getString("province"),
                        rs.getString("city"),
                        rs.getString("district"),
                        rs.getString("detail_address"),
                        rs.getInt("is_default")
                    );
                    list.add(addr);
                    if (addr.getIsDefault() == 1) defaultAddress = addr;
                }
            }
        }
        req.getSession().setAttribute("addressList", list);
        req.getSession().setAttribute("defaultAddress", defaultAddress);
    }
}
