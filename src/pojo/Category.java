package pojo;

import java.util.ArrayList;
import java.util.List;

public class Category {
    private int id;
    private String name;
    private int parent_id;
    private int goodsCount;
    private List<Category> children = new ArrayList<>();
    private boolean hasChildren;

    // 无参构造
    public Category() {}

    // getter 和 setter
    public int getId() { return id; }
    public void setId(int id) { this.id = id; }

    public String getName() { return name; }
    public void setName(String name) { this.name = name; }

    public int getParent_id() { return parent_id; }
    public void setParent_id(int parent_id) { this.parent_id = parent_id; }

    public int getGoodsCount() { return goodsCount; }
    public void setGoodsCount(int goodsCount) { this.goodsCount = goodsCount; }

    public List<Category> getChildren() { return children; }
    public void setChildren(List<Category> children) { this.children = children; }

    public boolean hasChildren() { return hasChildren; }
    public void setHasChildren(boolean hasChildren) { this.hasChildren = hasChildren; }

    @Override
    public String toString() {
        return "Category{id=" + id + ", name='" + name + "', parent_id=" + parent_id + "}";
    }
}