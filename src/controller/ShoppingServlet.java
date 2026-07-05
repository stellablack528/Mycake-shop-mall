package controller; // 💡 注意：请修改为你项目实际的包名（例如 com.stella.servlet）

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;
import java.util.HashMap;
import java.util.Map;

@WebServlet("/shopping")
public class ShoppingServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        doPost(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        // 1. 核心安全隔离：统一设置请求和响应编码，彻底解决中文乱码
        request.setCharacterEncoding("UTF-8");
        response.setContentType("text/html;charset=UTF-8");

        String action = request.getParameter("action");
        HttpSession session = request.getSession();

        // 2. 从 Session 中精准获取购物车 Map 容器（Key是商品名，Value是商品对象）
        Map<String, CartItem> cart = (Map<String, CartItem>) session.getAttribute("cart");
        if (cart == null) {
            cart = new HashMap<>();
            session.setAttribute("cart", cart); // 没找到就当场新建一个塞给 Session
        }

        // 3. 按照不同指令（Action）分流处理
        if ("add".equals(action)) {
            // 📥 动作 A：向购物车添加商品
            String name = request.getParameter("name");
            String priceStr = request.getParameter("price");

            if (name != null && priceStr != null) {
                double price = Double.parseDouble(priceStr);
                // 如果购物车里已经有这个甜品了，数量直接 +1
                if (cart.containsKey(name)) {
                    CartItem item = cart.get(name);
                    item.setCount(item.getCount() + 1);
                } else {
                    // 如果是新挑的美味，新建并塞进 Map
                    cart.put(name, new CartItem(name, price, 1));
                }
            }
            // 添加完之后，返回上一页（商品列表页），用户可继续选购
            String referer = request.getHeader("Referer");
            if (referer != null && !referer.isEmpty()) {
                response.sendRedirect(referer);
            } else {
                response.sendRedirect(request.getContextPath() + "/Patisserie");
            }
            return;

        } else if ("update".equals(action)) {
            // 🔄 动作 B：修改数量（对应你直接在输入框键盘改数字提交的操作）
            String name = request.getParameter("name");
            String quantityStr = request.getParameter("quantity");

            if (name != null && quantityStr != null) {
                try {
                    int quantity = Integer.parseInt(quantityStr);
                    if (cart.containsKey(name)) {
                        if (quantity <= 0) {
                            cart.remove(name); // 如果小迷糊改成了0或负数，直接帮她移除
                        } else {
                            cart.get(name).setCount(quantity); // 精准更新数量
                        }
                    }
                } catch (NumberFormatException e) {
                    // 容错处理：防止乱输非数字导致崩溃
                    e.printStackTrace();
                }
            }
            response.sendRedirect(request.getContextPath() + "/shopping?action=show");
            return;

        } else if ("remove".equals(action)) {
            // ❌ 动作 C：单件商品点"删除"
            String name = request.getParameter("name");
            if (name != null) {
                cart.remove(name);
            }
            response.sendRedirect(request.getContextPath() + "/shopping?action=show");
            return;

        } else if ("clear".equals(action)) {
            // 🗑️ 动作 D：清空购物车
            cart.clear();
            response.sendRedirect(request.getContextPath() + "/shopping?action=show");
            return;

        } else if ("show".equals(action)) {
            // 👁️ 动作 E：纯展示购物车（转发到 JSP，URL 保持干净）
            request.getRequestDispatcher("shoppingCar.jsp").forward(request, response);
            return;
        }

        // 兜底安全策略：如果不知道传的啥 action，统一带回购物车页面
        response.sendRedirect(request.getContextPath() + "/shopping?action=show");
    }

    // =========================================================================
    // 💡 4. 专属实体类内部嵌套（迎合你 shoppingCar 里的所有 ${item.xxx} 表达式）
    // =========================================================================
    public static class CartItem {
        private String name;     // 商品名称 -> ${item.name}
        private double price;    // 单价    -> ${item.price}
        private int count;       // 数量    -> ${item.count}

        // 必须要留一个无参构造函数，JavaBean 的好习惯
        public CartItem() {}

        public CartItem(String name, double price, int count) {
            this.name = name;
            this.price = price;
            this.count = count;
        }

        // Getter 和 Setter 方法（JSP 表达式读取属性底层全靠它们！）
        public String getName() { return name; }
        public void setName(String name) { this.name = name; }

        public double getPrice() { return price; }
        public void setPrice(double price) { this.price = price; }

        public int getCount() { return count; }
        public void setCount(int count) { this.count = count; }

        // 💡 重点：对应 JSP 里的 ${item.subtotal}，动态计算小计金额
        public double getSubtotal() {
            return this.price * this.count;
        }
    }
}
