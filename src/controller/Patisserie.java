package controller;

import pojo.Goods;
import pojo.Category;
import services.GoodsService;
import dao.CategoryDao;
import dao.GoodsDao;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.ArrayList;
import java.util.List;

@WebServlet("/Patisserie")
public class Patisserie extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        String keyword = request.getParameter("searchName");
        String categoryIdStr = request.getParameter("categoryId");

        List<Goods> goodsList = null;

        // 判断是关键词查询还是类别查询
        if (categoryIdStr != null && !categoryIdStr.isEmpty()) {
            // 按类别查询
            int categoryId = Integer.parseInt(categoryIdStr);
            GoodsDao goodsDao = new GoodsDao();
            goodsList = goodsDao.findByCategory(categoryId);
        } else {
            // 按关键词查询
            GoodsService service = new GoodsService();
            goodsList = service.searchCakes(keyword);
        }

        // 每次请求都加载分类列表
        CategoryDao categoryDao = new CategoryDao();
        List<Category> categoryList = categoryDao.findParentCategories();
        request.setAttribute("categoryList", categoryList);

        // 转换成 Cake 列表
        List<Cake> allCakes = new ArrayList<>();
        if (goodsList != null) {
            for (Goods g : goodsList) {

                addCake(allCakes,
                        g.getId(),
                        g.getKeywords(),
                        g.getPrice(),
                        "res/images/" + g.getKeywords() + ".png",
                        "库存 " + g.getStock(),
                        g.getTaste(),
                        g.getMaterial()
                );
            }
        }

        // 分页
        int pageSize = 3;
        String pStr = request.getParameter("page");
        int currentPage = (pStr == null || pStr.isEmpty()) ? 1 : Integer.parseInt(pStr);
        int totalCount = allCakes.size();
        int totalPages = (int) Math.ceil((double) totalCount / pageSize);

        if (currentPage < 1) currentPage = 1;
        if (totalPages > 0 && currentPage > totalPages) currentPage = totalPages;

        int fromIndex = (currentPage - 1) * pageSize;
        int toIndex = Math.min(fromIndex + pageSize, totalCount);

        if (totalCount > 0) {
            request.setAttribute("cakeList", allCakes.subList(fromIndex, toIndex));
        }
        request.setAttribute("currentPage", currentPage);
        request.setAttribute("totalPages", totalPages);
        request.setAttribute("lastKeyword", keyword);
        request.setAttribute("currentCategory", categoryIdStr);

        request.getRequestDispatcher("patisserie.jsp").forward(request, response);
    }


    private void addCake(List<Cake> list, int id, String name, double price, String img, String intro, String mat, String taste) {
        Cake c = new Cake();
        c.setId(id);
        c.setName(name);
        c.setPrice(price);
        c.setImage(img);
        c.setIntro(intro);
        c.setMaterial(mat);
        c.setTaste(taste);
        list.add(c);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        doGet(request, response);
    }
}