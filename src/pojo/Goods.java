package pojo;

public class Goods {
    //属性
    private int id;
    private String keywords;
    private int stock;
    private double price;
    private int sales;
    private int Bookingtime;
    private String taste;
    private String material;
    private int categoryId;
    private String description;
    private String image;
    private int status;      // 1=上架 0=下架
    private double discount; // 折扣率 0.1~1.0

    public int getId() { return id; }
    public void setId(int id) { this.id = id; }

    public int getBookingtime() { return Bookingtime; }
    public void setBookingtime(int bookingtime) { Bookingtime = bookingtime; }

    public String getKeywords() { return keywords; }
    public void setKeywords(String keywords) { this.keywords = keywords; }

    public int getStock() { return stock; }
    public void setStock(int stock) { this.stock = stock; }

    public double getPrice() { return price; }
    public void setPrice(double price) { this.price = price; }

    public int getSales() { return sales; }
    public void setSales(int sales) { this.sales = sales; }

    public String getTaste() { return taste; }
    public void setTaste(String taste) { this.taste = taste; }

    public String getMaterial() { return material; }
    public void setMaterial(String material) { this.material = material; }

    public int getCategoryId() { return categoryId; }
    public void setCategoryId(int categoryId) { this.categoryId = categoryId; }

    public String getDescription() { return description; }
    public void setDescription(String description) { this.description = description; }

    public String getImage() { return image; }
    public void setImage(String image) { this.image = image; }

    public int getStatus() { return status; }
    public void setStatus(int status) { this.status = status; }

    public double getDiscount() { return discount; }
    public void setDiscount(double discount) { this.discount = discount; }

    @Override
    public String toString() {
        return "Goods{" +
                "id=" + id +
                ", keywords='" + keywords + '\'' +
                ", stock=" + stock +
                ", price=" + price +
                ", sales=" + sales +
                ", Bookingtime=" + Bookingtime +
                '}';
    }
}
