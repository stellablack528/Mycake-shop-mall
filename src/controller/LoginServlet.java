package controller;

import dao.UserDAO;
import pojo.User;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;

@WebServlet("/login")
public class LoginServlet extends HttpServlet {
    // Stella's Patisserie - 登录控制器（支持用户/管理员双身份）

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        // 展示登录页面
        request.getRequestDispatcher("login.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        // 1. 设置编码，处理中文账号
        request.setCharacterEncoding("UTF-8");

        // 2. 获取前端参数
        String name = request.getParameter("username");
        String pass = request.getParameter("password");
        String loginRole = request.getParameter("loginRole"); // user / admin

        UserDAO dao = new UserDAO();
        User user = dao.findUserByName(name);

        if (user == null) {
            // 情况 A: 账号不存在
            request.setAttribute("msg", "该账号不存在，请点击下方注册账号");
            request.getRequestDispatcher("login.jsp").forward(request, response);
        } else if (!user.getPassword().equals(pass)) {
            // 情况 B: 密码对不上
            request.setAttribute("msg", "账号或密码错误，请再试一次");
            request.getRequestDispatcher("login.jsp").forward(request, response);
        } else if (user.getStatus() == 0) {
            // 情况 C: 账号被冻结
            request.setAttribute("msg", "该账号已被冻结，请联系管理员");
            request.getRequestDispatcher("login.jsp").forward(request, response);
        } else if ("admin".equals(loginRole) && !user.isAdmin()) {
            // 情况 D: 选择管理员身份但实际不是管理员
            request.setAttribute("msg", "您不是管理员，请以普通顾客身份登录");
            request.getRequestDispatcher("login.jsp").forward(request, response);
        } else {
            // 登录成功
            HttpSession session = request.getSession();
            session.setAttribute("user", user);

            // 根据角色跳转不同页面
            if ("admin".equals(loginRole) && user.isAdmin()) {
                response.sendRedirect(request.getContextPath() + "/admin");
            } else {
                response.sendRedirect(request.getContextPath() + "/Patisserie");
            }
        }
    }
}
