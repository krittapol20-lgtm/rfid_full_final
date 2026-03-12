-- MySQL dump 10.13  Distrib 8.0.19, for Win64 (x86_64)
--
-- Host: 127.0.0.1    Database: rfid_db_final
-- ------------------------------------------------------
-- Server version	8.0.45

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
-- Table structure for table `bank`
--

DROP TABLE IF EXISTS `bank`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `bank` (
  `account_number` varchar(50) NOT NULL,
  `bank_name` varchar(20) NOT NULL,
  PRIMARY KEY (`account_number`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `bank`
--

LOCK TABLES `bank` WRITE;
/*!40000 ALTER TABLE `bank` DISABLE KEYS */;
INSERT INTO `bank` VALUES ('098-3-57261-4','Kbank'),('407-9-8352-6','SCB'),('739-0-40477-9','Ktb');
/*!40000 ALTER TABLE `bank` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `car`
--

DROP TABLE IF EXISTS `car`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `car` (
  `license_plate` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `id_citizen` varchar(20) NOT NULL,
  `id_vehicle_type` int NOT NULL,
  `brand` varchar(50) NOT NULL,
  `model` varchar(50) NOT NULL,
  `colour` varchar(15) NOT NULL,
  PRIMARY KEY (`license_plate`),
  KEY `fk_car_vehicle` (`id_vehicle_type`),
  KEY `fk_car_user` (`id_citizen`),
  CONSTRAINT `fk_car_user` FOREIGN KEY (`id_citizen`) REFERENCES `user` (`id_citizen`),
  CONSTRAINT `fk_car_vehicle` FOREIGN KEY (`id_vehicle_type`) REFERENCES `vehicle_type` (`id_vehicle_type`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `car`
--

LOCK TABLES `car` WRITE;
/*!40000 ALTER TABLE `car` DISABLE KEYS */;
INSERT INTO `car` VALUES ('กข1234_สุพรรณบุรี','1100401258855',1,'toyota','yaris','black'),('กข1235_สุพรรณบุรี','1100401258855',2,'isuzu','frr','white'),('คง4321_สุพรรณบุรี','1470203459182',3,'้hino','hino_f17','gray');
/*!40000 ALTER TABLE `car` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `connect_rfid`
--

DROP TABLE IF EXISTS `connect_rfid`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `connect_rfid` (
  `id_connect` int unsigned NOT NULL AUTO_INCREMENT,
  `id_verification` int unsigned NOT NULL,
  `id_officer` varchar(20) NOT NULL,
  `serial_number` varchar(50) NOT NULL,
  `status` varchar(50) NOT NULL,
  `date/time` datetime NOT NULL,
  PRIMARY KEY (`id_connect`),
  KEY `fk_connect_rfid_rfid_device` (`serial_number`),
  KEY `fk_connect_rfid_payment_verification` (`id_verification`),
  KEY `fk_connect_rfid_officer` (`id_officer`),
  CONSTRAINT `fk_connect_rfid_officer` FOREIGN KEY (`id_officer`) REFERENCES `officer` (`id_officer`),
  CONSTRAINT `fk_connect_rfid_payment_verification` FOREIGN KEY (`id_verification`) REFERENCES `payment_verification` (`id_verification`),
  CONSTRAINT `fk_connect_rfid_rfid_device` FOREIGN KEY (`serial_number`) REFERENCES `rfid_device` (`serial_number`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `connect_rfid`
--

LOCK TABLES `connect_rfid` WRITE;
/*!40000 ALTER TABLE `connect_rfid` DISABLE KEYS */;
INSERT INTO `connect_rfid` VALUES (1,1,'a0003','a00000001','success','2026-03-13 11:20:34'),(2,2,'a0003','a00000002','success','2026-03-15 09:25:36'),(3,3,'a0003','a00000003','success','2026-03-15 10:28:06');
/*!40000 ALTER TABLE `connect_rfid` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `delivery_rfid`
--

DROP TABLE IF EXISTS `delivery_rfid`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `delivery_rfid` (
  `id_delivery` int unsigned NOT NULL AUTO_INCREMENT,
  `id_connect` int unsigned NOT NULL,
  `id_officer` varchar(50) NOT NULL,
  `delivery_date` date NOT NULL,
  `received_date` date NOT NULL,
  `status` varchar(50) NOT NULL,
  PRIMARY KEY (`id_delivery`),
  KEY `fk_delivery_rfid_connect_rfid` (`id_connect`),
  KEY `fk_delivery_rfid_officer` (`id_officer`),
  CONSTRAINT `fk_delivery_rfid_connect_rfid` FOREIGN KEY (`id_connect`) REFERENCES `connect_rfid` (`id_connect`),
  CONSTRAINT `fk_delivery_rfid_officer` FOREIGN KEY (`id_officer`) REFERENCES `officer` (`id_officer`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `delivery_rfid`
--

LOCK TABLES `delivery_rfid` WRITE;
/*!40000 ALTER TABLE `delivery_rfid` DISABLE KEYS */;
INSERT INTO `delivery_rfid` VALUES (1,1,'a0002','2026-03-16','2026-03-17','delivered'),(2,2,'a0002','2026-03-16','2026-03-17','delivered'),(3,3,'a0002','2026-03-16','2026-03-18','delivered');
/*!40000 ALTER TABLE `delivery_rfid` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `expressway`
--

DROP TABLE IF EXISTS `expressway`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `expressway` (
  `id_expressway` varchar(50) NOT NULL,
  `expressway_name` varchar(50) NOT NULL,
  PRIMARY KEY (`id_expressway`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `expressway`
--

LOCK TABLES `expressway` WRITE;
/*!40000 ALTER TABLE `expressway` DISABLE KEYS */;
INSERT INTO `expressway` VALUES ('ex0001','si_rat_expressway');
/*!40000 ALTER TABLE `expressway` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `link_bank_to_wallet`
--

DROP TABLE IF EXISTS `link_bank_to_wallet`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `link_bank_to_wallet` (
  `id_link` int unsigned NOT NULL AUTO_INCREMENT,
  `id_wallet` varchar(50) NOT NULL,
  `account_number` varchar(50) NOT NULL,
  `date/time` datetime NOT NULL,
  `status` varchar(50) NOT NULL,
  PRIMARY KEY (`id_link`),
  KEY `fk_link_bank_to_wallet_id_wallet` (`id_wallet`),
  KEY `fk_link_bank_to_wallet_bank` (`account_number`),
  CONSTRAINT `fk_link_bank_to_wallet_bank` FOREIGN KEY (`account_number`) REFERENCES `bank` (`account_number`),
  CONSTRAINT `fk_link_bank_to_wallet_id_wallet` FOREIGN KEY (`id_wallet`) REFERENCES `wallet` (`id_wallet`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `link_bank_to_wallet`
--

LOCK TABLES `link_bank_to_wallet` WRITE;
/*!40000 ALTER TABLE `link_bank_to_wallet` DISABLE KEYS */;
INSERT INTO `link_bank_to_wallet` VALUES (3,'w0001','739-0-40477-9','2026-03-19 20:00:03','inactive'),(4,'w0002','098-3-57261-4','2026-03-20 13:56:32','active'),(5,'w0003','739-0-40477-9','2026-03-20 20:23:03','active');
/*!40000 ALTER TABLE `link_bank_to_wallet` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `officer`
--

DROP TABLE IF EXISTS `officer`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `officer` (
  `id_officer` varchar(20) NOT NULL,
  `first_name` varchar(50) NOT NULL,
  `last_name` varchar(50) NOT NULL,
  `tel` varchar(20) NOT NULL,
  `role` varchar(50) NOT NULL,
  `email` varchar(50) NOT NULL,
  PRIMARY KEY (`id_officer`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `officer`
--

LOCK TABLES `officer` WRITE;
/*!40000 ALTER TABLE `officer` DISABLE KEYS */;
INSERT INTO `officer` VALUES ('a0001','ทองคำ','มีดี','0843485672','ตรวจเอกสาร','tongcum@express.co.th'),('a0002','ทองดี','มีสุข','0854882468','ส่งอุปกรณ์','tongdee@express.co.th'),('a0003','ทองขาว','มีชัย','0862485694','เชื่อมอุปกรณ์','tongkow@express.co.th');
/*!40000 ALTER TABLE `officer` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `payment_rfid_device`
--

DROP TABLE IF EXISTS `payment_rfid_device`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `payment_rfid_device` (
  `id_payment` int unsigned NOT NULL AUTO_INCREMENT,
  `id_register` int unsigned NOT NULL,
  `date/time` datetime NOT NULL,
  `status` varchar(50) NOT NULL,
  PRIMARY KEY (`id_payment`),
  KEY `fk_payment_rfid_device_register` (`id_register`),
  CONSTRAINT `fk_payment_rfid_device_register` FOREIGN KEY (`id_register`) REFERENCES `register` (`id_register`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `payment_rfid_device`
--

LOCK TABLES `payment_rfid_device` WRITE;
/*!40000 ALTER TABLE `payment_rfid_device` DISABLE KEYS */;
INSERT INTO `payment_rfid_device` VALUES (1,1,'2026-03-12 10:28:32','uploaded'),(2,2,'2026-03-13 17:05:02','uploaded'),(3,3,'2026-03-13 13:00:50','uploaded');
/*!40000 ALTER TABLE `payment_rfid_device` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `payment_verification`
--

DROP TABLE IF EXISTS `payment_verification`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `payment_verification` (
  `id_verification` int unsigned NOT NULL AUTO_INCREMENT,
  `id_payment` int unsigned NOT NULL,
  `id_officer` varchar(50) NOT NULL,
  `status` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `date/time` datetime NOT NULL,
  PRIMARY KEY (`id_verification`),
  KEY `fk_payment_verification_payment` (`id_payment`),
  KEY `fk_payment_verification_officer` (`id_officer`),
  CONSTRAINT `fk_payment_verification_officer` FOREIGN KEY (`id_officer`) REFERENCES `officer` (`id_officer`),
  CONSTRAINT `fk_payment_verification_payment` FOREIGN KEY (`id_payment`) REFERENCES `payment_rfid_device` (`id_payment`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `payment_verification`
--

LOCK TABLES `payment_verification` WRITE;
/*!40000 ALTER TABLE `payment_verification` DISABLE KEYS */;
INSERT INTO `payment_verification` VALUES (1,1,'a0001','approved','2026-03-13 15:03:27'),(2,2,'a0001','approved','2026-03-14 12:03:27'),(3,3,'a0001','approved','2026-03-14 13:03:57');
/*!40000 ALTER TABLE `payment_verification` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `register`
--

DROP TABLE IF EXISTS `register`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `register` (
  `id_register` int unsigned NOT NULL AUTO_INCREMENT,
  `id_officer` varchar(255) NOT NULL,
  `license_plate` varchar(255) NOT NULL,
  `register_date` datetime NOT NULL,
  `status` varchar(50) NOT NULL,
  PRIMARY KEY (`id_register`),
  KEY `fk_register_officer` (`id_officer`),
  KEY `fk_register_car` (`license_plate`),
  CONSTRAINT `fk_register_car` FOREIGN KEY (`license_plate`) REFERENCES `car` (`license_plate`),
  CONSTRAINT `fk_register_officer` FOREIGN KEY (`id_officer`) REFERENCES `officer` (`id_officer`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `register`
--

LOCK TABLES `register` WRITE;
/*!40000 ALTER TABLE `register` DISABLE KEYS */;
INSERT INTO `register` VALUES (1,'a0001','กข1234_สุพรรณบุรี','2026-03-11 19:19:40','approved'),(2,'a0001','กข1235_สุพรรณบุรี','2026-03-12 12:50:48','approved'),(3,'a0001','คง4321_สุพรรณบุรี','2026-03-12 13:47:23','approved');
/*!40000 ALTER TABLE `register` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `rfid_device`
--

DROP TABLE IF EXISTS `rfid_device`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `rfid_device` (
  `serial_number` varchar(50) NOT NULL,
  `status` varchar(50) NOT NULL,
  PRIMARY KEY (`serial_number`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `rfid_device`
--

LOCK TABLES `rfid_device` WRITE;
/*!40000 ALTER TABLE `rfid_device` DISABLE KEYS */;
INSERT INTO `rfid_device` VALUES ('a00000001','active'),('a00000002','active'),('a00000003','active');
/*!40000 ALTER TABLE `rfid_device` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `toll_gate`
--

DROP TABLE IF EXISTS `toll_gate`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `toll_gate` (
  `id_toll_gate` varchar(50) NOT NULL,
  `id_expressway` varchar(50) NOT NULL,
  `gate_name` varchar(70) NOT NULL,
  `amount` decimal(10,2) NOT NULL,
  PRIMARY KEY (`id_toll_gate`),
  KEY `fk_toll_gate_expressway` (`id_expressway`),
  CONSTRAINT `fk_toll_gate_expressway` FOREIGN KEY (`id_expressway`) REFERENCES `expressway` (`id_expressway`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `toll_gate`
--

LOCK TABLES `toll_gate` WRITE;
/*!40000 ALTER TABLE `toll_gate` DISABLE KEYS */;
INSERT INTO `toll_gate` VALUES ('si00000001','ex0001','bangna',50.00),('si00000002','ex0001','rama_9',50.00),('si00000003','ex0001','prachachuen',50.00);
/*!40000 ALTER TABLE `toll_gate` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `toll_transaction`
--

DROP TABLE IF EXISTS `toll_transaction`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `toll_transaction` (
  `id_toll_transaction` int unsigned NOT NULL AUTO_INCREMENT,
  `serial_number` varchar(50) NOT NULL,
  `id_toll_gate` varchar(50) NOT NULL,
  `date/time` datetime NOT NULL,
  `amount` decimal(10,2) NOT NULL,
  PRIMARY KEY (`id_toll_transaction`),
  KEY `toll_transaction_relation_1` (`serial_number`),
  KEY `toll_transaction_relation_2` (`id_toll_gate`),
  CONSTRAINT `toll_transaction_relation_1` FOREIGN KEY (`serial_number`) REFERENCES `rfid_device` (`serial_number`),
  CONSTRAINT `toll_transaction_relation_2` FOREIGN KEY (`id_toll_gate`) REFERENCES `toll_gate` (`id_toll_gate`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `toll_transaction`
--

LOCK TABLES `toll_transaction` WRITE;
/*!40000 ALTER TABLE `toll_transaction` DISABLE KEYS */;
INSERT INTO `toll_transaction` VALUES (1,'a00000003','si00000003','2026-03-23 13:24:56',75.00),(2,'a00000002','si00000002','2026-03-22 16:34:14',62.50),(3,'a00000001','si00000001','2026-03-22 12:30:14',50.00);
/*!40000 ALTER TABLE `toll_transaction` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `user`
--

DROP TABLE IF EXISTS `user`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `user` (
  `id_citizen` varchar(20) NOT NULL,
  `first_name` varchar(50) NOT NULL,
  `last_name` varchar(50) NOT NULL,
  `tel` varchar(15) NOT NULL,
  `email` varchar(50) NOT NULL,
  `address` varchar(150) NOT NULL,
  PRIMARY KEY (`id_citizen`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `user`
--

LOCK TABLES `user` WRITE;
/*!40000 ALTER TABLE `user` DISABLE KEYS */;
INSERT INTO `user` VALUES ('1100401258855','กฤตพล','เสงี่ยมงาม','0838807628','krittapol20@gmail.com','75/9 หมู่5 ต.สนามคลี อ.เมือง จ.สุพรรณบุรี'),('1470203459182','นาริน','บุญมี','0918427365','narin365@hotmail.com','45 หมู่3 อ.เมืองสุพรรณบุรี');
/*!40000 ALTER TABLE `user` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `vehicle_type`
--

DROP TABLE IF EXISTS `vehicle_type`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `vehicle_type` (
  `id_vehicle_type` int NOT NULL AUTO_INCREMENT,
  `type_name` varchar(50) NOT NULL,
  `multiplier` decimal(10,2) NOT NULL,
  PRIMARY KEY (`id_vehicle_type`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `vehicle_type`
--

LOCK TABLES `vehicle_type` WRITE;
/*!40000 ALTER TABLE `vehicle_type` DISABLE KEYS */;
INSERT INTO `vehicle_type` VALUES (1,'passenger_4_wheel',1.00),(2,'truck_6_wheel',1.25),(3,'truck_8_wheel',1.50);
/*!40000 ALTER TABLE `vehicle_type` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `wallet`
--

DROP TABLE IF EXISTS `wallet`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `wallet` (
  `id_wallet` varchar(50) NOT NULL,
  `balance` decimal(10,2) NOT NULL,
  `id_citizen` varchar(20) NOT NULL,
  PRIMARY KEY (`id_wallet`),
  KEY `fk_wallet_user` (`id_citizen`),
  CONSTRAINT `fk_wallet_user` FOREIGN KEY (`id_citizen`) REFERENCES `user` (`id_citizen`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `wallet`
--

LOCK TABLES `wallet` WRITE;
/*!40000 ALTER TABLE `wallet` DISABLE KEYS */;
INSERT INTO `wallet` VALUES ('w0001',200.00,'1100401258855'),('w0002',300.00,'1470203459182'),('w0003',300.00,'1100401258855');
/*!40000 ALTER TABLE `wallet` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping routines for database 'rfid_db_final'
--
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-03-12 16:34:51
