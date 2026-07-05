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

@WebServlet("/updateProfile")
public class UpdateProfileServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        response.setContentType("text/html;charset=UTF-8");

        HttpSession session = request.getSession();
        User currentUser = (User) session.getAttribute("user");

        if (currentUser == null) {
            response.sendRedirect("login");
            return;
        }

        // --- 1. 先接收所有参数 ---
        String birthday = request.getParameter("birthday");
        String pointsStr = request.getParameter("points");
        String memberLevel = request.getParameter("memberLevel");

        // --- 2. 更新内存里的 currentUser 对象 ---
        if (birthday != null && !birthday.isEmpty()) currentUser.setBirthday(birthday);
        if (pointsStr != null && !pointsStr.isEmpty()) currentUser.setPoints(Integer.parseInt(pointsStr));
        if (memberLevel != null && !memberLevel.isEmpty()) currentUser.setMemberLevel(memberLevel);

        // --- 3. 调用 DAO 同步到 MySQL 数据库 ---
        UserDAO userDao = new UserDAO();
        userDao.updateUser(currentUser);

        // --- 4. 更新 Session，这样页面才会显示新数据 ---
        session.setAttribute("user", currentUser);

        // --- 5. 返回个人中心 ---
        response.sendRedirect("profile");
    }
}