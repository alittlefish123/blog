-- MySQL dump 10.13  Distrib 8.2.0, for Win64 (x86_64)
--
-- Host: 127.0.0.1    Database: blog
-- ------------------------------------------------------
-- Server version	8.0.12

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `hibernate_sequence`
--
use blog;
DROP TABLE IF EXISTS `hibernate_sequence`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `hibernate_sequence` (
  `next_val` bigint(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `hibernate_sequence`
--

LOCK TABLES `hibernate_sequence` WRITE;
/*!40000 ALTER TABLE `hibernate_sequence` DISABLE KEYS */;
/*!40000 ALTER TABLE `hibernate_sequence` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `t_blog`
--

DROP TABLE IF EXISTS `t_blog`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `t_blog` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `appreciation` bigint(20) DEFAULT NULL COMMENT '用户打赏数量',
  `commentabled` bit(1) NOT NULL COMMENT '是否允许评论',
  `content` mediumtext COMMENT '博客正文内容',
  `create_time` datetime(6) DEFAULT NULL COMMENT '创建时间',
  `description` varchar(255) DEFAULT NULL COMMENT '博客摘要',
  `first_picture` varchar(255) DEFAULT NULL COMMENT '博客首图名',
  `flag` varchar(255) DEFAULT NULL COMMENT '博客标志（如：原创、转载、翻译等）',
  `published` bit(1) DEFAULT NULL COMMENT '是否发布',
  `recommend` bit(1) DEFAULT NULL COMMENT '是否推荐',
  `share_statement` bit(1) DEFAULT NULL COMMENT '是否开启版权声明',
  `title` varchar(255) DEFAULT NULL COMMENT '博客标题',
  `update_time` datetime(6) DEFAULT NULL COMMENT '最后更新时间',
  `views` int(11) DEFAULT NULL COMMENT '阅读量/浏览次数',
  `type_id` bigint(20) DEFAULT NULL COMMENT '博客分类ID',
  `user_id` bigint(20) DEFAULT NULL COMMENT '作者ID',
  PRIMARY KEY (`id`) USING BTREE,
  KEY `FK292449gwg5yf7ocdlmswv9w4j` (`type_id`) USING BTREE,
  KEY `FK8ky5rrsxh01nkhctmo7d48p82` (`user_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `t_blog`
--

LOCK TABLES `t_blog` WRITE;
/*!40000 ALTER TABLE `t_blog` DISABLE KEYS */;
INSERT INTO `t_blog` VALUES (1,13,_binary '','','2024-12-17 16:07:37.000000','好吃的','037b5e3f-713a-4171-9a43-0c21db6b399a.jpg','12',_binary '',_binary '',_binary '','好吃','2024-12-17 16:08:31.000000',22,6,1),(2,0,_binary '','就要开始学习人工智能了开心','2025-02-01 15:44:09.125000','人工智能非常的火热现在要开始好好学习一下了','1d23e1cd-629b-4dfd-b899-98857cfd62e8.jpg','原创',_binary '\0',_binary '\0',_binary '\0','初学人工智能','2025-04-26 16:35:16.578000',3,3,1),(3,0,_binary '','','2025-04-20 20:13:45.536000','2025-4-20我的个人博客系统基本完成，就当写论文的时候启动项目想记录细节，突然前端项目启动到65%卡住不动，我重启几次，删除缓存、删除依赖重新下载，切换node版本全部试完无果，无奈只能重创项目，并将项目文件一个一个复制过来，查看是否','39901ea2-cfbc-46ee-b92e-b7742db75b2c.jpg','原创',_binary '\0',_binary '\0',_binary '\0','vue依赖互斥问题解决','2025-04-20 20:13:45.536000',10,10,1),(4,0,_binary '','测试案例','2025-04-22 11:03:39.990000','测试案例','777e0fa5-5362-4831-b28a-141185482071.jpg','原创',_binary '\0',_binary '\0',_binary '\0','测试','2025-04-22 11:03:39.990000',34,11,1);
/*!40000 ALTER TABLE `t_blog` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `t_blog_tags`
--

DROP TABLE IF EXISTS `t_blog_tags`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `t_blog_tags` (
  `blogs_id` bigint(20) NOT NULL,
  `tags_id` bigint(20) NOT NULL,
  KEY `FK5feau0gb4lq47fdb03uboswm8` (`tags_id`) USING BTREE,
  KEY `FKh4pacwjwofrugxa9hpwaxg6mr` (`blogs_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `t_blog_tags`
--

LOCK TABLES `t_blog_tags` WRITE;
/*!40000 ALTER TABLE `t_blog_tags` DISABLE KEYS */;
INSERT INTO `t_blog_tags` VALUES (1,1),(3,1),(4,1),(2,5),(2,6);
/*!40000 ALTER TABLE `t_blog_tags` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `t_comment`
--

DROP TABLE IF EXISTS `t_comment`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `t_comment` (
  `user_id` bigint(20) DEFAULT NULL COMMENT '用户id',
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `avatar` varchar(255) DEFAULT NULL COMMENT '头像图片名',
  `create_time` datetime(6) DEFAULT NULL COMMENT '创建时间',
  `email` varchar(255) DEFAULT NULL COMMENT '邮箱',
  `nickname` varchar(255) DEFAULT NULL COMMENT '昵称',
  `blog_id` bigint(20) DEFAULT NULL COMMENT '博客id',
  `parent_comment_id` bigint(20) DEFAULT NULL COMMENT '父级id',
  `admin_comment` bit(1) NOT NULL COMMENT '管理员评论',
  `content` varchar(255) DEFAULT NULL COMMENT '内容',
  PRIMARY KEY (`id`) USING BTREE,
  KEY `id` (`id`) USING BTREE,
  KEY `FK4jj284r3pb7japogvo6h72q95` (`parent_comment_id`) USING BTREE,
  KEY `FKke3uogd04j4jx316m1p51e05u` (`blog_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=18 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `t_comment`
--

LOCK TABLES `t_comment` WRITE;
/*!40000 ALTER TABLE `t_comment` DISABLE KEYS */;
INSERT INTO `t_comment` VALUES (7,1,'f9682a1d-1876-4b7e-be9f-300386972a22.jpg','2024-12-18 21:29:19.579000','3397242578@qq.com','n12-18-2',1,NULL,_binary '\0','写的好真不错，我来当第一个评论你第一个博客的人，继续加油呀，你可以的！！！\n'),(3,2,'3d01862f-5cba-4064-a926-b06c8c19394d.jpg','2025-04-20 20:57:42.368000','3397242578@qq.com','12-17',3,NULL,_binary '\0','这个问题确实非常让人头疼'),(11,3,'12d213d1-ebd3-4d84-a198-b788bbe92bea.jpg','2025-04-22 14:59:27.001000','123@qq.com','爱说彰化',4,NULL,_binary '\0','你好'),(1,4,'dff4c4c2-a149-44ce-a560-1ec38e82d76e.png','2025-04-26 10:52:35.308000','33397242578@qq.com','fish',4,NULL,_binary '','你好'),(1,5,'dff4c4c2-a149-44ce-a560-1ec38e82d76e.png','2025-04-26 10:56:46.582000','33397242578@qq.com','fish',4,NULL,_binary '','你好'),(1,6,'dff4c4c2-a149-44ce-a560-1ec38e82d76e.png','2025-04-26 10:58:27.059000','33397242578@qq.com','fish',4,5,_binary '','不好'),(1,7,'dff4c4c2-a149-44ce-a560-1ec38e82d76e.png','2025-04-26 10:58:48.790000','33397242578@qq.com','fish',4,6,_binary '','咋不好'),(3,8,'3d01862f-5cba-4064-a926-b06c8c19394d.jpg','2025-04-26 13:08:44.413000','3397242578@qq.com','12-17',4,7,_binary '\0','哪里都不好'),(3,9,'3d01862f-5cba-4064-a926-b06c8c19394d.jpg','2025-04-26 13:09:06.898000','3397242578@qq.com','12-17',4,5,_binary '\0','好个屁，***'),(3,10,'3d01862f-5cba-4064-a926-b06c8c19394d.jpg','2025-04-26 13:10:05.006000','3397242578@qq.com','12-17',4,NULL,_binary '\0','你好'),(1,11,'dff4c4c2-a149-44ce-a560-1ec38e82d76e.png','2025-04-26 13:11:24.418000','33397242578@qq.com','fish',4,NULL,_binary '','你好\n'),(1,12,'dff4c4c2-a149-44ce-a560-1ec38e82d76e.png','2025-04-26 13:17:54.681000','33397242578@qq.com','fish',4,NULL,_binary '','***\n'),(1,13,'dff4c4c2-a149-44ce-a560-1ec38e82d76e.png','2025-04-26 13:18:42.765000','33397242578@qq.com','fish',4,NULL,_binary '','好个屁'),(3,14,'3d01862f-5cba-4064-a926-b06c8c19394d.jpg','2025-04-26 13:20:31.183000','3397242578@qq.com','12-17',3,NULL,_binary '\0','我也遇到了，为什么新的*件会和老的依赖有互斥问题呀'),(1,15,'dff4c4c2-a149-44ce-a560-1ec38e82d76e.png','2025-04-26 14:56:54.447000','33397242578@qq.com','fish',1,1,_binary '','谢谢你我会加油的'),(1,16,'f2b29236-b4a6-4fd3-a720-8e7a28482d31.jpg','2025-06-19 14:53:43.722000','33397242578@qq.com','fish',3,2,_binary '','你好\n'),(1,17,'f2b29236-b4a6-4fd3-a720-8e7a28482d31.jpg','2025-06-19 14:53:51.323000','33397242578@qq.com','fish',3,16,_binary '','你好');
/*!40000 ALTER TABLE `t_comment` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `t_essay`
--

DROP TABLE IF EXISTS `t_essay`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `t_essay` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `title` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin DEFAULT NULL COMMENT '标题',
  `content` mediumtext CHARACTER SET utf8 COLLATE utf8_general_ci COMMENT '内容',
  `image` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL COMMENT '图片名称',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `praise` bigint(20) DEFAULT NULL COMMENT '上一级',
  `color` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL COMMENT '颜色',
  `user_id` bigint(20) DEFAULT NULL COMMENT '新加的用户id',
  PRIMARY KEY (`id`) USING BTREE,
  KEY `t_essay_t_user_id_fk` (`user_id`),
  CONSTRAINT `t_essay_t_user_id_fk` FOREIGN KEY (`user_id`) REFERENCES `t_user` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=258 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `t_essay`
--

LOCK TABLES `t_essay` WRITE;
/*!40000 ALTER TABLE `t_essay` DISABLE KEYS */;
INSERT INTO `t_essay` VALUES (253,'今天写第一个随笔','这是第一个随笔内容非常的简单',NULL,'2024-12-20 15:13:15',NULL,'rgba(153, 69, 69, 1)',NULL),(254,'2月一号的第一个随笔','嘻嘻嘻嘻嘻',NULL,'2025-02-01 15:48:05',NULL,'rgba(173, 54, 54, 1)',NULL),(255,'前端依赖bug','难受的一批，写好的项目突然崩溃，连带着我脆弱的心一起含泪加班。',NULL,'2025-04-20 20:15:53',NULL,'rgba(70, 232, 55, 1)',NULL),(256,NULL,'你好呀世界',NULL,'2025-04-22 10:56:47',NULL,'rgba(135, 216, 68, 1)',NULL),(257,NULL,'我是管理者哈哈哈',NULL,'2025-05-02 20:48:36',NULL,'rgba(92, 59, 227, 1)',NULL);
/*!40000 ALTER TABLE `t_essay` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `t_message`
--

DROP TABLE IF EXISTS `t_message`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `t_message` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `nickname` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL COMMENT '昵称',
  `avatar` varchar(255) DEFAULT NULL COMMENT '头像链接',
  `content` varchar(255) DEFAULT NULL COMMENT '内容',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `user_id` bigint(20) DEFAULT NULL COMMENT '用户id',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=304 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `t_message`
--

LOCK TABLES `t_message` WRITE;
/*!40000 ALTER TABLE `t_message` DISABLE KEYS */;
INSERT INTO `t_message` VALUES (281,NULL,'f9682a1d-1876-4b7e-be9f-300386972a22.jpg','123456','2024-12-25 15:40:22',NULL),(282,NULL,'f9682a1d-1876-4b7e-be9f-300386972a22.jpg','123','2024-12-25 15:41:27',NULL),(283,NULL,'f9682a1d-1876-4b7e-be9f-300386972a22.jpg','123','2024-12-25 15:42:10',NULL),(284,NULL,'f9682a1d-1876-4b7e-be9f-300386972a22.jpg','123','2024-12-25 15:43:27',NULL),(285,'12-25','f9682a1d-1876-4b7e-be9f-300386972a22.jpg','你好帅呀','2024-12-25 15:48:34',NULL),(286,'12-25','f9682a1d-1876-4b7e-be9f-300386972a22.jpg','321','2024-12-25 16:05:24',NULL),(287,'12-25','f9682a1d-1876-4b7e-be9f-300386972a22.jpg','123','2024-12-25 16:09:27',NULL),(288,'12-25','f9682a1d-1876-4b7e-be9f-300386972a22.jpg','123','2024-12-25 16:10:37',NULL),(289,'匿名用户','f9682a1d-1876-4b7e-be9f-300386972a22.jpg','你好，我最近在学java能分享一下java的知识吗','2025-02-01 14:17:34',-1),(290,'12-17','f9682a1d-1876-4b7e-be9f-300386972a22.jpg','你好可以分享你的最新笔记吗','2025-02-01 14:25:28',NULL),(291,'匿名用户','','我是匿名用户哈哈哈哈哈哈哈','2025-04-05 08:53:33',-1),(292,'匿名用户','','我是匿名用户哈哈哈哈哈哈哈','2025-04-05 08:53:46',-1),(293,'匿名用户','','我是匿名用户哈哈哈哈哈哈哈','2025-04-05 08:55:00',-1),(294,'匿名用户','','我是匿名用户哈哈哈哈哈哈哈','2025-04-05 08:57:49',-1),(295,'匿名用户','','我是匿名用户哈哈哈哈哈哈哈','2025-04-05 08:58:13',-1),(296,'匿名用户','','我是匿名用户哈哈哈哈哈哈哈','2025-04-05 09:00:25',-1),(297,'匿名用户','','我是匿名用户哈哈哈哈哈哈哈','2025-04-05 09:07:53',-1),(298,'12-17','bg_11.jpg','***，写的**比你好','2025-04-20 20:33:55',NULL),(299,'匿名用户','','你好写的还行','2025-04-22 10:36:31',-1),(300,'爱说彰化','bg_11.jpg','***，写的不行','2025-04-22 14:55:27',NULL),(301,'爱说彰化','bg_11.jpg','***，写的**比你好','2025-04-22 14:56:01',NULL),(302,'爱说彰化','bg_11.jpg','你好','2025-04-23 14:46:28',1),(303,'匿名用户','','匿名留言','2025-04-26 15:03:25',1);
/*!40000 ALTER TABLE `t_message` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `t_project`
--

DROP TABLE IF EXISTS `t_project`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `t_project` (
  `title` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT '' COMMENT '项目名',
  `content` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL COMMENT '描述',
  `techs` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL COMMENT '使用技术',
  `pic_url` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL COMMENT '图片名',
  `url` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL COMMENT '跳转地址',
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `type` int(11) DEFAULT NULL COMMENT '项目类型',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=262 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `t_project`
--

LOCK TABLES `t_project` WRITE;
/*!40000 ALTER TABLE `t_project` DISABLE KEYS */;
INSERT INTO `t_project` VALUES ('BaiduPanFilesTransfers','这个工具能够实现百度网盘的批量分享和保存','python','34f42aa6-9f11-46d8-a625-92dd1648a19b.jpg','https://github.com/hxz393/BaiduPanFilesTransfers.git',255,0),('hello2','这是测试练习','java','d92b06dd-d3f9-4d8d-a1d8-9d14162b0a44.jpg','https://www.baidu.com',257,1),('test1','111','java,python,','a2abf4b7-eae4-4c4e-869f-840cd191f1dd.jpg','https://www.baidu.com',258,1),('project','llllllllllllllllllllll','php','ad75b136-a32b-42f2-9a06-4ff5550fa5b8.jpg',NULL,260,1);
/*!40000 ALTER TABLE `t_project` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `t_tag`
--

DROP TABLE IF EXISTS `t_tag`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `t_tag` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `name` varchar(255) DEFAULT NULL COMMENT '标签名',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `t_tag`
--

LOCK TABLES `t_tag` WRITE;
/*!40000 ALTER TABLE `t_tag` DISABLE KEYS */;
INSERT INTO `t_tag` VALUES (1,'日常生活'),(2,'视频剪辑'),(3,'bug解决'),(4,'运维'),(5,'jupyter'),(6,'python');
/*!40000 ALTER TABLE `t_tag` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `t_type`
--

DROP TABLE IF EXISTS `t_type`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `t_type` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `name` varchar(255) DEFAULT NULL COMMENT '类名',
  `color` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin DEFAULT NULL COMMENT '颜色',
  `pic_url` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin DEFAULT NULL COMMENT '图片名',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=19 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `t_type`
--

LOCK TABLES `t_type` WRITE;
/*!40000 ALTER TABLE `t_type` DISABLE KEYS */;
INSERT INTO `t_type` VALUES (2,'java','yellow','1355e9ed-664f-440a-92b8-ff3ea80e9a5d.jpg'),(3,'python',NULL,'bf4c8c65-efe7-4ed9-a963-016f0a6bacd1.jpg'),(4,'c语言',NULL,'93282a15-92ad-4730-8def-390fb7a2d761.jpg'),(5,'视频剪辑',NULL,'4fcd4e2e-7b0d-4238-9cdc-bb94f960c69d.png'),(6,'日常',NULL,'4fcd4e2e-7b0d-4238-9cdc-bb94f960c69d.png'),(9,'算法',NULL,'9ace137b-6de1-4e4f-934c-7aeec8959e14.jpg'),(10,'vue',NULL,'82036774-fbc7-4776-acbd-6033f83e3d95.jpg'),(11,'小猫',NULL,'2e8f5a48-a303-4a17-9422-24005fa14037.png'),(12,'软件逆向',NULL,'5084ee5d-a99f-4582-8d93-8301e32ae43c.jpg'),(18,'日语',NULL,'cde19752-aa0d-444b-90d8-c97e78e4d98d.jpg');
/*!40000 ALTER TABLE `t_type` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `t_user`
--

DROP TABLE IF EXISTS `t_user`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `t_user` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `avatar` varchar(255) DEFAULT NULL COMMENT '头像名',
  `create_time` datetime(6) DEFAULT NULL COMMENT '创建时间',
  `email` varchar(255) DEFAULT NULL COMMENT '邮箱',
  `nickname` varchar(255) DEFAULT NULL COMMENT '昵称',
  `password` varchar(255) DEFAULT NULL COMMENT '加密后的密码',
  `type` varchar(1) CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL COMMENT '角色',
  `update_time` datetime(6) DEFAULT NULL COMMENT '最后更新时间',
  `username` varchar(255) DEFAULT NULL COMMENT '用户名',
  `last_login_time` datetime DEFAULT NULL COMMENT '最后登录时间',
  `login_province` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL COMMENT '登录省份',
  `login_city` varchar(255) DEFAULT NULL COMMENT '登录城市',
  `login_lat` double DEFAULT NULL COMMENT '登录经度',
  `login_lng` double DEFAULT NULL COMMENT '登录纬度',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `t_user`
--

LOCK TABLES `t_user` WRITE;
/*!40000 ALTER TABLE `t_user` DISABLE KEYS */;
INSERT INTO `t_user` VALUES (1,'f2b29236-b4a6-4fd3-a720-8e7a28482d31.jpg','2025-06-19 14:51:27.690000','33397242578@qq.com','fish','e10adc3949ba59abbe56e057f20f883e','1','2025-06-19 14:51:27.690000','zhu','2025-06-19 14:51:28','湖北省','襄阳市',32.08718,112.21194),(2,'3d01862f-5cba-4064-a926-b06c8c19394d.jpg','2025-05-26 17:34:16.811000','3397242578@qq.com','111','e10adc3949ba59abbe56e057f20f883e','1','2025-05-26 17:34:16.811000','zhu1','2025-05-26 17:34:17','湖北省','襄阳市',32.08718,112.21194),(3,'3d01862f-5cba-4064-a926-b06c8c19394d.jpg','2025-04-26 13:08:27.012000','3397242578@qq.com','12-17','e10adc3949ba59abbe56e057f20f883e','0','2025-04-26 13:08:27.012000','12-17','2025-04-26 13:08:27','湖北省','襄阳市',32.08718,112.21194),(6,'dff4c4c2-a149-44ce-a560-1ec38e82d76e.png','2024-12-18 20:37:50.087000','3397242578@qq.com','n12-18','e10adc3949ba59abbe56e057f20f883e','0','2024-12-18 20:37:50.087000','12-18',NULL,'湖北省','武汉市',30.59982,114.3096),(7,'dff4c4c2-a149-44ce-a560-1ec38e82d76e.png','2024-12-18 20:58:17.386000','3397242578@qq.com','n12-18-2','e10adc3949ba59abbe56e057f20f883e','0','2024-12-18 20:58:17.386000','12-18-2','2024-12-18 20:58:17','湖北省','武汉市',30.60147,114.27096),(8,'b5acb51b-3e9a-447a-9b34-0ebedf57d4e5.png','2025-04-24 11:12:07.089000','3397242578@qq.com','zhq1','e10adc3949ba59abbe56e057f20f883e','1','2025-04-24 11:12:07.089000','zhq1','2025-04-24 11:12:07','湖北省','襄阳市',32.08718,112.21194),(9,'b21aaa9f-cfcd-4072-9f9a-909869dd5b18.jpg','2024-12-25 15:17:10.381000','3397242578@qq.com','12-25','e10adc3949ba59abbe56e057f20f883e','0','2024-12-25 15:17:10.381000','12-25','2024-12-25 15:17:10','湖北省','武汉市',30.60147,114.27096),(10,'e9d3e5fe-0b08-4f70-8148-c64a2a2046a5.png','2025-04-22 10:34:28.779000','3397242578@qq.com','你好世界','e10adc3949ba59abbe56e057f20f883e','0','2025-04-22 10:34:28.779000','helloworld','2025-04-22 10:34:29','湖北省','襄阳市',32.08718,112.21194),(11,'12d213d1-ebd3-4d84-a198-b788bbe92bea.jpg','2025-04-23 14:45:37.533000','123@qq.com','爱说彰化','e10adc3949ba59abbe56e057f20f883e','0','2025-04-23 14:45:37.533000','aszh','2025-04-23 14:45:38','湖北省','襄阳市',32.08718,112.21194),(12,'0b1624fc-c164-482b-a89d-417016660054.jpg','2025-04-24 09:36:54.917000','3397242578@qq.com','伊莱克斯','e10adc3949ba59abbe56e057f20f883e','0','2025-04-24 09:36:54.917000','ylks',NULL,'湖北省','襄阳市',32.08718,112.21194);
/*!40000 ALTER TABLE `t_user` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2025-09-19 17:25:44
