/*
Navicat MySQL Data Transfer

Source Server         : localhost_3306
Source Server Version : 80025
Source Host           : localhost:3306
Source Database       : account

Target Server Type    : MYSQL
Target Server Version : 80025
File Encoding         : 65001

Date: 2026-06-25 08:59:53
*/

SET FOREIGN_KEY_CHECKS=0;
-- ----------------------------
-- Table structure for `t_order`
-- ----------------------------
DROP TABLE IF EXISTS `t_order`;
CREATE TABLE `t_order` (
  `id` int NOT NULL AUTO_INCREMENT,
  `order_id` varchar(50) NOT NULL COMMENT '生成的唯一订单编号',
  `user_id` int NOT NULL COMMENT '关联的用户ID',
  `total_price` decimal(10,2) NOT NULL COMMENT '订单总金额',
  `pay_type` varchar(20) NOT NULL COMMENT '支付方式',
  `create_time` varchar(30) NOT NULL COMMENT '下单打印时间',
  `status` varchar(20) DEFAULT '已支付' COMMENT '当前配送状态',
  `address` varchar(255) DEFAULT NULL COMMENT '本次订单购物车里填写的真实收货地址',
  `payment_method` varchar(20) DEFAULT '余额支付' COMMENT '支付方式',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- ----------------------------
-- Records of t_order
-- ----------------------------
INSERT INTO `t_order` VALUES ('4', '', '1', '168.00', '', '2026-06-20 10:30:00', '已完成', null, '余额支付');
INSERT INTO `t_order` VALUES ('5', '', '2', '188.00', '', '2026-06-21 14:20:00', '已完成', null, '微信支付');
INSERT INTO `t_order` VALUES ('6', '', '1', '158.00', '', '2026-06-22 09:15:00', '已完成', null, '支付宝');
INSERT INTO `t_order` VALUES ('7', '', '2', '218.00', '', '2026-06-23 16:45:00', '已完成', null, '微信支付');
INSERT INTO `t_order` VALUES ('8', '', '1', '68.00', '', '2026-06-23 18:30:00', '已完成', null, '余额支付');
INSERT INTO `t_order` VALUES ('9', '', '2', '228.00', '', '2026-06-24 11:00:00', '已完成', null, '支付宝');
INSERT INTO `t_order` VALUES ('10', '', '1', '198.00', '', '2026-06-24 20:15:00', '已完成', null, '微信支付');
