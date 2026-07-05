/*
Navicat MySQL Data Transfer

Source Server         : shop
Source Server Version : 80025
Source Host           : localhost:3306
Source Database       : shop

Target Server Type    : MYSQL
Target Server Version : 80025
File Encoding         : 65001

Date: 2026-06-25 09:00:35
*/

SET FOREIGN_KEY_CHECKS=0;
-- ----------------------------
-- Table structure for `category`
-- ----------------------------
DROP TABLE IF EXISTS `category`;
CREATE TABLE `category` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL COMMENT '分类名称',
  `pid` int DEFAULT '0' COMMENT '父分类ID，0代表顶级分类',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- ----------------------------
-- Records of category
-- ----------------------------
INSERT INTO `category` VALUES ('1', '经典奶油与梦幻草莓', '0');
INSERT INTO `category` VALUES ('2', '清爽时光与绚丽鲜果', '0');
INSERT INTO `category` VALUES ('3', '浪漫花海与午后礼盒', '0');
INSERT INTO `category` VALUES ('4', '馥郁芝士与意式浓情', '0');
INSERT INTO `category` VALUES ('5', '微醺醇厚与经典法式', '0');
