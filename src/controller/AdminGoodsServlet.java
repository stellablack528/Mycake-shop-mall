package controller;

import dao.GoodsDao;
import dao.CategoryDao;
import pojo.Goods;
import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.Part;
import java.io.File;
import java.io.IOException;
import java.io.PrintWriter;
import java.util.ArrayList;
import java.util.List;
import java.util.UUID;

/**
 * 商品管理 - CRUD + 多图上传 + 批量操作 + 分页
 */
@WebServlet("/adminGoods")
@MultipartConfig(
    fileSizeThreshold = 1024 * 1024,
    maxFileSize = 1024 * 1024 * 10,
    maxRequestSize = 1024 * 1024 * 50
)
public class AdminGoodsServlet extends HttpServlet {

    private GoodsDao goodsDao = new GoodsDao();
    private CategoryDao categoryDao = new CategoryDao();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        if (!checkAdmin(req, resp)) return;

        String action = req.getParameter("action");
        req.setAttribute("categoryList", categoryDao.findAll());

        if ("list".equals(action) || action == null) {
            loadGoodsList(req);
            req.getRequestDispatcher("admin-goods.jsp").forward(req, resp);
        }
        else if ("edit".equals(action)) {
            int id = Integer.parseInt(req.getParameter("id"));
            Goods goods = goodsDao.adminFindGoodsById(id);
            req.setAttribute("goods", goods);
            req.setAttribute("goodsImages", goodsDao.getImages(id));
            loadGoodsList(req);
            req.getRequestDispatcher("admin-goods.jsp").forward(req, resp);
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");
        resp.setContentType("application/json;charset=UTF-8");
        PrintWriter out = resp.getWriter();

        // 先做权限检查，失败则返回 JSON 错误而非重定向（前端 fetch 期望 JSON）
        pojo.User adminUser = (pojo.User) req.getSession().getAttribute("user");
        if (adminUser == null || !adminUser.isAdmin()) {
            out.print("{\"success\":false,\"msg\":\"登录已过期，请重新登录\"}");
            out.flush();
            return;
        }

        String action = req.getParameter("action");
        boolean success = false;
        String msg = "";

        try {
            if ("add".equals(action)) {
                Goods g = buildGoodsFromRequest(req);
                success = goodsDao.add(g);
                if (success && g.getId() > 0) {
                    // 处理多图上传
                    String[] urls = handleImageUpload(req, g.getId());
                    if (urls != null && urls.length > 0) {
                        goodsDao.saveImages(g.getId(), urls);
                        // 设置第一张为主图
                        if (g.getImage() == null || g.getImage().isEmpty()) {
                            g.setImage(urls[0]);
                            goodsDao.update(g); // 更新主图
                        }
                    }
                }
                msg = success ? "商品上架成功！" : "添加失败";
            }
            else if ("update".equals(action)) {
                Goods g = buildGoodsFromRequest(req);
                success = goodsDao.update(g);
                // 处理新增图片
                String[] urls = handleImageUpload(req, g.getId());
                if (urls != null && urls.length > 0) {
                    goodsDao.saveImages(g.getId(), urls);
                }
                msg = success ? "商品信息已更新！" : "更新失败";
            }
            else if ("onSale".equals(action)) {
                int id = Integer.parseInt(req.getParameter("id"));
                success = goodsDao.updateStatus(id, 1);
                msg = success ? "已重新上架" : "操作失败";
            }
            else if ("offSale".equals(action)) {
                int id = Integer.parseInt(req.getParameter("id"));
                success = goodsDao.updateStatus(id, 0);
                msg = success ? "已下架，该商品将不再被用户搜索到" : "操作失败";
            }
            else if ("batchOnSale".equals(action)) {
                List<Integer> ids = parseIds(req.getParameter("ids"));
                int count = goodsDao.batchUpdateStatus(ids, 1);
                success = count > 0;
                msg = "成功上架 " + count + " 个商品";
            }
            else if ("batchOffSale".equals(action)) {
                List<Integer> ids = parseIds(req.getParameter("ids"));
                int count = goodsDao.batchUpdateStatus(ids, 0);
                success = count > 0;
                msg = "成功下架 " + count + " 个商品";
            }
            else if ("batchPrice".equals(action)) {
                List<Integer> ids = parseIds(req.getParameter("ids"));
                double offset = Double.parseDouble(req.getParameter("priceOffset"));
                int count = goodsDao.batchUpdatePrice(ids, offset);
                success = count > 0;
                msg = "成功修改 " + count + " 个商品价格";
            }
            else if ("batchDiscount".equals(action)) {
                List<Integer> ids = parseIds(req.getParameter("ids"));
                double discount = Double.parseDouble(req.getParameter("discount"));
                int count = goodsDao.batchUpdateDiscount(ids, discount);
                success = count > 0;
                msg = "成功修改 " + count + " 个商品折扣";
            }
        } catch (Exception e) {
            msg = "操作异常: " + e.getMessage();
            e.printStackTrace();
        }

        out.print("{\"success\":" + success + ",\"msg\":\"" + escape(msg) + "\"}");
        out.flush();
    }

