package pojo;

import java.io.Serializable;

/**
 * 购物车条目对象
 * 实现 Serializable 接口，方便 Session 持久化
 */
public class CartItem implements Serializable {
    private String name;
    private double price;
    private int count;

    public CartItem() {}

    public CartItem(String name, double price, int count) {
        this.name = name;
        this.price = price;
        this.count = count;
    }

    // Getter & Setter (JSTL 渲染必须依靠这些方法)
    public String getName() { return name; }
    public void setName(String name) { this.name = name; }

    public double getPrice() { return price; }
    public void setPrice(double price) { this.price = price; }

    public int getCount() { return count; }
    public void setCount(int count) { this.count = count; }

    // 方便计算单项总价
    public double getItemTotal() {
        return this.price * this.count;
    }
}
