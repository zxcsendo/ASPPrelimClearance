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
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `calchistory`
--

LOCK TABLES `calchistory` WRITE;
/*!40000 ALTER TABLE `calchistory` DISABLE KEYS */;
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
  PRIMARY KEY (`Id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `menuitems`
--

LOCK TABLES `menuitems` WRITE;
/*!40000 ALTER TABLE `menuitems` DISABLE KEYS */;
INSERT INTO `menuitems` VALUES ('13913de0c814436eb3dd892ee71dad4d','Jack','Other Tools',105.00,'~/Content/tools/jack.png',1,18,7),('26b49f38cd194f7482356d1a034bb81f','Zip','Other Tools',72.00,'~/Content/tools/zip.png',1,32,7),('34930b5a82024868b4178d3d32e88ce8','Pinzas','Other Tools',80.00,'~/Content/tools/pinzas.png',1,30,6),('36e1a18ca42441c89b9dacfd2295486f','Felipe','Main Tools',85.00,'~/Content/tools/felipe.png',1,40,12),('4f01dd6439734cd5bb37e6ac7a6d4958','Roland','Other Tools',99.00,'~/Content/tools/roland.png',1,22,6),('5609da826c714569a4082758100a1847','Beamer','Other Tools',95.00,'~/Content/tools/beamer.png',1,23,6),('6ca482cf6bd648a2a9edf7aa1a01f6ee','Pat','Main Tools',120.00,'~/Content/tools/pat.png',1,34,15),('8ec7b4c1ea4445358f864f2400d022b2','Dusty','Main Tools',150.00,'~/Content/tools/dusty.png',1,28,9),('95d2f51c76134a8c9f7fb0410a039305','Sneeze','Other Tools',68.00,'~/Content/tools/sneeze.png',1,28,6),('9a263c743b724a889f1111b177401205','Junior','Other Tools',65.00,'~/Content/tools/junior.png',1,36,10),('9bf8ab227a1844cea6c61beef3757ad6','Spinner','Other Tools',70.00,'~/Content/tools/spinner.png',1,32,9),('ae4470f2354749ceb2e0caa2eaa11154','Stretch','Main Tools',75.00,'~/Uploads/menu/ae4470f2354749ceb2e0caa2eaa11154.png',1,40,16),('b326173fc5db47cd81a40fedbc993f8a','Lily','Other Tools',78.00,'~/Uploads/menu/b326173fc5db47cd81a40fedbc993f8a.png',1,30,8),('b618307cfba24f0887af77419c1d9d07','Flicker','Main Tools',90.00,'~/Content/tools/flicker.png',1,25,9),('bb54b9d7c85c4fe7be923282d8f1cf25','Turner','Main Tools',85.00,'~/Content/tools/turner.png',1,38,10),('c7ff94a68eb6480f8b7579670e52e6e2','Squeeze','Main Tools',95.00,'~/Content/tools/squeeze.png',1,29,14),('d4036bfa63a141db8969b6fe2a64ba01','Rusty','Main Tools',110.00,'~/Content/tools/rusty.png',1,30,13),('e3da034a881c46f49ace2499ff092d7e','Lefty','Other Tools',88.00,'~/Uploads/menu/e3da034a881c46f49ace2499ff092d7e.png',1,28,9),('f1236f80c0cc429c856763ecc0aefeea','Totts','Other Tools',76.00,'~/Content/tools/totts.png',1,25,4);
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
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `orderitems`
--

LOCK TABLES `orderitems` WRITE;
/*!40000 ALTER TABLE `orderitems` DISABLE KEYS */;
INSERT INTO `orderitems` VALUES (1,1,'13913de0c814436eb3dd892ee71dad4d','Jack',105.00,2),(2,1,'b618307cfba24f0887af77419c1d9d07','Flicker',90.00,1),(3,1,'9bf8ab227a1844cea6c61beef3757ad6','Spinner',70.00,1),(4,1,'5609da826c714569a4082758100a1847','Beamer',95.00,1),(5,1,'6ca482cf6bd648a2a9edf7aa1a01f6ee','Pat',120.00,1),(6,1,'c7ff94a68eb6480f8b7579670e52e6e2','Squeeze',95.00,3),(7,2,'9bf8ab227a1844cea6c61beef3757ad6','Spinner',70.00,1);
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
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `orders`
--

LOCK TABLES `orders` WRITE;
/*!40000 ALTER TABLE `orders` DISABLE KEYS */;
INSERT INTO `orders` VALUES (1,'','Counter','Cash',870.00,'2026-12-03 14:52:07'),(2,'','Counter','Cash',70.00,'2026-12-03 14:52:13');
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

-- Dump completed on 2026-12-03 15:08:43