    private void loadGoodsList(HttpServletRequest req) {
        String keyword = req.getParameter("keyword");
        Integer categoryId = parseOrNull(req.getParameter("categoryId"));
        Integer status = parseOrNull(req.getParameter("status"));
        Double minPrice = parseDoubleOrNull(req.getParameter("minPrice"));
        Double maxPrice = parseDoubleOrNull(req.getParameter("maxPrice"));
        Integer minSales = parseOrNull(req.getParameter("minSales"));
        Integer maxSales = parseOrNull(req.getParameter("maxSales"));

        int page = 1;
        try { page = Integer.parseInt(req.getParameter("page")); } catch (Exception e) {}
        int pageSize = 10;

        List<Goods> list = goodsDao.adminFindAll(keyword, categoryId, status,
                minPrice, maxPrice, minSales, maxSales, page, pageSize);
        int total = goodsDao.adminCount(keyword, categoryId, status,
                minPrice, maxPrice, minSales, maxSales);
        int totalPages = (int) Math.ceil((double) total / pageSize);

        req.setAttribute("goodsList", list);
        req.setAttribute("totalGoods", total);
        req.setAttribute("currentPage", page);
        req.setAttribute("totalPages", totalPages);
        req.setAttribute("keyword", keyword != null ? keyword : "");
        req.setAttribute("filterCategoryId", categoryId);
        req.setAttribute("filterStatus", status);
        req.setAttribute("minPrice", minPrice);
        req.setAttribute("maxPrice", maxPrice);
        req.setAttribute("minSales", minSales);
        req.setAttribute("maxSales", maxSales);
    }

    private Goods buildGoodsFromRequest(HttpServletRequest req) {
        Goods g = new Goods();
        String idStr = req.getParameter("id");
        if (idStr != null && !idStr.isEmpty()) g.setId(Integer.parseInt(idStr));
        g.setKeywords(req.getParameter("keywords"));
        try { g.setPrice(Double.parseDouble(req.getParameter("price"))); } catch (Exception e) {}
        try { g.setStock(Integer.parseInt(req.getParameter("stock"))); } catch (Exception e) {}
        g.setTaste(req.getParameter("taste"));
        g.setMaterial(req.getParameter("material"));
        g.setDescription(req.getParameter("description"));
        g.setImage(req.getParameter("image"));

        String catId = req.getParameter("categoryId");
        if (catId != null && !catId.isEmpty() && !"null".equals(catId)) {
            g.setCategoryId(Integer.parseInt(catId));
        }
        try { g.setDiscount(Double.parseDouble(req.getParameter("discount"))); } catch (Exception e) {
            g.setDiscount(1.0);
        }
        return g;
    }

    /** 处理多文件上传，返回保存的相对路径数组 */
    private String[] handleImageUpload(HttpServletRequest req, int goodsId) throws IOException, ServletException {
        String uploadDir = req.getServletContext().getRealPath("/") + "upload" + File.separator + "goods" + File.separator + goodsId;
        File dir = new File(uploadDir);
        if (!dir.exists()) dir.mkdirs();

        List<String> urls = new ArrayList<>();
        for (Part part : req.getParts()) {
            if (!"images".equals(part.getName())) continue;
            String fileName = getSubmittedFileName(part);
            if (fileName == null || fileName.isEmpty()) continue;
            // 生成唯一文件名
            String ext = fileName.substring(fileName.lastIndexOf("."));
            String newName = UUID.randomUUID().toString().substring(0, 8) + ext;
            part.write(uploadDir + File.separator + newName);
            urls.add("upload/goods/" + goodsId + "/" + newName);
        }
        return urls.toArray(new String[0]);
    }

    private String getSubmittedFileName(Part part) {
        String header = part.getHeader("content-disposition");
        if (header == null) return null;
        for (String token : header.split(";")) {
            token = token.trim();
            if (token.startsWith("filename")) {
                String name = token.substring(token.indexOf("=") + 1).trim();
                return name.replace("\"", "");
            }
        }
        return null;
    }

    private List<Integer> parseIds(String idsStr) {
        List<Integer> ids = new ArrayList<>();
        if (idsStr == null || idsStr.isEmpty()) return ids;
        for (String p : idsStr.split(",")) {
            try { ids.add(Integer.parseInt(p.trim())); } catch (Exception e) {}
        }
        return ids;
    }

    private Integer parseOrNull(String s) {
        if (s == null || s.isEmpty()) return null;
        try { return Integer.parseInt(s); } catch (Exception e) { return null; }
    }

    private Double parseDoubleOrNull(String s) {
        if (s == null || s.isEmpty()) return null;
        try { return Double.parseDouble(s); } catch (Exception e) { return null; }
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
