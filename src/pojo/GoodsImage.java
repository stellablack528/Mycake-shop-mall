package pojo;

public class GoodsImage {
    private int id;
    private int goodsId;
    private String imageUrl;
    private boolean isPrimary;
    private int sortOrder;

    public GoodsImage() {}

    public int getId() { return id; }
    public void setId(int id) { this.id = id; }

    public int getGoodsId() { return goodsId; }
    public void setGoodsId(int goodsId) { this.goodsId = goodsId; }

    public String getImageUrl() { return imageUrl; }
    public void setImageUrl(String imageUrl) { this.imageUrl = imageUrl; }

    public boolean isPrimary() { return isPrimary; }
    public void setPrimary(boolean primary) { isPrimary = primary; }

    public int getSortOrder() { return sortOrder; }
    public void setSortOrder(int sortOrder) { this.sortOrder = sortOrder; }
}
