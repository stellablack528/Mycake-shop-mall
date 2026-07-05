package controller;

import dao.C3p0Utils;
import dao.UserDAO;
import pojo.User;
import pojo.Order;
import pojo.Address;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

@WebServlet("/profile")
public class ProfileServlet extends HttpServlet {

    private UserDAO userDAO = new UserDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");

        if (user == null) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }

        // ===== 处理 deleteAddress 操作（GET 请求）=====
        String action = request.getParameter("action");
        if ("deleteAddress".equals(action)) {
            String idStr = request.getParameter("id");
            if (idStr != null && !idStr.isEmpty()) {
                Connection conn = null;
                PreparedStatement ps = null;
                try {
                    conn = C3p0Utils.getAccountConnection();
                    ps = conn.prepareStatement("DELETE FROM user_address WHERE id = ? AND user_id = ?");
                    ps.setInt(1, Integer.parseInt(idStr));
                    ps.setInt(2, user.getId());
                    ps.executeUpdate();
                    session.setAttribute("message", "地址已成功删除！");
                } catch (Exception e) {
                    e.printStackTrace();
                    session.setAttribute("error", "删除地址失败");
                } finally {
                    try { if(ps != null) ps.close(); if(conn != null) conn.close(); } catch(Exception ignored){}
                }
            }
            response.sendRedirect(request.getContextPath() + "/profile");
            return;
        }

        // 刷新用户信息（拿到最新的gender、phone等）
        User freshUser = userDAO.findById(user.getId());
        if (freshUser != null) {
            session.setAttribute("user", freshUser);
            user = freshUser;
        }

        List<Order> orderList = new ArrayList<>();
        Map<String, Integer> statusCountMap = new HashMap<>();
        // 初始化各状态计数
        String[] allStatus = {"1","2","3","4","5","6","7"};
        for (String s : allStatus) statusCountMap.put(s, 0);

        List<Address> addressList = new ArrayList<>();
        Address defaultAddress = null;

        Connection conn = null;
        PreparedStatement psOrder = null;
        ResultSet rsOrder = null;
        PreparedStatement psAddr = null;
        ResultSet rsAddr = null;

        try {
            conn = C3p0Utils.getAccountConnection();

            // 1. 查询订单
            String sqlOrder = "SELECT * FROM t_order WHERE user_id = ? ORDER BY id DESC";
            psOrder = conn.prepareStatement(sqlOrder);
            psOrder.setInt(1, user.getId());
            rsOrder = psOrder.executeQuery();

            while (rsOrder.next()) {
                Order order = new Order();
                order.setId(rsOrder.getInt("id"));
                order.setOrderId(rsOrder.getString("order_id"));
                order.setUserId(rsOrder.getInt("user_id"));
                order.setTotalPrice(rsOrder.getBigDecimal("total_price"));
                order.setPayType(rsOrder.getString("pay_type"));
                order.setCreateTime(rsOrder.getString("create_time"));
                String statusCode = rsOrder.getString("status");
                order.setStatus(statusCode);
                try { order.setAddress(rsOrder.getString("address")); } catch (Exception ignored) {}
                orderList.add(order);

                // 统计状态数量
                if (statusCode != null && statusCountMap.containsKey(statusCode)) {
                    statusCountMap.put(statusCode, statusCountMap.get(statusCode) + 1);
                }
            }

            // 2. 查询地址列表
            String sqlAddr = "SELECT * FROM user_address WHERE user_id = ? ORDER BY is_default DESC, create_time DESC";
            psAddr = conn.prepareStatement(sqlAddr);
            psAddr.setInt(1, user.getId());
            rsAddr = psAddr.executeQuery();

            while (rsAddr.next()) {
                Address addr = new Address(
                        rsAddr.getInt("id"),
                        rsAddr.getInt("user_id"),
                        rsAddr.getString("receiver_name"),
                        rsAddr.getString("receiver_phone"),
                        rsAddr.getString("province"),
                        rsAddr.getString("city"),
                        rsAddr.getString("district"),
                        rsAddr.getString("detail_address"),
                        rsAddr.getInt("is_default")
                );
                addressList.add(addr);
                if (addr.getIsDefault() == 1) {
                    defaultAddress = addr;
                }
            }

        } catch (Exception e) {
            e.printStackTrace();
        } finally {
            try { if(rsOrder != null) rsOrder.close(); if(psOrder != null) psOrder.close(); } catch(Exception ignored){}
            try { if(rsAddr != null) rsAddr.close(); if(psAddr != null) psAddr.close(); } catch(Exception ignored){}
            try { if(conn != null) conn.close(); } catch(Exception ignored){}
        }

        request.setAttribute("userOrders", orderList);
        request.setAttribute("statusCountMap", statusCountMap);
        session.setAttribute("addressList", addressList);
        session.setAttribute("defaultAddress", defaultAddress);

        request.getRequestDispatcher("/profile.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        response.setContentType("text/html;charset=UTF-8");

        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");

        if (user == null) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }

        String action = request.getParameter("action");

        try {
            // ========== 更新邮箱 ==========
            if ("updateEmail".equals(action)) {
                String email = request.getParameter("email");
                if (email != null && !email.trim().isEmpty()) {
                    if (!userDAO.checkEmailExistsExcludeSelf(email.trim(), user.getId())) {
                        user.setEmail(email.trim());
                        userDAO.updateUser(user);
                        refreshSession(session, user.getId());
                        session.setAttribute("message", "邮箱更新成功！");
                    } else {
                        session.setAttribute("error", "邮箱已被其他用户绑定");
                    }
                }
            }

            // ========== 更新电话 ==========
            else if ("updatePhone".equals(action)) {
                String phone = request.getParameter("phone");
                if (phone != null && !phone.trim().isEmpty()) {
                    if (!userDAO.checkPhoneExists(phone.trim(), user.getId())) {
                        user.setPhone(phone.trim());
                        userDAO.updateUser(user);
                        refreshSession(session, user.getId());
                        session.setAttribute("message", "手机号更新成功！");
                    } else {
                        session.setAttribute("error", "手机号已被其他用户绑定");
                    }
                }
            }

            // ========== 更新性别 ==========
            else if ("updateGender".equals(action)) {
                String gender = request.getParameter("gender");
                if (gender != null && gender.matches("[012]")) {
                    user.setGender(gender);
                    userDAO.updateUser(user);
                    refreshSession(session, user.getId());
                    session.setAttribute("message", "性别设置成功！");
                }
            }

            // ========== 更新生日 ==========
            else if ("updateBirthday".equals(action)) {
                String birthday = request.getParameter("birthday");
                if (birthday != null && !birthday.trim().isEmpty()) {
                    user.setBirthday(birthday.trim());
                    userDAO.updateUser(user);
                    refreshSession(session, user.getId());
                    session.setAttribute("message", "生日设置成功！");
                }
            }

            // ========== 修改密码 ==========
            else if ("updatePassword".equals(action)) {
                String oldPwd = request.getParameter("oldPwd");
                String newPwd = request.getParameter("newPwd");
                if (oldPwd != null && newPwd != null && !newPwd.trim().isEmpty()) {
                    User dbUser = userDAO.findById(user.getId());
                    if (dbUser != null && oldPwd.equals(dbUser.getPassword())) {
                        userDAO.updatePassword(user.getId(), newPwd.trim());
                        user.setPassword(newPwd.trim());
                        session.setAttribute("user", user);
                        session.setAttribute("message", "密码修改成功！");
                    } else {
                        session.setAttribute("error", "原密码输入错误，请重试！");
                    }
                }
            }

            // ========== 账户充值 ==========
            else if ("recharge".equals(action)) {
                String amountStr = request.getParameter("amount");
                if (amountStr != null && !amountStr.isEmpty()) {
                    java.math.BigDecimal amount = new java.math.BigDecimal(amountStr);
                    userDAO.updateBalance(user.getId(), amount);
                    refreshSession(session, user.getId());
                    session.setAttribute("message", "储值成功！已成功充值 ¥" + amount + " 到您的账户");
                }
            }

            // ========== 更新头像 ==========
            else if ("updateAvatar".equals(action)) {
                String avatarPath = request.getParameter("avatarPath");
                if (avatarPath != null && !avatarPath.trim().isEmpty()) {
                    user.setAvatar(avatarPath.trim());
                    userDAO.updateUser(user);
                    refreshSession(session, user.getId());
                    session.setAttribute("message", "头像更换成功！");
                }
            }

            // ========== 新增收货地址 ==========
            else if ("addAddress".equals(action)) {
                String consignee = request.getParameter("consignee");
                String phone = request.getParameter("phone");
                String region = request.getParameter("region");
                String detail = request.getParameter("detail");

                if (consignee != null && phone != null && region != null && detail != null) {
                    Connection conn = C3p0Utils.getAccountConnection();
                    PreparedStatement psAddr = null;
                    try {
                        String sqlAddr = "INSERT INTO user_address (user_id, receiver_name, receiver_phone, province, city, district, detail_address, is_default, create_time) VALUES (?, ?, ?, ?, '', '', ?, 0, NOW())";
                        psAddr = conn.prepareStatement(sqlAddr);
                        psAddr.setInt(1, user.getId());
                        psAddr.setString(2, consignee.trim());
                        psAddr.setString(3, phone.trim());
                        psAddr.setString(4, region.trim());
                        psAddr.setString(5, detail.trim());
                        psAddr.executeUpdate();
                        session.setAttribute("message", "收货地址添加成功！");
                    } finally {
                        try { if(psAddr != null) psAddr.close(); if(conn != null) conn.close(); } catch(Exception ignored){}
                    }
                }
            }

        } catch (Exception e) {
            e.printStackTrace();
            session.setAttribute("error", "操作失败：" + e.getMessage());
        }

        response.sendRedirect(request.getContextPath() + "/profile");
    }

    /** 刷新 session 中的用户数据 */
    private void refreshSession(HttpSession session, int userId) {
        User fresh = userDAO.findById(userId);
        if (fresh != null) {
            session.setAttribute("user", fresh);
        }
    }
}
