package services;

import dao.GoodsDao;
import pojo.Goods;
import java.util.List;

public class GoodsService {

    private GoodsDao goodsDao = new GoodsDao();

    /**
     * 根据关键字搜索蛋糕
     * @param keyword 搜索框输入的文字
     * @return 匹配到的商品列表
     */
    public List<Goods> searchCakes(String keyword) {

        return goodsDao.findGoods(keyword);
    }
}
