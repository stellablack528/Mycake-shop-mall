package controller;

import pojo.User;
import dao.AccountC3p0Utils;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.text.SimpleDateFormat;
import java.util.Date;
import java.util.Map;

@WebServlet("/order/create")
public class OrderServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        response.setContentType("application/json;charset=UTF-8");
        HttpSession session = request.getSession();

        // 1. 安全拦截：确保用户已经登录
        User user = (User) session.getAttribute("user");
        if (user == null) {
            response.getWriter().write("{\"success\":false,\"message\":\"未检测到登录状态，请先登录\"}");
            return;
        }

        // 2. 接收前端打包传来的数据
        String payType = request.getParameter("payType");
        String totalPrice = request.getParameter("totalPrice");
        String address = request.getParameter("address");
        String selectedNamesStr = request.getParameter("selectedNames");
        String receiverName = request.getParameter("receiverName");
        String receiverPhone = request.getParameter("receiverPhone");

        // 3. 生成唯一的订单号与动态当前系统时间
        String orderId = "STELLA-" + System.currentTimeMillis();
        String createTime = new SimpleDateFormat("yyyy-MM-dd HH:mm:ss").format(new Date());

        // 4. 数据库持久化落盘
        Connection conn = null;
        PreparedStatement ps = null;
        try {
            conn = AccountC3p0Utils.getConnection();

            String sql = "INSERT INTO t_order (order_id, user_id, total_price, pay_type, create_time, status, address) VALUES (?, ?, ?, ?, ?, '2', ?)";
            ps = conn.prepareStatement(sql);
            ps.setString(1, orderId);
            ps.setInt(2, user.getId());
            ps.setString(3, totalPrice);
            ps.setString(4, payType);
            ps.setString(5, createTime);
            ps.setString(6, address);

            int rows = ps.executeUpdate();
            if (rows > 0) {
                // 5. 局部购物车清理：只移除已下单的商品
                if (selectedNamesStr != null && !selectedNamesStr.isEmpty()) {
                    String[] checkedNames = selectedNamesStr.split(",");
                    Map<?, ?> cart = (Map<?, ?>) session.getAttribute("cart");
                    if (cart != null) {
                        for (String name : checkedNames) {
                            cart.remove(name.trim());
                        }
                        if (cart.isEmpty()) {
                            session.removeAttribute("cart");
                        }
                    }
                }

                // 6. 计算积分（消费金额的整数部分作为积分）
                int earnedPoints = (int) Double.parseDouble(totalPrice);

                // 7. 将成功页需要用到的数据存入 session
                session.setAttribute("orderSuccess_orderId", orderId);
                session.setAttribute("orderSuccess_payMethod", payType);
                session.setAttribute("orderSuccess_receiverName", receiverName != null ? receiverName : "");
                session.setAttribute("orderSuccess_receiverPhone", receiverPhone != null ? receiverPhone : "");
                session.setAttribute("orderSuccess_receiverAddr", address != null ? address : "");
                session.setAttribute("orderSuccess_finalPay", totalPrice);
                session.setAttribute("orderSuccess_earnedPoints", earnedPoints);

                response.getWriter().write("{\"success\":true}");
            } else {
                response.getWriter().write("{\"success\":false,\"message\":\"数据库写入失败\"}");
            }
        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().write("{\"success\":false,\"message\":\"后端异常: " + e.getMessage() + "\"}");
        } finally {
            try { if(ps != null) ps.close(); if(conn != null) conn.close(); } catch(Exception ignored){}
        }
    }
}
