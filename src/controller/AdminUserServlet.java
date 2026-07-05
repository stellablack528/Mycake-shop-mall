package controller;

import dao.UserDAO;
import pojo.User;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.io.PrintWriter;
import java.util.List;

/**
 * 消费者管理 - 冻结/解冻/查看用户列表
 */
@WebServlet("/adminUser")
public class AdminUserServlet extends HttpServlet {

    private UserDAO userDao = new UserDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        if (!checkAdmin(req, resp)) return;

        String action = req.getParameter("action");
        if ("list".equals(action) || action == null) {
            loadUserList(req);
            req.getRequestDispatcher("admin-user.jsp").forward(req, resp);
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        if (!checkAdmin(req, resp)) return;
        req.setCharacterEncoding("UTF-8");
        resp.setContentType("application/json;charset=UTF-8");
        PrintWriter out = resp.getWriter();

        String action = req.getParameter("action");
        boolean success = false;
        String msg = "";

        try {
            if ("freeze".equals(action)) {
                int userId = Integer.parseInt(req.getParameter("userId"));
                success = userDao.updateStatus(userId, 0);
                msg = success ? "账号已冻结，用户将无法登录" : "操作失败";
            }
            else if ("unfreeze".equals(action)) {
                int userId = Integer.parseInt(req.getParameter("userId"));
                success = userDao.updateStatus(userId, 1);
                msg = success ? "账号已解冻，用户可正常登录" : "操作失败";
            }
        } catch (Exception e) {
            msg = "操作异常: " + e.getMessage();
        }

        out.print("{\"success\":" + success + ",\"msg\":\"" + escape(msg) + "\"}");
        out.flush();
    }

    private void loadUserList(HttpServletRequest req) {
        String keyword = req.getParameter("keyword");
        int page = 1;
        try { page = Integer.parseInt(req.getParameter("page")); } catch (Exception e) {}
        int pageSize = 10;

        List<User> list = userDao.adminFindAll(keyword, page, pageSize);
        int total = userDao.adminCount(keyword);
        int totalPages = (int) Math.ceil((double) total / pageSize);

        req.setAttribute("userList", list);
        req.setAttribute("totalUsers", total);
        req.setAttribute("currentPage", page);
        req.setAttribute("totalPages", totalPages);
        req.setAttribute("keyword", keyword != null ? keyword : "");
        req.setAttribute("frozenCount", userDao.getFrozenCount());
        req.setAttribute("todayNewUsers", userDao.getTodayNewUsers());
    }

    private String escape(String s) {
        return s.replace("\\", "\\\\").replace("\"", "\\\"");
    }

    private boolean checkAdmin(HttpServletRequest req, HttpServletResponse resp) throws IOException {
        pojo.User user = (pojo.User) req.getSession().getAttribute("user");
        if (user == null || !user.isAdmin()) {
            resp.sendRedirect(req.getContextPath() + "/login");
            return false;
        }
        return true;
    }
}
