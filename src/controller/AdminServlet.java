package controller;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;

/**
 * 后台管理入口 - 权限验证 + 主页分发
 */
@WebServlet("/admin")
public class AdminServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        doPost(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        HttpSession session = req.getSession();
        pojo.User user = (pojo.User) session.getAttribute("user");

        // ===== 权限检查 =====
        if (user == null || !user.isAdmin()) {
            resp.sendRedirect(req.getContextPath() + "/login");
            return;
        }

        // 取 action 或 page 参数确定要展示的页面
        String page = req.getParameter("action");
        if (page == null || page.isEmpty()) {
            page = req.getParameter("page");
        }
        req.setAttribute("activePage", (page != null && !page.isEmpty()) ? page : "dashboard");
        // 直接转发，URL 保持 /admin 不暴露 .jsp 后缀
        req.getRequestDispatcher("admin.jsp").forward(req, resp);
    }
}
