package controller;

import dao.UserDAO;
import pojo.User;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;

@WebServlet("/changePassword")
public class PasswordChangeServlet extends HttpServlet {

    private UserDAO userDAO = new UserDAO();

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

        String oldPwd = request.getParameter("oldPassword");
        String newPwd = request.getParameter("newPassword");
        String confirmPwd = request.getParameter("confirmPassword");

        if (oldPwd == null || newPwd == null || confirmPwd == null) {
            response.getWriter().write("参数不完整");
            return;
        }

        // 校验原密码
        User checkUser = userDAO.login(user.getUsername(), oldPwd);
        if (checkUser == null) {
            response.getWriter().write("原密码错误");
            return;
        }

        if (!newPwd.equals(confirmPwd)) {
            response.getWriter().write("两次新密码不一致");
            return;
        }

        if (newPwd.length() < 6) {
            response.getWriter().write("新密码长度至少6位");
            return;
        }

        boolean ok = userDAO.updatePassword(user.getId(), newPwd);
        if (ok) {
            // 密码修改成功 → 销毁当前session，强制重新登录
            session.invalidate();
            response.getWriter().write("success");
        } else {
            response.getWriter().write("修改失败");
        }
    }
}
