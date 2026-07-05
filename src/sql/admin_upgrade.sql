-- ============================================
-- MycakeMall 数据库升级脚本 (v2)
-- 执行前请备份数据库！
-- 在 MySQL 中依次执行以下语句
-- ============================================

USE `account`;

-- 1. 修复 user 表 role 字段类型 (TINYINT 替代 VARCHAR，匹配 Java int)
--    以及新增 avatar、status 字段
ALTER TABLE `user` 
ADD COLUMN `role` TINYINT NOT NULL DEFAULT 0 COMMENT '角色: 0-普通用户 1-管理员' AFTER `gender`,
ADD COLUMN `status` TINYINT NOT NULL DEFAULT 1 COMMENT '状态: 1-正常 0-冻结' AFTER `role`,
ADD COLUMN `avatar` VARCHAR(500) DEFAULT NULL COMMENT '头像URL (DiceBear等)' AFTER `status`;

-- 设置管理员 (role=1 对应 Java isAdmin: this.role == 1)
UPDATE `user` SET `role` = 1, `status` = 1 WHERE `username` = 'Vanni';
UPDATE `user` SET `role` = 0, `status` = 1 WHERE `username` = 'stella';

-- 2. 补充各状态订单测试数据（覆盖全部 7 种状态）
--    状态: 1-未支付 2-已支付 3-未出库 4-已出库 5-未发货 6-已发货 7-已完成
INSERT IGNORE INTO `t_order` (`order_id`, `user_id`, `total_price`, `pay_type`, `create_time`, `status`, `address`) VALUES
('STELLA-1780050000001', 2, 168.00, '微信支付', '2026-06-10 09:15:00', '1', '上海市杨浦区五角场800号'),
('STELLA-1780050000002', 2, 358.00, '支付宝',   '2026-06-12 14:30:00', '3', '上海市虹口区四川北路1500号'),
('STELLA-1780050000003', 2, 298.00, '微信支付', '2026-06-15 11:00:00', '5', '上海市闵行区七莘路1800号');

USE `shop`;

-- 3. goods 表增加字段
ALTER TABLE `goods`
ADD COLUMN `status` TINYINT NOT NULL DEFAULT 1 COMMENT '上架状态: 1-上架 0-下架' AFTER `sales`,
ADD COLUMN `category_id` INT DEFAULT NULL COMMENT '分类ID' AFTER `status`,
ADD COLUMN `create_time` DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间' AFTER `category_id`,
ADD COLUMN `update_time` DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间' AFTER `create_time`,
ADD COLUMN `description` TEXT COMMENT '商品描述' AFTER `update_time`,
ADD COLUMN `image` VARCHAR(500) DEFAULT NULL COMMENT '主图URL' AFTER `description`;

-- 4. 商品图片表
CREATE TABLE IF NOT EXISTS `goods_image` (
    `id` INT NOT NULL AUTO_INCREMENT,
    `goods_id` INT NOT NULL COMMENT '商品ID',
    `image_url` VARCHAR(500) NOT NULL COMMENT '图片URL',
    `is_primary` TINYINT DEFAULT 0 COMMENT '是否为主图',
    `sort_order` INT DEFAULT 0 COMMENT '排序',
    `create_time` TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (`id`),
    INDEX `idx_goods_id` (`goods_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='商品图片表';
