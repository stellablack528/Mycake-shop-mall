package controller;

import dao.CategoryDao;
import dao.GoodsDao;
import pojo.Category;
import pojo.Goods;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.*;

/**
 * 欢迎页控制器
 * 访问路径: /home
 * 功能: 加载分类列表、推荐商品、统计数据，转发到 home.jsp
 */
@WebServlet("/home")
public class HomeServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        // 1. 加载分类列表（用于左侧导航栏）
        CategoryDao categoryDao = new CategoryDao();
        List<Category> categoryList = categoryDao.findParentCategories();
        request.setAttribute("categoryList", categoryList);

        // 2. 加载推荐商品（热销 TOP 6）+ 全部商品（用于统计）
        GoodsDao goodsDao = new GoodsDao();
        List<Goods> featuredGoods = goodsDao.topSales(6);
        request.setAttribute("featuredGoods", featuredGoods != null ? featuredGoods : new ArrayList<>());
        List<Goods> allGoods = goodsDao.findAll();

        // 3. 统计数据
        Map<String, Object> stats = new HashMap<>();
        try {
            int totalGoods = (allGoods != null) ? allGoods.size() : 0;
            stats.put("totalGoods", totalGoods);
            stats.put("totalCategories", categoryList.size());
            // 随机挑一个今日推荐
            if (allGoods != null && !allGoods.isEmpty()) {
                Random rand = new Random();
                Goods todayPick = allGoods.get(rand.nextInt(allGoods.size()));
                stats.put("todayPick", todayPick);
                stats.put("todayPickImage", "res/images/" + todayPick.getKeywords() + ".png");
            }
        } catch (Exception e) {
            stats.put("totalGoods", 0);
            stats.put("totalCategories", 0);
        }
        request.setAttribute("homeStats", stats);

        // 4. 处理搜索关键词传递
        String keyword = request.getParameter("searchName");
        if (keyword != null && !keyword.isEmpty()) {
            request.setAttribute("lastKeyword", keyword);
        }

        // 转发到欢迎页
        request.getRequestDispatcher("/home.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        doGet(request, response);
    }
}
