-- MariaDB dump 10.19  Distrib 10.4.32-MariaDB, for Win64 (AMD64)
--
-- Host: localhost    Database: asp_website
-- ------------------------------------------------------
-- Server version	10.4.32-MariaDB

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Current Database: `asp_website`
--

CREATE DATABASE /*!32312 IF NOT EXISTS*/ `asp_website` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci */;

USE `asp_website`;

--
-- Table structure for table `calchistory`
--

DROP TABLE IF EXISTS `calchistory`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `calchistory` (
  `Id` int(11) NOT NULL AUTO_INCREMENT,
  `Username` varchar(50) NOT NULL,
  `Expression` varchar(200) NOT NULL,
  `ResultValue` varchar(100) NOT NULL,
  `CreatedAt` datetime NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`Id`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `calchistory`
--

LOCK TABLES `calchistory` WRITE;
/*!40000 ALTER TABLE `calchistory` DISABLE KEYS */;
INSERT INTO `calchistory` VALUES (6,'guest','9 + 3','12','2026-12-03 16:23:13');
/*!40000 ALTER TABLE `calchistory` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `menuitems`
--

DROP TABLE IF EXISTS `menuitems`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `menuitems` (
  `Id` varchar(32) NOT NULL,
  `Name` varchar(100) NOT NULL,
  `Category` varchar(50) NOT NULL,
  `Price` decimal(10,2) NOT NULL,
  `ImagePath` varchar(260) DEFAULT NULL,
  `Available` tinyint(1) NOT NULL DEFAULT 1,
  `Stock` int(11) NOT NULL DEFAULT 0,
  `Sold` int(11) NOT NULL DEFAULT 0,
  `Style` varchar(60) DEFAULT NULL,
  `Sizes` varchar(500) DEFAULT NULL,
  PRIMARY KEY (`Id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `menuitems`
--

LOCK TABLES `menuitems` WRITE;
/*!40000 ALTER TABLE `menuitems` DISABLE KEYS */;
INSERT INTO `menuitems` VALUES ('0af0832e2c034b1694bde36c30287787','Black/White/Black','LeBron TR 1',6495.00,'~/Content/shoes/fj6151-007.png',1,30,8,NULL,NULL),('1dd5277ce7cb4416b7537f160675c636','Cream II/Gold Leaf/White','LeBron TR 1',6495.00,'~/Content/shoes/fj6151-202.png',1,20,6,NULL,NULL),('2b0e14c544fb43ff81cc859fc3e6e89f','Black/Medium Soft Pink/White','LeBron NXXT Gen',7495.00,'~/Content/shoes/dr8784-003.png',1,18,3,NULL,NULL),('39918e1eac5442d5a4fff88e9d40d278','Cool Grey/Iron Grey/Aluminum','LeBron TR 1',6495.00,'~/Content/shoes/fj6151-008.png',1,28,5,NULL,NULL),('4e1d9c164e2d4e618419e8a89f8069ba','Phantom/Light Orewood Brown/Metallic Gold/Camo Green','LeBron TR 1',6495.00,'~/Content/shoes/fj6151-009.png',1,16,2,NULL,NULL),('51040776d07c40a096991a58571f0e23','Wolf Grey/Iron Grey/Black/White','LeBron NXXT Gen',7495.00,'~/Content/shoes/dr8784-004.png',1,20,2,NULL,NULL),('5242ff2a3a7449df9a8432c686daf3f9','Pinksicle/Alabaster/Hydrogen Blue/Black','LeBron TR 1',6495.00,'~/Content/shoes/fj6151-602.png',1,18,4,NULL,NULL),('5cf36ca976894c32a8f52f4195dc713d','Black/Volt/White','LeBron Witness 8',7945.00,'~/Uploads/menu/5cf36ca976894c32a8f52f4195dc713d.png',1,3,0,'FB2239-002','M 13 / W 14.5'),('64d7d81ca0654eea8729e2e76ed1c874','White/Black/Metallic Silver','LeBron NXXT Gen',7495.00,'~/Content/shoes/dr8784-101.png',1,22,4,NULL,NULL),('987f88a10fb446208d3c0483afe954d7','Sail/Orange Frost','LeBron TR 1',6495.00,'~/Content/shoes/fj6151-102.png',1,26,7,NULL,NULL),('9bddc7ad2de54ec4be559ed746c580b2','Aluminum/University Gold/White','LeBron TR 1',6495.00,'~/Content/shoes/fj6151-401.png',1,24,3,NULL,NULL),('a1a9f7a0473347cfb9587ba66c1d6eaf','Light Orewood Brown/Sesame/Sail/Coral Chalk','LeBron NXXT Gen',7495.00,'~/Content/shoes/dr8784-100.png',1,16,1,NULL,NULL),('a4f0c73993d24514aa7733f57456b27e','White/Light Smoke Grey/Black','LeBron Witness 8',8560.00,'~/Uploads/menu/a4f0c73993d24514aa7733f57456b27e.png',1,2,0,'FB2239-100','M 12 / W 13.5'),('b1b9c5d8dde04a28ace7bbb1b929e00b','Dusty Cactus/Pink Blast/Black','LeBron TR 1',6495.00,'~/Content/shoes/fj6151-301.png',1,22,5,NULL,NULL),('f0b8122bbd3e43c1b66fb9aecef44289','Black/University Red/White','LeBron Witness 8',9560.00,'~/Uploads/menu/f0b8122bbd3e43c1b66fb9aecef44289.png',1,2,0,'FB2239-005','M 13 / W 14.5');
/*!40000 ALTER TABLE `menuitems` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `orderitems`
--

DROP TABLE IF EXISTS `orderitems`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `orderitems` (
  `Id` int(11) NOT NULL AUTO_INCREMENT,
  `OrderId` int(11) NOT NULL,
  `MenuItemId` varchar(32) DEFAULT NULL,
  `ItemName` varchar(100) NOT NULL,
  `UnitPrice` decimal(10,2) NOT NULL,
  `Qty` int(11) NOT NULL,
  PRIMARY KEY (`Id`),
  KEY `FK_OrderItems_Orders` (`OrderId`),
  CONSTRAINT `FK_OrderItems_Orders` FOREIGN KEY (`OrderId`) REFERENCES `orders` (`Id`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `orderitems`
--

LOCK TABLES `orderitems` WRITE;
/*!40000 ALTER TABLE `orderitems` DISABLE KEYS */;
INSERT INTO `orderitems` VALUES (1,1,'13913de0c814436eb3dd892ee71dad4d','Jack',105.00,2),(2,1,'b618307cfba24f0887af77419c1d9d07','Flicker',90.00,1),(3,1,'9bf8ab227a1844cea6c61beef3757ad6','Spinner',70.00,1),(4,1,'5609da826c714569a4082758100a1847','Beamer',95.00,1),(5,1,'6ca482cf6bd648a2a9edf7aa1a01f6ee','Pat',120.00,1),(6,1,'c7ff94a68eb6480f8b7579670e52e6e2','Squeeze',95.00,3),(7,2,'9bf8ab227a1844cea6c61beef3757ad6','Spinner',70.00,1),(8,3,'6ca482cf6bd648a2a9edf7aa1a01f6ee','Pat',120.00,1);
/*!40000 ALTER TABLE `orderitems` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `orders`
--

DROP TABLE IF EXISTS `orders`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `orders` (
  `Id` int(11) NOT NULL AUTO_INCREMENT,
  `Username` varchar(50) NOT NULL,
  `OrderType` varchar(30) NOT NULL,
  `PaymentMethod` varchar(30) NOT NULL,
  `Total` decimal(10,2) NOT NULL,
  `CreatedAt` datetime NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`Id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `orders`
--

LOCK TABLES `orders` WRITE;
/*!40000 ALTER TABLE `orders` DISABLE KEYS */;
INSERT INTO `orders` VALUES (1,'','Counter','Cash',870.00,'2026-12-03 14:52:07'),(2,'','Counter','Cash',70.00,'2026-12-03 14:52:13'),(3,'','Counter','Cash',120.00,'2026-12-03 15:15:10');
/*!40000 ALTER TABLE `orders` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `toolcategories`
--

DROP TABLE IF EXISTS `toolcategories`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `toolcategories` (
  `Name` varchar(80) NOT NULL,
  PRIMARY KEY (`Name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `toolcategories`
--

LOCK TABLES `toolcategories` WRITE;
/*!40000 ALTER TABLE `toolcategories` DISABLE KEYS */;
INSERT INTO `toolcategories` VALUES ('LeBron Witness 8');
/*!40000 ALTER TABLE `toolcategories` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `users` (
  `user_id` int(11) NOT NULL AUTO_INCREMENT,
  `username` varchar(255) DEFAULT NULL,
  `password` varchar(255) DEFAULT NULL,
  `display_name` varchar(255) DEFAULT NULL,
  `user_type` int(11) DEFAULT NULL,
  `security_answer` varchar(255) DEFAULT NULL,
  `full_name` varchar(100) DEFAULT NULL,
  `age` varchar(10) DEFAULT NULL,
  `gender` varchar(20) DEFAULT NULL,
  `course_section` varchar(50) DEFAULT NULL,
  `address` varchar(250) DEFAULT NULL,
  `student_no` varchar(50) DEFAULT NULL,
  `contact_no` varchar(50) DEFAULT NULL,
  `photo_path` varchar(260) DEFAULT NULL,
  `email` varchar(120) DEFAULT NULL,
  `birthday` varchar(40) DEFAULT NULL,
  `nationality` varchar(80) DEFAULT NULL,
  `year_level` varchar(40) DEFAULT NULL,
  `guardian_name` varchar(120) DEFAULT NULL,
  `first_name` varchar(80) DEFAULT NULL,
  `middle_name` varchar(80) DEFAULT NULL,
  `last_name` varchar(80) DEFAULT NULL,
  PRIMARY KEY (`user_id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES (1,'joshua','03ac674216f3e15c761ee1a5e255f067953623c8b388b4459e13f978d7c846f4','Rhiz',1,'ff5fc1008c857f5db0b881d9985ce72d88a24dd6ab1ccb150809235d339b0415','Joshua Trajano','19','Male','BSIT','5225 Demetillo st. Valenzuela City','1440','09349297178','','joshuatrajano143@gmail.com','2005-06-23','','4th Year','','Joshua','','Trajano');
/*!40000 ALTER TABLE `users` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping events for database 'asp_website'
--

--
-- Dumping routines for database 'asp_website'
--
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-12-03 18:22:25
