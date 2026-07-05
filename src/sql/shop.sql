/*
Navicat MySQL Data Transfer

Source Server         : shop
Source Server Version : 80025
Source Host           : localhost:3306
Source Database       : shop

Target Server Type    : MYSQL
Target Server Version : 80025
File Encoding         : 65001

Date: 2026-06-25 09:00:46
*/

SET FOREIGN_KEY_CHECKS=0;
-- ----------------------------
-- Table structure for `goods`
-- ----------------------------
DROP TABLE IF EXISTS `goods`;
CREATE TABLE `goods` (
  `id` int NOT NULL AUTO_INCREMENT,
  `keywords` varchar(255) DEFAULT NULL,
  `stock` int DEFAULT NULL,
  `price` decimal(10,0) DEFAULT NULL,
  `Bookingtime` int DEFAULT NULL,
  `sales` int DEFAULT NULL,
  `taste` varchar(255) DEFAULT NULL,
  `material` varchar(255) DEFAULT NULL,
  `category_id` int DEFAULT NULL,
  `status` tinyint(1) NOT NULL DEFAULT '1',
  `discount` decimal(3,2) DEFAULT '1.00' COMMENT '折扣率',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- ----------------------------
-- Records of goods
-- ----------------------------
INSERT INTO `goods` VALUES ('1', '招牌奥利奥咸奶油', '50', '168', '24', '128', '咸甜交织，入口即化', '法国进口乳脂奶油 + 奥利奥碎', '1', '1', '1.00');
INSERT INTO `goods` VALUES ('2', '芒果果乐', '30', '188', '12', '85', '果香浓郁', '新鲜台农芒果 + 动物奶油', '2', '1', '1.00');
INSERT INTO `goods` VALUES ('3', '草莓与雏菊', '20', '158', '48', '128', '丹东99草莓 + 白巧克力', '清甜如风，仿佛置身草莓与雏菊的田野', '1', '1', '1.00');
INSERT INTO `goods` VALUES ('4', '尤加利之诗', '15', '198', '24', '65', '奶香芝士，口感丰富', '新鲜水果 + 奶油芝士 + 抹茶蛋糕胚', '4', '1', '1.00');
INSERT INTO `goods` VALUES ('5', '蓝莓饼干派对', '25', '178', '12', '92', '外酥内软，果味十足', '野生蓝莓 + 黄油饼干底', null, '1', '1.00');
INSERT INTO `goods` VALUES ('6', '香颂草莓', '10', '218', '48', '45', '绵密细腻，法式优雅', '草莓果泥 + 奶油 + 杏仁粉', '1', '1', '1.00');
INSERT INTO `goods` VALUES ('7', '黑森林瑞士卷', '40', '68', '6', '210', '微醺醇厚，经典回味', '黑樱桃酒 + 巧克力碎 + 奶油', '5', '1', '1.00');
INSERT INTO `goods` VALUES ('8', '仲夏月夜玫瑰', '15', '258', '24', '36', '丝滑奶油，浪漫花香', '进口动物奶油 + 手工巧克力月亮 + 新鲜玫瑰', '3', '1', '1.00');
INSERT INTO `goods` VALUES ('9', '绿野仙踪冰萃', '20', '198', '12', '56', '清爽多汁，果香萦绕', '阳光玫瑰青提 + 秘制冰感果冻 + 抹茶奶油', '2', '1', '1.00');
INSERT INTO `goods` VALUES ('10', '果漾庆典', '30', '228', '6', '88', '酸甜平衡，清新不腻', '严选红颜草莓 + 菲律宾芒果 + 智利蓝莓 + 巧克力奥利奥', '1', '1', '1.00');
INSERT INTO `goods` VALUES ('11', '十六味漫时光礼盒', '40', '168', '12', '156', '盲盒惊喜，一盒满足', '动物奶油 + 进口水果（草莓/蓝莓/芒果） + 比利时巧克力', '3', '1', '1.00');
INSERT INTO `goods` VALUES ('12', '青岚浮翠', '12', '238', '24', '42', '沁心抹茶，回味悠长', '宇治抹茶粉 + 阳光玫瑰青提 + 进口淡奶油 + 手工抹茶巧克力', '2', '1', '1.00');
