package controller;

/**
 * 蛋糕实体类 - 完美适配前端 index.jsp 与后端 Goods 转换
 */
public class Cake {
    // === 1. 补上关键的 id 属性，解决 500 报错 ===
    private int id;

    private String name;        // 名称（对应数据库的 keywords）
    private double price;       // 价格
    private String image;       // 图片路径
    private String intro;       // 简介
    private String material;    // 原材料
    private String taste;       // 口味标签

    // 扩展属性（留着备用，比如详情页显示库存或销量）
    private int stock;
    private int sales;

    public Cake() {}

    // === 2. 补上 id 的 Getter 和 Setter ===
    public int getId() { return id; }
    public void setId(int id) { this.id = id; }

    // === 以下是原本 index.jsp 强依赖的属性方法 ===
    public String getName() { return name; }
    public void setName(String name) { this.name = name; }

    public double getPrice() { return price; }
    public void setPrice(double price) { this.price = price; }

    public String getImage() { return image; }
    public void setImage(String image) { this.image = image; }

    public String getIntro() { return intro; }
    public void setIntro(String intro) { this.intro = intro; }

    public String getMaterial() { return material; }
    public void setMaterial(String material) { this.material = material; }

    public String getTaste() { return taste; }
    public void setTaste(String taste) { this.taste = taste; }

    // === 扩展属性的 Getter/Setter ===
    public int getStock() { return stock; }
    public void setStock(int stock) { this.stock = stock; }

    public int getSales() { return sales; }
    public void setSales(int sales) { this.sales = sales; }
}