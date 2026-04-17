-- MySQL dump 10.13  Distrib 5.7.31, for Linux (x86_64)
--
-- Host: localhost    Database: cl3507373
-- ------------------------------------------------------
-- Server version	5.7.31

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Current Database: `cl3507373`
--

/*!40000 DROP DATABASE IF EXISTS `cl3507373`*/;

CREATE DATABASE /*!32312 IF NOT EXISTS*/ `cl3507373` /*!40100 DEFAULT CHARACTER SET utf8mb4 */;

USE `cl3507373`;

--
-- Table structure for table `config`
--

DROP TABLE IF EXISTS `config`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `config` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `name` varchar(100) NOT NULL COMMENT '配置参数名称',
  `value` varchar(100) DEFAULT NULL COMMENT '配置参数值',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8 COMMENT='配置文件';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `config`
--

LOCK TABLES `config` WRITE;
/*!40000 ALTER TABLE `config` DISABLE KEYS */;
INSERT INTO `config` VALUES (1,'swiper1','file/swiperPicture1.jpg'),(2,'swiper2','file/swiperPicture2.jpg'),(3,'swiper3','file/swiperPicture3.jpg');
/*!40000 ALTER TABLE `config` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `menu`
--

DROP TABLE IF EXISTS `menu`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `menu` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `menujson` longtext COMMENT '菜单',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8 COMMENT='菜单';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `menu`
--

LOCK TABLES `menu` WRITE;
/*!40000 ALTER TABLE `menu` DISABLE KEYS */;
INSERT INTO `menu` VALUES (1,'2024-01-03 07:53:41','[{\"backMenu\":[{\"child\":[{\"appFrontIcon\":\"cuIcon-album\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"menu\":\"食品资讯\",\"menuJump\":\"列表\",\"tableName\":\"news\"}],\"fontClass\":\"icon-common12\",\"menu\":\"新闻资讯管理\",\"unicode\":\"&#xedf4;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-news\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"menu\":\"食材百科\",\"menuJump\":\"列表\",\"tableName\":\"shicaibaike\"}],\"fontClass\":\"icon-common20\",\"menu\":\"食材百科管理\",\"unicode\":\"&#xee02;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-camera\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"menu\":\"轮播图\",\"menuJump\":\"列表\",\"tableName\":\"config\"}],\"fontClass\":\"icon-common50\",\"menu\":\"轮播图管理\",\"unicode\":\"&#xef96;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-present\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"menu\":\"食材位置\",\"menuJump\":\"列表\",\"tableName\":\"shicaiweizhi\"}],\"fontClass\":\"icon-common18\",\"menu\":\"食材位置管理\",\"unicode\":\"&#xedff;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-medal\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"menu\":\"食谱信息\",\"menuJump\":\"列表\",\"tableName\":\"shipuxinxi\"}],\"fontClass\":\"icon-common23\",\"menu\":\"食谱信息管理\",\"unicode\":\"&#xee05;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-shop\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"menu\":\"管理员\",\"menuJump\":\"列表\",\"tableName\":\"users\"},{\"appFrontIcon\":\"cuIcon-shop\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"menu\":\"用户\",\"menuJump\":\"列表\",\"tableName\":\"yonghu\"}],\"fontClass\":\"icon-common5\",\"menu\":\"系统用户\",\"unicode\":\"&#xedae;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-album\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"menu\":\"食材烹饪\",\"menuJump\":\"列表\",\"tableName\":\"shicaipengren\"}],\"fontClass\":\"icon-common41\",\"menu\":\"食材烹饪管理\",\"unicode\":\"&#xeede;\"}],\"frontMenu\":[{\"child\":[{\"appFrontIcon\":\"cuIcon-news\",\"buttons\":[\"查看\",\"食材烹饪\"],\"menu\":\"食材百科\",\"menuJump\":\"列表\",\"tableName\":\"shicaibaike\"}],\"menu\":\"食材百科管理\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-copy\",\"buttons\":[\"查看\",\"开始烹饪\"],\"menu\":\"食谱信息\",\"menuJump\":\"列表\",\"tableName\":\"shipuxinxi\"}],\"menu\":\"食谱信息管理\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-flashlightopen\",\"buttons\":[\"查看\"],\"menu\":\"食品资讯\",\"menuJump\":\"列表\",\"tableName\":\"news\"}],\"menu\":\"新闻资讯管理\"}],\"hasBackLogin\":\"是\",\"hasBackRegister\":\"否\",\"hasFrontLogin\":\"否\",\"hasFrontRegister\":\"否\",\"roleName\":\"管理员\",\"tableName\":\"users\"},{\"backMenu\":[{\"child\":[{\"appFrontIcon\":\"cuIcon-news\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\",\"食谱信息\",\"食材烹饪\"],\"menu\":\"食材百科\",\"menuJump\":\"列表\",\"tableName\":\"shicaibaike\"}],\"fontClass\":\"icon-common20\",\"menu\":\"食材百科管理\",\"unicode\":\"&#xee02;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-medal\",\"buttons\":[\"新增\",\"查看\",\"食材烹饪\"],\"menu\":\"食谱信息\",\"menuJump\":\"列表\",\"tableName\":\"shipuxinxi\"}],\"fontClass\":\"icon-common23\",\"menu\":\"食谱信息管理\",\"unicode\":\"&#xee05;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-album\",\"buttons\":[\"查看\"],\"menu\":\"食材烹饪\",\"menuJump\":\"列表\",\"tableName\":\"shicaipengren\"}],\"fontClass\":\"icon-common41\",\"menu\":\"食材烹饪管理\",\"unicode\":\"&#xeede;\"}],\"frontMenu\":[{\"child\":[{\"appFrontIcon\":\"cuIcon-news\",\"buttons\":[\"查看\",\"食材烹饪\"],\"menu\":\"食材百科\",\"menuJump\":\"列表\",\"tableName\":\"shicaibaike\"}],\"menu\":\"食材百科管理\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-copy\",\"buttons\":[\"查看\",\"开始烹饪\"],\"menu\":\"食谱信息\",\"menuJump\":\"列表\",\"tableName\":\"shipuxinxi\"}],\"menu\":\"食谱信息管理\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-flashlightopen\",\"buttons\":[\"查看\"],\"menu\":\"食品资讯\",\"menuJump\":\"列表\",\"tableName\":\"news\"}],\"menu\":\"新闻资讯管理\"}],\"hasBackLogin\":\"否\",\"hasBackRegister\":\"否\",\"hasFrontLogin\":\"是\",\"hasFrontRegister\":\"是\",\"roleName\":\"用户\",\"tableName\":\"yonghu\"}]');
/*!40000 ALTER TABLE `menu` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `news`
--

DROP TABLE IF EXISTS `news`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `news` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `title` varchar(200) NOT NULL COMMENT '标题',
  `introduction` longtext COMMENT '简介',
  `picture` longtext NOT NULL COMMENT '图片',
  `content` longtext NOT NULL COMMENT '内容',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=77 DEFAULT CHARSET=utf8 COMMENT='食品资讯';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `news`
--

LOCK TABLES `news` WRITE;
/*!40000 ALTER TABLE `news` DISABLE KEYS */;
INSERT INTO `news` VALUES (71,'2024-01-03 07:53:41','这是标题1','这是简介1','file/newsPicture1.jpg','这是内容1'),(72,'2024-01-03 07:53:41','这是标题2','这是简介2','file/newsPicture2.jpg','这是内容2'),(73,'2024-01-03 07:53:41','这是标题3','这是简介3','file/newsPicture3.jpg','这是内容3'),(74,'2024-01-03 07:53:41','这是标题4','这是简介4','file/newsPicture4.jpg','这是内容4'),(75,'2024-01-03 07:53:41','这是标题5','这是简介5','file/newsPicture5.jpg','这是内容5'),(76,'2024-01-03 07:53:41','这是标题6','这是简介6','file/newsPicture6.jpg','这是内容6');
/*!40000 ALTER TABLE `news` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `shicaibaike`
--

DROP TABLE IF EXISTS `shicaibaike`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `shicaibaike` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `shicaimingcheng` varchar(200) NOT NULL COMMENT '食材名称',
  `shicaitupian` longtext COMMENT '食材图片',
  `shicaiweizhi` varchar(200) DEFAULT NULL COMMENT '食材位置',
  `shicaishuliang` int(11) NOT NULL COMMENT '食材数量',
  `yingyangjiazhi` longtext COMMENT '营养价值',
  `baozhiqi` date NOT NULL COMMENT '保质期',
  `yonghuzhanghao` varchar(200) DEFAULT NULL COMMENT '用户账号',
  `yonghuxingming` varchar(200) DEFAULT NULL COMMENT '用户姓名',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=47 DEFAULT CHARSET=utf8 COMMENT='食材百科';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `shicaibaike`
--

LOCK TABLES `shicaibaike` WRITE;
/*!40000 ALTER TABLE `shicaibaike` DISABLE KEYS */;
INSERT INTO `shicaibaike` VALUES (41,'2024-01-03 07:53:41','食材名称1','file/shicaibaikeShicaitupian1.jpg,file/shicaibaikeShicaitupian2.jpg,file/shicaibaikeShicaitupian3.jpg','食材位置1',1,'营养价值1','2024-01-03','用户账号1','用户姓名1'),(42,'2024-01-03 07:53:41','食材名称2','file/shicaibaikeShicaitupian2.jpg,file/shicaibaikeShicaitupian3.jpg,file/shicaibaikeShicaitupian4.jpg','食材位置2',2,'营养价值2','2024-01-03','用户账号2','用户姓名2'),(43,'2024-01-03 07:53:41','食材名称3','file/shicaibaikeShicaitupian3.jpg,file/shicaibaikeShicaitupian4.jpg,file/shicaibaikeShicaitupian5.jpg','食材位置3',3,'营养价值3','2024-01-03','用户账号3','用户姓名3'),(44,'2024-01-03 07:53:41','食材名称4','file/shicaibaikeShicaitupian4.jpg,file/shicaibaikeShicaitupian5.jpg,file/shicaibaikeShicaitupian6.jpg','食材位置4',4,'营养价值4','2024-01-03','用户账号4','用户姓名4'),(45,'2024-01-03 07:53:41','食材名称5','file/shicaibaikeShicaitupian5.jpg,file/shicaibaikeShicaitupian6.jpg,file/shicaibaikeShicaitupian7.jpg','食材位置5',5,'营养价值5','2024-01-03','用户账号5','用户姓名5'),(46,'2024-01-03 07:53:41','食材名称6','file/shicaibaikeShicaitupian6.jpg,file/shicaibaikeShicaitupian7.jpg,file/shicaibaikeShicaitupian8.jpg','食材位置6',6,'营养价值6','2024-01-03','用户账号6','用户姓名6');
/*!40000 ALTER TABLE `shicaibaike` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `shicaipengren`
--

DROP TABLE IF EXISTS `shicaipengren`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `shicaipengren` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `shicaimingcheng` varchar(200) DEFAULT NULL COMMENT '食材名称',
  `shicaitupian` longtext COMMENT '食材图片',
  `shicaiweizhi` varchar(200) DEFAULT NULL COMMENT '食材位置',
  `shicaishuliang` int(11) NOT NULL COMMENT '需要数量',
  `pengrenriqi` date DEFAULT NULL COMMENT '烹饪日期',
  `yonghuzhanghao` varchar(200) DEFAULT NULL COMMENT '用户账号',
  `yonghuxingming` varchar(200) DEFAULT NULL COMMENT '用户姓名',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=67 DEFAULT CHARSET=utf8 COMMENT='食材烹饪';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `shicaipengren`
--

LOCK TABLES `shicaipengren` WRITE;
/*!40000 ALTER TABLE `shicaipengren` DISABLE KEYS */;
INSERT INTO `shicaipengren` VALUES (61,'2024-01-03 07:53:41','食材名称1','file/shicaipengrenShicaitupian1.jpg,file/shicaipengrenShicaitupian2.jpg,file/shicaipengrenShicaitupian3.jpg','食材位置1',1,'2024-01-03','用户账号1','用户姓名1'),(62,'2024-01-03 07:53:41','食材名称2','file/shicaipengrenShicaitupian2.jpg,file/shicaipengrenShicaitupian3.jpg,file/shicaipengrenShicaitupian4.jpg','食材位置2',2,'2024-01-03','用户账号2','用户姓名2'),(63,'2024-01-03 07:53:41','食材名称3','file/shicaipengrenShicaitupian3.jpg,file/shicaipengrenShicaitupian4.jpg,file/shicaipengrenShicaitupian5.jpg','食材位置3',3,'2024-01-03','用户账号3','用户姓名3'),(64,'2024-01-03 07:53:41','食材名称4','file/shicaipengrenShicaitupian4.jpg,file/shicaipengrenShicaitupian5.jpg,file/shicaipengrenShicaitupian6.jpg','食材位置4',4,'2024-01-03','用户账号4','用户姓名4'),(65,'2024-01-03 07:53:41','食材名称5','file/shicaipengrenShicaitupian5.jpg,file/shicaipengrenShicaitupian6.jpg,file/shicaipengrenShicaitupian7.jpg','食材位置5',5,'2024-01-03','用户账号5','用户姓名5'),(66,'2024-01-03 07:53:41','食材名称6','file/shicaipengrenShicaitupian6.jpg,file/shicaipengrenShicaitupian7.jpg,file/shicaipengrenShicaitupian8.jpg','食材位置6',6,'2024-01-03','用户账号6','用户姓名6');
/*!40000 ALTER TABLE `shicaipengren` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `shicaiweizhi`
--

DROP TABLE IF EXISTS `shicaiweizhi`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `shicaiweizhi` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `shicaiweizhi` varchar(200) DEFAULT NULL COMMENT '食材位置',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=87 DEFAULT CHARSET=utf8 COMMENT='食材位置';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `shicaiweizhi`
--

LOCK TABLES `shicaiweizhi` WRITE;
/*!40000 ALTER TABLE `shicaiweizhi` DISABLE KEYS */;
INSERT INTO `shicaiweizhi` VALUES (81,'2024-01-03 07:53:41','食材位置1'),(82,'2024-01-03 07:53:41','食材位置2'),(83,'2024-01-03 07:53:41','食材位置3'),(84,'2024-01-03 07:53:41','食材位置4'),(85,'2024-01-03 07:53:41','食材位置5'),(86,'2024-01-03 07:53:41','食材位置6');
/*!40000 ALTER TABLE `shicaiweizhi` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `shipuxinxi`
--

DROP TABLE IF EXISTS `shipuxinxi`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `shipuxinxi` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `shipumingcheng` varchar(200) NOT NULL COMMENT '食谱名称',
  `fengmian` longtext COMMENT '封面',
  `shicaimingcheng` varchar(200) NOT NULL COMMENT '食材名称',
  `shipuxiangqing` longtext NOT NULL COMMENT '食谱详情',
  `pengrenbuzhou` longtext NOT NULL COMMENT '烹饪步骤',
  `yonghuzhanghao` varchar(200) DEFAULT NULL COMMENT '用户账号',
  `yonghuxingming` varchar(200) DEFAULT NULL COMMENT '用户姓名',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=57 DEFAULT CHARSET=utf8 COMMENT='食谱信息';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `shipuxinxi`
--

LOCK TABLES `shipuxinxi` WRITE;
/*!40000 ALTER TABLE `shipuxinxi` DISABLE KEYS */;
INSERT INTO `shipuxinxi` VALUES (51,'2024-01-03 07:53:41','食谱名称1','file/shipuxinxiFengmian1.jpg,file/shipuxinxiFengmian2.jpg,file/shipuxinxiFengmian3.jpg','食材名称1','<p style=\"text-align: start;\">鱼片成鱼片，放入碗中，鱼片中加盐、胡椒粉、料酒、鸡蛋清拌匀，放淀粉腌制15分钟，鱼头和鱼排腌制20分钟，酸菜切成丝，泡椒切碎，干辣椒剪段，油温烧至7成热，放姜片、蒜片、花椒、干辣椒段、泡椒、酸菜炒半分钟，倒清水煮开，放鱼头鱼排煮5分钟，放鱼片，变色后，放盐、鸡精等拌匀盛出。<br></p>','<p><br></p><p style=\"text-align: start;\"> &nbsp; &nbsp; &nbsp;1.鱼清洗干净，然后片成鱼片，放入碗中。</p><p style=\"text-align: start;\">　　2.在鱼片中加入盐1勺、胡椒粉1g、料酒1勺，再放入鸡蛋清搅拌均匀。</p><p style=\"text-align: start;\">　　3.放入淀粉1勺，腌制15分钟，鱼头和鱼排中加入盐1勺、料酒1勺腌制20分钟。</p><p style=\"text-align: start;\">　　4.酸菜清洗干净，然后挤干水分，切成酸菜丝，泡椒25g切碎，干辣椒3个剪成段状，姜1块切片，大蒜2瓣切片。</p><p style=\"text-align: start;\">　　5.锅内放入适量油，油温烧至7成热，放入姜片、蒜片、花椒、干辣椒段、泡椒、酸菜，快速翻炒半分钟。</p><p style=\"text-align: start;\">　　6.倒入适量清水，大火煮开，放入鱼头鱼排煮5分钟，然后将腌好的鱼片逐片放入锅中。</p><p style=\"text-align: start;\">　　7.鱼肉煮至变色后，放盐1勺、鸡精1勺、白糖1g、胡椒粉1g拌匀后盛出。</p>','用户账号1','用户姓名1'),(52,'2024-01-03 07:53:41','食谱名称2','file/shipuxinxiFengmian2.jpg,file/shipuxinxiFengmian3.jpg,file/shipuxinxiFengmian4.jpg','食材名称2','食谱详情2','烹饪步骤2','用户账号2','用户姓名2'),(53,'2024-01-03 07:53:41','食谱名称3','file/shipuxinxiFengmian3.jpg,file/shipuxinxiFengmian4.jpg,file/shipuxinxiFengmian5.jpg','食材名称3','食谱详情3','烹饪步骤3','用户账号3','用户姓名3'),(54,'2024-01-03 07:53:41','食谱名称4','file/shipuxinxiFengmian4.jpg,file/shipuxinxiFengmian5.jpg,file/shipuxinxiFengmian6.jpg','食材名称4','食谱详情4','烹饪步骤4','用户账号4','用户姓名4'),(55,'2024-01-03 07:53:41','食谱名称5','file/shipuxinxiFengmian5.jpg,file/shipuxinxiFengmian6.jpg,file/shipuxinxiFengmian7.jpg','食材名称5','食谱详情5','烹饪步骤5','用户账号5','用户姓名5'),(56,'2024-01-03 07:53:41','食谱名称6','file/shipuxinxiFengmian6.jpg,file/shipuxinxiFengmian7.jpg,file/shipuxinxiFengmian8.jpg','食材名称6','食谱详情6','烹饪步骤6','用户账号6','用户姓名6');
/*!40000 ALTER TABLE `shipuxinxi` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `token`
--

DROP TABLE IF EXISTS `token`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `token` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `userid` bigint(20) NOT NULL COMMENT '用户id',
  `username` varchar(100) NOT NULL COMMENT '用户名',
  `tablename` varchar(100) DEFAULT NULL COMMENT '表名',
  `role` varchar(100) DEFAULT NULL COMMENT '角色',
  `token` varchar(200) NOT NULL COMMENT '密码',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '新增时间',
  `expiratedtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '过期时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8 COMMENT='token表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `token`
--

LOCK TABLES `token` WRITE;
/*!40000 ALTER TABLE `token` DISABLE KEYS */;
INSERT INTO `token` VALUES (1,31,'用户账号1','yonghu','用户','9z4x4tfj1f6hnguxnwzkyqqsum5hu4ua','2024-01-03 07:55:08','2024-01-03 08:55:09'),(2,1,'admin','users','管理员','xqjfov50jcs8i2s54m3hq90oxyx00nms','2024-01-03 07:55:49','2024-01-03 08:55:49');
/*!40000 ALTER TABLE `token` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `users` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `username` varchar(200) NOT NULL COMMENT '用户名',
  `password` varchar(200) NOT NULL COMMENT '密码',
  `role` varchar(200) DEFAULT NULL COMMENT '角色',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8 COMMENT='管理员';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES (1,'2024-01-03 07:53:41','admin','admin','管理员');
/*!40000 ALTER TABLE `users` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `yonghu`
--

DROP TABLE IF EXISTS `yonghu`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `yonghu` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `yonghuzhanghao` varchar(200) NOT NULL COMMENT '用户账号',
  `yonghumima` varchar(200) NOT NULL COMMENT '用户密码',
  `yonghuxingming` varchar(200) NOT NULL COMMENT '用户姓名',
  `touxiang` longtext COMMENT '头像',
  `xingbie` varchar(200) DEFAULT NULL COMMENT '性别',
  `shoujihaoma` varchar(200) DEFAULT NULL COMMENT '手机号码',
  PRIMARY KEY (`id`),
  UNIQUE KEY `yonghuzhanghao` (`yonghuzhanghao`)
) ENGINE=InnoDB AUTO_INCREMENT=37 DEFAULT CHARSET=utf8 COMMENT='用户';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `yonghu`
--

LOCK TABLES `yonghu` WRITE;
/*!40000 ALTER TABLE `yonghu` DISABLE KEYS */;
INSERT INTO `yonghu` VALUES (31,'2024-01-03 07:53:41','用户账号1','e10adc3949ba59abbe56e057f20f883e','用户姓名1','file/yonghuTouxiang1.jpg','男','19819881111'),(32,'2024-01-03 07:53:41','用户账号2','e10adc3949ba59abbe56e057f20f883e','用户姓名2','file/yonghuTouxiang2.jpg','男','19819881112'),(33,'2024-01-03 07:53:41','用户账号3','e10adc3949ba59abbe56e057f20f883e','用户姓名3','file/yonghuTouxiang3.jpg','男','19819881113'),(34,'2024-01-03 07:53:41','用户账号4','e10adc3949ba59abbe56e057f20f883e','用户姓名4','file/yonghuTouxiang4.jpg','男','19819881114'),(35,'2024-01-03 07:53:41','用户账号5','e10adc3949ba59abbe56e057f20f883e','用户姓名5','file/yonghuTouxiang5.jpg','男','19819881115'),(36,'2024-01-03 07:53:41','用户账号6','e10adc3949ba59abbe56e057f20f883e','用户姓名6','file/yonghuTouxiang6.jpg','男','19819881116');
/*!40000 ALTER TABLE `yonghu` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2024-01-04 10:09:27
