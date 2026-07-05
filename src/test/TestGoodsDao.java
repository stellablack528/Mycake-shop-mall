package test;

import dao.GoodsDao;
import pojo.Goods;
import java.util.List;

public class TestGoodsDao {
    public static void main(String[] args) {
        // 调用我们定义的 findGoods 方法，传入 null 表示查询所有
        List<Goods> list = new GoodsDao().findGoods(null);

        // 打印结果看看
        for (Goods g : list) {
            System.out.println(g.getKeywords() + " - 价格:" + g.getPrice());
        }
    }
}
