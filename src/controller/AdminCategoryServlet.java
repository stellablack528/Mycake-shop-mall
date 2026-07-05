package controller;

import dao.CategoryDao;
import pojo.Category;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;
import java.io.PrintWriter;

/**
 * 商品类型管理 - 树形CRUD
 * 支持增删改查、层级移动、拖拽排序
 */
@WebServlet("/adminCategory")
public class AdminCategoryServlet extends HttpServlet {

    private CategoryDao categoryDao = new CategoryDao();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        if (!checkAdmin(req, resp)) return;

        String action = req.getParameter("action");

        if ("tree".equals(action)) {
            // 返回JSON格式的分类树
            resp.setContentType("application/json;charset=UTF-8");
            PrintWriter out = resp.getWriter();
            java.util.List<Category> tree = categoryDao.buildTree();
            out.print(toJsonTree(tree, 0));
            out.flush();
        } else if ("list".equals(action)) {
            // 刷新分类列表
            req.setAttribute("categoryTree", categoryDao.buildTree());
            req.setAttribute("allCategories", categoryDao.findAll());
            req.getRequestDispatcher("admin-category.jsp").forward(req, resp);
        } else {
            // 默认加载页面
            req.setAttribute("categoryTree", categoryDao.buildTree());
            req.setAttribute("allCategories", categoryDao.findAll());
            req.getRequestDispatcher("admin-category.jsp").forward(req, resp);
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
            if ("add".equals(action)) {
                Category cat = new Category();
                cat.setName(req.getParameter("name"));
                int parentId = Integer.parseInt(req.getParameter("parentId"));
                cat.setParent_id(parentId);
                int sortOrder = 0;
                try { sortOrder = Integer.parseInt(req.getParameter("sortOrder")); } catch (Exception e) {}
                cat.setGoodsCount(sortOrder);
                success = categoryDao.add(cat);
                msg = success ? "分类添加成功！" : "添加失败";
            }
            else if ("update".equals(action)) {
                Category cat = new Category();
                cat.setId(Integer.parseInt(req.getParameter("id")));
                cat.setName(req.getParameter("name"));
                cat.setParent_id(Integer.parseInt(req.getParameter("parentId")));
                success = categoryDao.update(cat);
                msg = success ? "分类修改成功！" : "修改失败";
            }
            else if ("delete".equals(action)) {
                int id = Integer.parseInt(req.getParameter("id"));
                int goodsCount = categoryDao.getGoodsCount(id);
                if (goodsCount > 0) {
                    success = false;
                    msg = "该分类下还有 " + goodsCount + " 个商品，无法删除！请先移动或删除关联商品。";
                } else {
                    success = categoryDao.delete(id);
                    msg = success ? "分类已删除！" : "删除失败";
                }
            }
            else if ("move".equals(action)) {
                // 移动分类到新父级（只改 pid，保留 name）
                int id = Integer.parseInt(req.getParameter("id"));
                int newParentId = Integer.parseInt(req.getParameter("newParentId"));
                success = categoryDao.move(id, newParentId);
                msg = success ? "分类已移动！" : "移动失败";
            }
        } catch (Exception e) {
            msg = "操作异常: " + e.getMessage();
        }

        out.print("{\"success\":" + success + ",\"msg\":\"" + msg + "\"}");
        out.flush();
    }

    /** 将树结构转为JSON */
    private String toJsonTree(java.util.List<Category> list, int depth) {
        StringBuilder sb = new StringBuilder("[");
        for (int i = 0; i < list.size(); i++) {
            Category c = list.get(i);
            sb.append("{");
            sb.append("\"id\":").append(c.getId()).append(",");
            sb.append("\"name\":\"").append(escapeJson(c.getName())).append("\",");
            sb.append("\"parentId\":").append(c.getParent_id()).append(",");
            sb.append("\"level\":").append(depth).append(",");
            sb.append("\"hasChildren\":").append(c.hasChildren()).append(",");
            sb.append("\"children\":");
            if (c.hasChildren()) {
                sb.append(toJsonTree(c.getChildren(), depth + 1));
            } else {
                sb.append("[]");
            }
            sb.append("}");
            if (i < list.size() - 1) sb.append(",");
        }
        sb.append("]");
        return sb.toString();
    }

    private String escapeJson(String s) {
        return s.replace("\\", "\\\\").replace("\"", "\\\"").replace("\n", "\\n");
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
