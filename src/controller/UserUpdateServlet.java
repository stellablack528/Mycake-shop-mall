package controller;

import dao.UserDAO;
import pojo.User;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;

@WebServlet("/userUpdate")
public class UserUpdateServlet extends HttpServlet {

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

        String field = request.getParameter("field"); // gender | phone | email | avatar | birthday
        String value = request.getParameter("value");

        if (field == null || value == null || value.trim().isEmpty()) {
            response.getWriter().write("参数错误");
            return;
        }

        value = value.trim();

        // 头像更新
        if ("avatar".equals(field)) {
            user.setAvatar(value);
            boolean ok = userDAO.updateAvatar(user.getId(), value);
            if (ok) {
                User fresh = userDAO.findById(user.getId());
                if (fresh != null) session.setAttribute("user", fresh);
                response.getWriter().write("success");
            } else {
                response.getWriter().write("更新失败");
            }
            return;
        }

        // 唯一性校验
        if ("phone".equals(field)) {
            if (userDAO.checkPhoneExists(value, user.getId())) {
                response.getWriter().write("手机号已被其他用户绑定");
                return;
            }
            user.setPhone(value);
        } else if ("email".equals(field)) {
            if (userDAO.checkEmailExistsExcludeSelf(value, user.getId())) {
                response.getWriter().write("邮箱已被其他用户绑定");
                return;
            }
            user.setEmail(value);
        } else if ("gender".equals(field)) {
            if (!value.matches("[012]")) {
                response.getWriter().write("性别参数错误");
                return;
            }
            user.setGender(value);
        } else if ("birthday".equals(field)) {
            user.setBirthday(value);
        } else {
            response.getWriter().write("未知字段");
            return;
        }

        boolean ok = userDAO.updateUser(user);
        if (ok) {
            // 刷新session
            User fresh = userDAO.findById(user.getId());
            if (fresh != null) session.setAttribute("user", fresh);
            response.getWriter().write("success");
        } else {
            response.getWriter().write("更新失败");
        }
    }
}
