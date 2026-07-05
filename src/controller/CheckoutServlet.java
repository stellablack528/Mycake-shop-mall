package controller;

import dao.C3p0Utils;
import pojo.Address;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.lang.reflect.Method;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

@WebServlet("/checkout")
public class CheckoutServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        doPost(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        response.setContentType("text/html;charset=UTF-8");

        HttpSession session = request.getSession();

        // 未登录用户不允许结账，重定向到登录页
        if (session.getAttribute("user") == null) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }

        // 加载用户收货地址列表（供地址选择弹窗使用）
        loadUserAddresses(session);

        // 购物车为空时也允许进入，checkout.jsp 会显示友好提示
        request.getRequestDispatcher("/checkout.jsp").forward(request, response);
    }

    /**
     * 从 account 库加载当前用户的收货地址列表及默认地址，存入 session
     */
    private void loadUserAddresses(HttpSession session) {
        Object userObj = session.getAttribute("user");
        if (userObj == null) return;

        int userId = 0;
        try {
            Method getIdMethod = userObj.getClass().getMethod("getId");
            userId = Integer.parseInt(getIdMethod.invoke(userObj).toString());
        } catch (Exception ignored) {
            return;
        }

        if (userId <= 0) return;

        try {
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
                        if (addr.getIsDefault() == 1 && defaultAddress == null) {
                            defaultAddress = addr;
                        }
                    }
                }
            }
            session.setAttribute("addressList", list);
            session.setAttribute("defaultAddress", defaultAddress);
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}
