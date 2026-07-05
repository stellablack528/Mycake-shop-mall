package controller;

import dao.UserDAO;
import pojo.User;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet("/reg")
public class UserRegisterServlet extends HttpServlet {

    private UserDAO userDao = new UserDAO();

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // 1. 设置编码
        request.setCharacterEncoding("UTF-8");
        response.setContentType("text/html;charset=UTF-8");

        // 2. 获取前端表单数据
        String username = request.getParameter("username");
        String email = request.getParameter("email");
        String password = request.getParameter("password");
        String repassword = request.getParameter("repassword");
        String phone = request.getParameter("phone");
        int role = 0; // 默认普通用户
        try {
            role = Integer.parseInt(request.getParameter("role"));
            if (role != 0 && role != 1) role = 0; // 防止非法值
        } catch (NumberFormatException e) {
            role = 0;
        }

        // 3. 后端二次校验
        // 校验 1：非空校验
        if (username == null || "".equals(username.trim()) ||
                password == null || "".equals(password.trim())) {
            request.setAttribute("msg", "⚠️ 账号或密码不能为空哦！");
            request.getRequestDispatcher("reg.jsp").forward(request, response);
            return;
        }

        // 校验 2：两次密码一致性
        if (!password.equals(repassword)) {
            request.setAttribute("msg", "⚠️ 两次输入的密码不一致，请检查~");
            request.getRequestDispatcher("reg.jsp").forward(request, response);
            return;
        }

        // 校验 3：账号查重
        if (userDao.checkUserExists(username)) {
            request.setAttribute("msg", "⚠️ 该用户名已被占用，换一个试试吧！");
            request.getRequestDispatcher("reg.jsp").forward(request, response);
            return;
        }

        // 校验 4：邮箱查重 (新增加的防线)
        if (userDao.checkEmailExists(email)) {
            request.setAttribute("msg", "⚠️ 该邮箱已被注册过啦，直接去登录吧~");
            request.getRequestDispatcher("reg.jsp").forward(request, response);
            return;
        }

        // 4. 封装对象并执行注册
        User user = new User();
        user.setUsername(username);
        user.setEmail(email);
        user.setPassword(password);
        user.setPhone(phone);
        user.setRole(role);

        int result = userDao.registerUser(user);

        // 5. 结果处理
        if (result > 0) {
            request.setAttribute("msg", "✨ 💐 注册成功！欢迎加入 Stella 的工坊 💐 ✨");
            request.getRequestDispatcher("/Patisserie").forward(request, response);
        } else {
            request.setAttribute("msg", "❌ 服务器开小差了，请稍后再试");
            request.getRequestDispatcher("reg.jsp").forward(request, response);
        }
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        // GET 请求只展示注册页面，不做任何校验
        request.getRequestDispatcher("reg.jsp").forward(request, response);
    }
}
