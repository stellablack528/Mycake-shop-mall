-- =====================================================
-- goods 表字段补全升级脚本 (shop库执行)
-- =====================================================
USE shop;

-- 补全 goods 表缺失字段
ALTER TABLE `goods` ADD COLUMN `description` VARCHAR(500)  DEFAULT NULL    COMMENT '商品描述';
ALTER TABLE `goods` ADD COLUMN `image`       VARCHAR(500)  DEFAULT NULL    COMMENT '主图URL';
ALTER TABLE `goods` ADD COLUMN `status`      INT           DEFAULT 1       COMMENT '1上架 0下架';
ALTER TABLE `goods` ADD COLUMN `discount`    DECIMAL(3,2)  DEFAULT 1.00    COMMENT '折扣率';

-- 初始化商品 status 全部上架
UPDATE `goods` SET status = 1 WHERE status IS NULL;
