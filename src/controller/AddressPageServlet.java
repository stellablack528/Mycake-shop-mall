package controller;

import dao.C3p0Utils;
import pojo.Address;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;
import java.lang.reflect.Method;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

@WebServlet("/address")
public class AddressPageServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        doPost(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        response.setContentType("text/html;charset=UTF-8");

        HttpSession session = request.getSession();

        // 从 Session 获取当前登录用户
        Object userObj = session.getAttribute("user");
        if (userObj != null) {
            int userId = 0;
            try {
                Method getIdMethod = userObj.getClass().getMethod("getId");
                userId = Integer.parseInt(getIdMethod.invoke(userObj).toString());
            } catch (Exception ignored) {
                try {
                    userId = Integer.parseInt(userObj.toString());
                } catch (Exception ex) {
                    // 无法获取用户ID，跳过地址加载
                }
            }

            // 加载该用户的地址列表
            if (userId > 0) {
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
                                if (addr.getIsDefault() == 1) {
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

        request.getRequestDispatcher("/address.jsp").forward(request, response);
    }
}
