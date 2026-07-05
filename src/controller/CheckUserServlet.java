package controller;

import dao.UserDAO;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet("/checkUser")
public class CheckUserServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws IOException {
        String email = request.getParameter("email");
        UserDAO userDao = new UserDAO(); // 确保这里实例化了对象

        // 调用我们刚刚补全的方法
        boolean isExists = userDao.checkEmailExists(email);

        if (isExists) {
            response.getWriter().write("exists");
        } else {
            response.getWriter().write("not_exists");
        }
    }
}