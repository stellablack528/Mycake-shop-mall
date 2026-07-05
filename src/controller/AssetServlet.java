package controller;

import dao.UserDAO;
import pojo.User;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.math.BigDecimal;

@WebServlet("/assetAction")
public class AssetServlet extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws IOException {
        // 设置响应编码，防止返回给前端的提示乱码
        response.setContentType("text/html;charset=UTF-8");

        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");

        if (user == null) {
            response.getWriter().write("error: 请先登录账号哦");
            return;
        }

        String action = request.getParameter("action");
        UserDAO userDao = new UserDAO();

        try {
            if ("recharge".equals(action)) {
                String amountStr = request.getParameter("amount");
                BigDecimal amount = new BigDecimal(amountStr);

                // 调用 DAO 更新余额
                if (userDao.updateBalance(user.getId(), amount)) {
                    // 只输出纯文本告诉前端成功了，不重定向页面
                    response.getWriter().write("success");
                } else {
                    response.getWriter().write("error: 余额充值失败");
                }
            } else if ("exchange".equals(action)) {
                String pointsStr = request.getParameter("points");
                int pointsToDeduct = -Integer.parseInt(pointsStr); // 扣积分传入负数

                // 调用 DAO 更新积分
                if (userDao.updatePoints(user.getId(), pointsToDeduct)) {
                    // 同样只输出纯文本标识
                    response.getWriter().write("success");
                } else {
                    response.getWriter().write("error: 您的可用积分不够噢");
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().write("error: 服务器处理异常，请稍后再试");
        }
    }
}