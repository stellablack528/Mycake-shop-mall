/*
Navicat MySQL Data Transfer

Source Server         : localhost_3306
Source Server Version : 80030
Source Host           : localhost:3306
Source Database       : account

Target Server Type    : MYSQL
Target Server Version : 80030
File Encoding         : 65001

Date: 2026-05-29 15:32:21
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
  `status` char(1) DEFAULT '2' COMMENT '订单状态：1-未支付 2-已支付 3-未出库 4-已出库 5-未发货 6-已发货 7-已完成',
  `address` varchar(255) DEFAULT NULL COMMENT '本次订单购物车里填写的真实收货地址',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- ----------------------------
-- Records of t_order
-- ----------------------------
INSERT INTO `t_order` VALUES ('1', 'STELLA-1780036446517', '2', '486.00', '支付宝', '2026-05-28 14:34:06', '2', null);
INSERT INTO `t_order` VALUES ('2', 'STELLA-1780036925870', '2', '198.00', '支付宝', '2026-05-28 14:42:05', '2', null);
INSERT INTO `t_order` VALUES ('3', 'STELLA-1780037118093', '2', '198.00', '微信支付', '2026-05-28 14:45:18', '4', null);
INSERT INTO `t_order` VALUES ('4', 'STELLA-1780040000001', '2', '268.00', '支付宝', '2026-06-01 10:20:15', '6', null);
INSERT INTO `t_order` VALUES ('5', 'STELLA-1780040000002', '2', '198.00', '微信支付', '2026-06-02 16:45:30', '7', null);
