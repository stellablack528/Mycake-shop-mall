package controller;

import dao.GoodsDao;
import dao.UserDAO;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

/**
 * 商业智能仪表盘 - 数据统计与图表数据
 */
@WebServlet("/adminDashboard")
public class AdminDashboardServlet extends HttpServlet {

    private GoodsDao goodsDao = new GoodsDao();
    private UserDAO userDao = new UserDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        if (!checkAdmin(req, resp)) return;

        String dataType = req.getParameter("dataType");

        if (dataType != null) {
            resp.setContentType("application/json;charset=UTF-8");
            resp.getWriter().print(getChartData(dataType));
            return;
        }

        Map<String, Object> stats = new HashMap<>();

        // 核心指标
        stats.put("totalSales", goodsDao.getTotalSales());
        stats.put("totalGoods", goodsDao.getTotalCount());
        stats.put("totalUsers", userDao.getTotalUserCount());
        stats.put("todayNewUsers", userDao.getTodayNewUsers());
        stats.put("totalOrders", goodsDao.getTotalOrders());
        stats.put("todayOrders", goodsDao.getTodayOrders());
        stats.put("todaySales", goodsDao.getTodaySales());
        stats.put("frozenCount", userDao.getFrozenCount());

        // 性别分布
        int[] genderDist = userDao.getGenderDistribution();
        stats.put("maleCount", genderDist[0]);
        stats.put("femaleCount", genderDist[1]);
        stats.put("unknownGender", genderDist[2]);

        // 畅销排行
        stats.put("topGoods", goodsDao.topSales(10));

        // 最近用户
        stats.put("recentUsers", userDao.getRecentUsers(6));

        for (Map.Entry<String, Object> entry : stats.entrySet()) {
            req.setAttribute(entry.getKey(), entry.getValue());
        }

        req.getRequestDispatcher("admin-dashboard.jsp").forward(req, resp);
    }

    private String getChartData(String dataType) {
        StringBuilder sb = new StringBuilder();
        switch (dataType) {
            case "gender":
                int[] gd = userDao.getGenderDistribution();
                return "{\"labels\":[\"男\",\"女\",\"保密\"],\"data\":[" + gd[0] + "," + gd[1] + "," + gd[2] + "]}";

            case "payment":
                Map<String, Integer> payMap = goodsDao.getPaymentStats();
                sb.append("{\"labels\":[");
                appendLabels(sb, payMap);
                sb.append("],\"data\":[");
                appendValues(sb, payMap);
                sb.append("]}");
                return sb.toString();

            case "salesTrend":
                List<Map<String, Object>> trend = goodsDao.getDailySalesTrend();
                sb.append("{\"labels\":[");
                for (int i = 0; i < trend.size(); i++) {
                    if (i > 0) sb.append(",");
                    sb.append("\"").append(trend.get(i).get("day")).append("\"");
                }
                sb.append("],\"orders\":[");
                for (int i = 0; i < trend.size(); i++) {
                    if (i > 0) sb.append(",");
                    sb.append(trend.get(i).get("orderCount"));
                }
                sb.append("],\"amounts\":[");
                for (int i = 0; i < trend.size(); i++) {
                    if (i > 0) sb.append(",");
                    sb.append(trend.get(i).get("amount"));
                }
                sb.append("]}");
                return sb.toString();

            case "region":
                Map<String, Integer> regionMap = userDao.getRegionDistribution();
                sb.append("{\"labels\":[");
                appendLabels(sb, regionMap);
                sb.append("],\"data\":[");
                appendValues(sb, regionMap);
                sb.append("]}");
                return sb.toString();

            default:
                return "{}";
        }
    }

    private void appendLabels(StringBuilder sb, Map<String, Integer> map) {
        boolean first = true;
        for (String key : map.keySet()) {
            if (!first) sb.append(",");
            sb.append("\"").append(escape(key)).append("\"");
            first = false;
        }
    }

    private void appendValues(StringBuilder sb, Map<String, Integer> map) {
        boolean first = true;
        for (Integer val : map.values()) {
            if (!first) sb.append(",");
            sb.append(val);
            first = false;
        }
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
