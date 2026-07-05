-- ============================================
-- MycakeMall 商业智能 + 多图 - 数据库升级脚本
-- 请在 Navicat 中依次执行以下 SQL（选中全部 → 运行）
-- ============================================

USE shop;
-- 1. 确保 goods_image 多图表存在
CREATE TABLE IF NOT EXISTS goods_image (
    id INT NOT NULL AUTO_INCREMENT,
    goods_id INT NOT NULL COMMENT '商品ID',
    image_url VARCHAR(500) NOT NULL COMMENT '图片URL',
    is_primary TINYINT DEFAULT 0 COMMENT '1=主图',
    sort_order INT DEFAULT 0,
    create_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (id),
    INDEX idx_goods_id (goods_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- 2. goods 增加折扣字段
ALTER TABLE goods ADD COLUMN discount DECIMAL(3,2) DEFAULT 1.00 COMMENT '折扣率';

USE account;
-- 3. t_order 增加支付方式（如没有则加）
ALTER TABLE t_order ADD COLUMN payment_method VARCHAR(20) DEFAULT '余额支付' COMMENT '支付方式';

-- 4. user 增加地区字段
ALTER TABLE user ADD COLUMN region VARCHAR(50) DEFAULT NULL COMMENT '地区/城市';

-- 5. 插入示例订单数据供BI展示（IGNORE=已存在则跳过）
INSERT IGNORE INTO t_order (user_id, total_price, status, create_time, payment_method) VALUES
(1, 168.00, '已完成', '2026-06-20 10:30:00', '余额支付'),
(2, 188.00, '已完成', '2026-06-21 14:20:00', '微信支付'),
(1, 158.00, '已完成', '2026-06-22 09:15:00', '支付宝'),
(2, 218.00, '已完成', '2026-06-23 16:45:00', '微信支付'),
(1, 68.00,  '已完成', '2026-06-23 18:30:00', '余额支付'),
(2, 228.00, '已完成', '2026-06-24 11:00:00', '支付宝'),
(1, 198.00, '已完成', '2026-06-24 20:15:00', '微信支付');

-- 6. 更新用户地区示例
UPDATE user SET region = '广东深圳' WHERE id = 1 AND region IS NULL;
UPDATE user SET region = '北京' WHERE id = 2 AND region IS NULL;
