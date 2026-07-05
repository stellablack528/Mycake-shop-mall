-- =====================================================
-- user表字段补全升级脚本
-- 在 account 库中执行
-- =====================================================
USE account;

-- 补全 user 表所有缺失字段（IF NOT EXISTS 语法MySQL不支持，已用 IGNORE 异常方式）
-- 逐条执行，已有字段的会报 Duplicate column 忽略即可

ALTER TABLE `user` ADD COLUMN `phone`        VARCHAR(20)    DEFAULT NULL    COMMENT '手机号';
ALTER TABLE `user` ADD COLUMN `gender`       VARCHAR(2)     DEFAULT '0'     COMMENT '性别 0保密 1男 2女';
ALTER TABLE `user` ADD COLUMN `birthday`     VARCHAR(20)    DEFAULT NULL    COMMENT '生日';
ALTER TABLE `user` ADD COLUMN `address`      VARCHAR(200)   DEFAULT NULL    COMMENT '默认地址文本';
ALTER TABLE `user` ADD COLUMN `balance`      DECIMAL(10,2)  DEFAULT 0.00    COMMENT '账户余额';
ALTER TABLE `user` ADD COLUMN `points`       INT            DEFAULT 0       COMMENT '积分';
ALTER TABLE `user` ADD COLUMN `role`         INT            DEFAULT 0       COMMENT '角色 0普通用户 1管理员';
ALTER TABLE `user` ADD COLUMN `status`       INT            DEFAULT 1       COMMENT '账号状态 1正常 0冻结';
ALTER TABLE `user` ADD COLUMN `avatar`       TEXT           DEFAULT NULL    COMMENT '头像（SVG DataURL或图片URL）';
ALTER TABLE `user` ADD COLUMN `member_level` VARCHAR(50)    DEFAULT '标准黄金会员' COMMENT '会员等级';
ALTER TABLE `user` ADD COLUMN `region`       VARCHAR(50)    DEFAULT NULL    COMMENT '所在地区';

-- 给现有两个用户初始化一些示例数据（可选，让界面好看）
UPDATE `user` SET balance = 820.00, points = 814, status = 1, role = 0, member_level = '标准黄金会员' WHERE id = 1;
UPDATE `user` SET balance = 320.00, points = 256, status = 1, role = 0, member_level = '标准黄金会员' WHERE id = 2;

-- =====================================================
-- 创建收货地址表（如已存在会报错，忽略即可）
-- =====================================================
CREATE TABLE IF NOT EXISTS `user_address` (
  `id`            INT           NOT NULL AUTO_INCREMENT,
  `user_id`       INT           NOT NULL COMMENT '用户ID',
  `receiver_name` VARCHAR(50)   NOT NULL COMMENT '收件人',
  `receiver_phone` VARCHAR(20)  NOT NULL COMMENT '手机号',
  `province`      VARCHAR(50)   DEFAULT NULL COMMENT '省',
  `city`          VARCHAR(50)   DEFAULT NULL COMMENT '市',
  `district`      VARCHAR(50)   DEFAULT NULL COMMENT '区/县',
  `detail_address` VARCHAR(200) DEFAULT NULL COMMENT '详细地址',
  `is_default`    INT           DEFAULT 0 COMMENT '1=默认地址',
  `create_time`   TIMESTAMP     DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  INDEX `idx_user` (`user_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- 插入一条示例地址（可选）
INSERT IGNORE INTO `user_address` (user_id, receiver_name, receiver_phone, province, city, district, detail_address, is_default)
VALUES (2, 'stella', '13800000000', '广东省', '深圳市', '南山区', '科技园南区XX栋XX室', 1);
