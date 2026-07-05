/*
Navicat MySQL Data Transfer

Source Server         : localhost_3306
Source Server Version : 80030
Source Host           : localhost:3306
Source Database       : account

Target Server Type    : MYSQL
Target Server Version : 80030
File Encoding         : 65001

Date: 2026-05-28 16:04:56
*/

SET FOREIGN_KEY_CHECKS=0;
-- ----------------------------
-- Table structure for `user`
-- ----------------------------
DROP TABLE IF EXISTS `user`;
CREATE TABLE `user` (
  `id` int NOT NULL AUTO_INCREMENT,
  `username` varchar(50) NOT NULL,
  `email` varchar(100) NOT NULL,
  `password` varchar(50) NOT NULL,
  `birthday` date DEFAULT NULL,
  `points` int DEFAULT '0',
  `member_level` varchar(30) DEFAULT '标准黄金会员',
  `balance` decimal(10,2) DEFAULT '0.00',
  `create_time` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `phone` varchar(20) DEFAULT NULL COMMENT '用户绑定的手机号',
  `gender` char(1) DEFAULT '0' COMMENT '性别：0-保密，1-男，2-女',
  PRIMARY KEY (`id`),
  UNIQUE KEY `username` (`username`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- ----------------------------
-- Records of user
-- ----------------------------
INSERT INTO `user` VALUES ('1', 'Vanni', '1279785@qq.com', 'jun060520', null, '0', '普通会员', '0.00', '2026-05-14 17:07:47', null);
INSERT INTO `user` VALUES ('2', 'stella', 'stellablack528@gmail.com', 'jun060520', '2006-05-20', '814', '标准黄金会员', '820.00', '2025-05-20 00:00:00', '13380238267');
