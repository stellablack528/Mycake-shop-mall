package controller;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;

@WebServlet("/logout")
public class LogoutServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        // 1. 获取当前的 Session
        HttpSession session = request.getSession(false);

        if (session != null) {


            session.invalidate();
        }

        // 3. 安全重定向回首页

        response.sendRedirect(request.getContextPath() + "/Patisserie");
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        // 防止有人用 POST 请求恶意调退出，统一交给 doGet 处理
        doGet(request, response);
    }
}
