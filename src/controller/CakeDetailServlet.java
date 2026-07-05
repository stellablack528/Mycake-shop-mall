package controller;

import pojo.Goods;
import dao.GoodsDao;
import dao.CategoryDao;
import pojo.Category;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

@WebServlet("/cakeDetail")
public class CakeDetailServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        // 1. 获取主页传过来的 id
        String idStr = request.getParameter("id");

        if (idStr == null || idStr.isEmpty()) {
            response.sendRedirect(request.getContextPath() + "/Patisserie");
            return;
        }

        int cakeId = Integer.parseInt(idStr);
        GoodsDao goodsDao = new GoodsDao();

        // 2. 根据 id 从数据库中查出单个 Goods 详情
        Goods goods = goodsDao.findGoodsById(cakeId);

        if (goods == null) {
            response.sendRedirect(request.getContextPath() + "/Patisserie");
            return;
        }

        // 3. 把 Goods 的数据转成前端 index 习惯调用的 Cake 实体
        Cake cake = new Cake();
        cake.setId(goods.getId());
        cake.setName(goods.getKeywords());
        cake.setPrice(goods.getPrice());
        cake.setImage("res/images/" + goods.getKeywords() + ".png");
        cake.setIntro(goods.getKeywords() + "——" + goods.getTaste()); // 如果没有写详细描述，用口味合成
        cake.setMaterial(goods.getMaterial());
        cake.setTaste(goods.getTaste());
        cake.setStock(goods.getStock());
        cake.setSales(goods.getSales());

        // 💡 特殊处理：针对你刚加的第 13 号“托斯卡纳艳阳”，它的 material 里写了很长很美的介绍
        if(cake.getId() == 13) {
            cake.setIntro(goods.getMaterial());
        }

        // 4. 加载顶部的分类导航（防止页面头部的下拉菜单变空）
        CategoryDao categoryDao = new CategoryDao();
        List<Category> categoryList = categoryDao.findParentCategories();
        request.setAttribute("categoryList", categoryList);

        // 5. 将对象绑到 Request 域中，悄悄转发到具体 JSP
        request.setAttribute("cake", cake);
        request.getRequestDispatcher("/cakeDetail.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        doGet(request, response);
    }
}