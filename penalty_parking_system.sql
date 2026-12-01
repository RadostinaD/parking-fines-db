CREATE DATABASE  IF NOT EXISTS `penalty_parking_system` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;
USE `penalty_parking_system`;
-- MySQL dump 10.13  Distrib 8.0.41, for Win64 (x86_64)
--
-- Host: localhost    Database: penalty_parking_system
-- ------------------------------------------------------
-- Server version	8.0.41

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `employee_payments`
--

DROP TABLE IF EXISTS `employee_payments`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `employee_payments` (
  `id` int NOT NULL AUTO_INCREMENT,
  `employee_id` int NOT NULL,
  `month` tinyint DEFAULT NULL,
  `year` year DEFAULT NULL,
  `salary_amount` double DEFAULT NULL,
  `date_of_payment` datetime NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `employee_id` (`employee_id`,`month`,`year`),
  CONSTRAINT `employee_payments_ibfk_1` FOREIGN KEY (`employee_id`) REFERENCES `employees` (`id`),
  CONSTRAINT `salaryCantBeNegative` CHECK ((`salary_amount` >= 0))
) ENGINE=InnoDB AUTO_INCREMENT=33 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `employee_payments`
--

LOCK TABLES `employee_payments` WRITE;
/*!40000 ALTER TABLE `employee_payments` DISABLE KEYS */;
INSERT INTO `employee_payments` VALUES (1,1,3,2025,1500,'2025-03-31 10:00:00'),(2,2,3,2025,1400,'2025-03-31 11:00:00'),(3,3,3,2025,1600,'2025-03-31 12:00:00'),(4,4,3,2025,1450,'2025-03-31 13:00:00'),(5,5,3,2025,1300,'2025-03-31 14:00:00'),(6,6,3,2025,1350,'2025-03-31 15:00:00'),(7,7,3,2025,1550,'2025-03-31 16:00:00'),(8,8,3,2025,1480,'2025-03-31 17:00:00'),(9,9,3,2025,1520,'2025-03-31 18:00:00'),(10,10,3,2025,1410,'2025-03-31 19:00:00'),(11,11,3,2025,1630,'2025-03-31 20:00:00'),(12,12,3,2025,1470,'2025-03-31 21:00:00'),(13,13,3,2025,1310,'2025-03-31 22:00:00'),(14,14,3,2025,1370,'2025-03-31 23:00:00'),(15,15,3,2025,1570,'2025-03-31 08:00:00'),(16,16,3,2025,1490,'2025-03-31 09:00:00'),(17,1,4,2025,1550,'2025-04-30 10:00:00'),(18,2,4,2025,1420,'2025-04-30 11:00:00'),(19,3,4,2025,1650,'2025-04-30 12:00:00'),(20,4,4,2025,1500,'2025-04-30 13:00:00'),(21,5,4,2025,1320,'2025-04-30 14:00:00'),(22,6,4,2025,1380,'2025-04-30 15:00:00'),(23,7,4,2025,1580,'2025-04-30 16:00:00'),(24,8,4,2025,1490,'2025-04-30 17:00:00'),(25,9,4,2025,1530,'2025-04-30 18:00:00'),(26,10,4,2025,1430,'2025-04-30 19:00:00'),(27,11,4,2025,1660,'2025-04-30 20:00:00'),(28,12,4,2025,1490,'2025-04-30 21:00:00'),(29,13,4,2025,1330,'2025-04-30 22:00:00'),(30,14,4,2025,1390,'2025-04-30 23:00:00'),(31,15,4,2025,1580,'2025-04-30 08:00:00'),(32,16,4,2025,1500,'2025-04-30 09:00:00');
/*!40000 ALTER TABLE `employee_payments` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `after_payment_delete` AFTER DELETE ON `employee_payments` FOR EACH ROW BEGIN
  INSERT INTO employee_payments_log (
    operation,
    old_employee_id,
    old_month,
    old_year,
    old_salary_amount,
    old_date_of_payment,
    date_of_log
  )
  VALUES (
    'DELETE',
    OLD.employee_id,
    OLD.month,
    OLD.year,
    OLD.salary_amount,
    OLD.date_of_payment,
    NOW()
  );
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `employee_payments_log`
--

DROP TABLE IF EXISTS `employee_payments_log`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `employee_payments_log` (
  `id` int NOT NULL AUTO_INCREMENT,
  `operation` enum('INSERT','UPDATE','DELETE') NOT NULL,
  `old_employee_id` int DEFAULT NULL,
  `new_employee_id` int DEFAULT NULL,
  `old_month` tinyint DEFAULT NULL,
  `new_month` tinyint DEFAULT NULL,
  `old_year` year DEFAULT NULL,
  `new_year` year DEFAULT NULL,
  `old_salary_amount` double DEFAULT NULL,
  `new_salary_amount` double DEFAULT NULL,
  `old_date_of_payment` datetime DEFAULT NULL,
  `new_date_of_payment` datetime DEFAULT NULL,
  `date_of_log` datetime DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `employee_payments_log`
--

LOCK TABLES `employee_payments_log` WRITE;
/*!40000 ALTER TABLE `employee_payments_log` DISABLE KEYS */;
/*!40000 ALTER TABLE `employee_payments_log` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `employee_team_log`
--

DROP TABLE IF EXISTS `employee_team_log`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `employee_team_log` (
  `id` int NOT NULL AUTO_INCREMENT,
  `employee_id` int DEFAULT NULL,
  `old_team_id` int DEFAULT NULL,
  `new_team_id` int DEFAULT NULL,
  `date_of_change` datetime DEFAULT CURRENT_TIMESTAMP,
  `operation` enum('INSERT','UPDATE','DELETE') NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `employee_team_log`
--

LOCK TABLES `employee_team_log` WRITE;
/*!40000 ALTER TABLE `employee_team_log` DISABLE KEYS */;
/*!40000 ALTER TABLE `employee_team_log` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `employees`
--

DROP TABLE IF EXISTS `employees`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `employees` (
  `id` int NOT NULL AUTO_INCREMENT,
  `employee_name` varchar(255) NOT NULL,
  `egn` varchar(10) NOT NULL,
  `position` varchar(50) DEFAULT NULL,
  `phone` varchar(20) DEFAULT NULL,
  `team_id` int DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `egn` (`egn`),
  KEY `team_id` (`team_id`),
  CONSTRAINT `employees_ibfk_1` FOREIGN KEY (`team_id`) REFERENCES `teams` (`id`),
  CONSTRAINT `employee_EGN` CHECK ((char_length(`egn`) = 10))
) ENGINE=InnoDB AUTO_INCREMENT=17 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `employees`
--

LOCK TABLES `employees` WRITE;
/*!40000 ALTER TABLE `employees` DISABLE KEYS */;
INSERT INTO `employees` VALUES (1,'Ivan Petrov','1234999891','Parking Inspector','0888123456',1),(2,'Ivana Georgieva','8744567891','Tow Truck Driver','0888654321',2),(3,'Marko Dimitrov','1234567604','Parking Supervisor','0899112233',1),(4,'Emiliya Ivanova','1930567891','Parking Officer','0888987654',3),(5,'Mihail Stoyanov','1234502291','Tow Truck Driver','0899223344',2),(6,'Olga Petrova','0454567891','Parking Inspector','0877445566',4),(7,'Lyubomir Alexandrov','9874567891','Tow Truck Driver','0888776899',3),(8,'Sofia Vasileva','7764567891','Parking Supervisor','0899334455',4),(9,'Dimitar Nikolov','1234234567','Parking Officer','0887776543',1),(10,'Petya Todorova','9871234567','Tow Truck Driver','0899887766',2),(11,'Alexandra Koleva','1234897654','Parking Inspector','0876654321',1),(12,'Georgi Ivanov','8796543123','Parking Officer','0887765432',3),(13,'Stefan Rusev','1245789654','Parking Supervisor','0897778888',4),(14,'Vera Dimitrova','1354789632','Parking Officer','0896554333',2),(15,'Nikolay Pavlov','4789651234','Tow Truck Driver','0874556677',1),(16,'Tsvetomira Zaharova','5698732145','Parking Supervisor','0885432167',4);
/*!40000 ALTER TABLE `employees` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `fines`
--

DROP TABLE IF EXISTS `fines`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `fines` (
  `id` int NOT NULL AUTO_INCREMENT,
  `vehicle_id` int NOT NULL,
  `violation_id` int NOT NULL,
  `employee_id` int NOT NULL,
  `location_id` int NOT NULL,
  `time_stamp` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `duration_hours` int DEFAULT NULL,
  `fine_amount` decimal(10,2) DEFAULT NULL,
  `paid` tinyint(1) DEFAULT '0',
  `payment_date` datetime DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `vehicle_id` (`vehicle_id`),
  KEY `violation_id` (`violation_id`),
  KEY `employee_id` (`employee_id`),
  KEY `location_id` (`location_id`),
  CONSTRAINT `fines_ibfk_1` FOREIGN KEY (`vehicle_id`) REFERENCES `vehicles` (`id`),
  CONSTRAINT `fines_ibfk_2` FOREIGN KEY (`violation_id`) REFERENCES `violations` (`id`),
  CONSTRAINT `fines_ibfk_3` FOREIGN KEY (`employee_id`) REFERENCES `employees` (`id`),
  CONSTRAINT `fines_ibfk_4` FOREIGN KEY (`location_id`) REFERENCES `parking_locations` (`id`),
  CONSTRAINT `fines_chk_1` CHECK ((`duration_hours` >= 0)),
  CONSTRAINT `fines_chk_2` CHECK ((`fine_amount` >= 0))
) ENGINE=InnoDB AUTO_INCREMENT=22 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `fines`
--

LOCK TABLES `fines` WRITE;
/*!40000 ALTER TABLE `fines` DISABLE KEYS */;
INSERT INTO `fines` VALUES (1,1,1,1,1,'2025-03-15 10:00:00',2,30.00,0,NULL),(2,2,2,2,2,'2025-02-01 09:30:00',4,150.00,0,NULL),(3,3,3,3,3,'2025-04-10 14:00:00',1,50.00,1,'2025-04-10 14:00:00'),(4,4,4,4,4,'2025-03-20 11:00:00',3,40.00,0,NULL),(5,5,5,5,5,'2025-04-15 10:30:00',2,25.00,1,'2025-04-15 10:30:00'),(6,6,6,6,6,'2025-03-28 08:45:00',5,70.00,0,NULL),(7,7,7,1,7,'2025-04-01 13:00:00',1,20.00,0,NULL),(8,8,8,2,8,'2025-02-20 16:15:00',2,60.00,0,NULL),(9,9,1,3,1,'2025-03-05 09:00:00',3,30.00,1,'2025-03-05 09:00:00'),(10,10,2,4,2,'2025-01-25 12:45:00',4,150.00,0,NULL),(11,11,3,5,3,'2025-03-18 11:30:00',1,50.00,0,NULL),(12,12,4,6,4,'2025-04-12 14:20:00',2,40.00,1,'2025-04-12 14:20:00'),(13,1,5,7,1,'2025-03-25 08:20:00',3,45.00,0,NULL),(14,2,6,8,2,'2025-04-02 10:45:00',2,55.00,0,NULL),(15,3,7,9,3,'2025-03-30 12:15:00',4,65.00,0,NULL),(16,4,8,10,4,'2025-03-28 09:50:00',1,35.00,0,NULL),(17,5,1,11,5,'2025-04-05 13:00:00',2,30.00,1,'2025-04-05 13:00:00'),(18,6,2,12,6,'2025-02-18 11:40:00',5,75.00,0,NULL),(19,7,3,1,7,'2025-04-08 15:00:00',2,50.00,1,'2025-04-08 15:00:00'),(20,8,4,2,8,'2025-04-09 12:30:00',4,45.00,0,NULL),(21,9,5,3,1,'2025-04-10 10:10:00',1,35.00,0,NULL);
/*!40000 ALTER TABLE `fines` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `owners`
--

DROP TABLE IF EXISTS `owners`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `owners` (
  `id` int NOT NULL AUTO_INCREMENT,
  `owner_name` varchar(255) NOT NULL,
  `egn` varchar(10) NOT NULL,
  `phone` varchar(20) DEFAULT NULL,
  `address` varchar(255) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `egn` (`egn`),
  UNIQUE KEY `phone` (`phone`),
  CONSTRAINT `EGN` CHECK ((char_length(`egn`) = 10))
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `owners`
--

LOCK TABLES `owners` WRITE;
/*!40000 ALTER TABLE `owners` DISABLE KEYS */;
INSERT INTO `owners` VALUES (1,'Georgi Georgiev','9102034567','0888123456','Sofia, zh.k. Lyulin 2'),(2,'Maria Ivanova','9204156789','0889345678','Sofia, zh.k. Mladost 1'),(3,'Aleksandar Petrov','8906172345','0899123789','Sofia, kv. Lozenets'),(4,'Ivelina Stoyanova','9508239876','0878456123','Sofia, zh.k. Druzhba 2'),(5,'Dimitar Kostov','8801098765','0887234890','Sofia, zh.k. Nadezhda 3'),(6,'Nikoleta Yordanova','9303013456','0899988776','Sofia, kv. Geo Milev'),(7,'Stefan Dimitrov','8607176543','0878674556','Sofia, kv. Oborishte'),(8,'Yana Koleva','9405052341','0895567890','Plovdiv, ul. Kapitan Raycho 5'),(9,'Kristiyan Vasilev','8709117890','0888432123','Sofia, kv. Boyana'),(10,'Simona Aleksieva','9006281234','0877123456','Varna, kv. Asparuhovo');
/*!40000 ALTER TABLE `owners` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `parking_locations`
--

DROP TABLE IF EXISTS `parking_locations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `parking_locations` (
  `id` int NOT NULL AUTO_INCREMENT,
  `address` text NOT NULL,
  `capacity` int DEFAULT NULL,
  PRIMARY KEY (`id`),
  CONSTRAINT `parking_locations_chk_1` CHECK ((`capacity` >= 0))
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `parking_locations`
--

LOCK TABLES `parking_locations` WRITE;
/*!40000 ALTER TABLE `parking_locations` DISABLE KEYS */;
INSERT INTO `parking_locations` VALUES (1,'10 Geo Milev Street, Sofia',65),(2,'102 Vasil Levski Blvd, Sofia',40),(3,'5 Tsar Simeon Street, Sofia',30),(4,'12 Todor Kableshkov Street, Sofia',35),(5,'24 Cherni Vrah Blvd, Sofia',58),(6,'8 Montevideo Street, Sofia',25),(7,'20 Patriarch Evtimiy Blvd, Sofia',70),(8,'10 Slivnitsa Blvd, Sofia',20);
/*!40000 ALTER TABLE `parking_locations` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `teams`
--

DROP TABLE IF EXISTS `teams`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `teams` (
  `id` int NOT NULL AUTO_INCREMENT,
  `team_name` varchar(100) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `team_name` (`team_name`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `teams`
--

LOCK TABLES `teams` WRITE;
/*!40000 ALTER TABLE `teams` DISABLE KEYS */;
INSERT INTO `teams` VALUES (3,'Lulin team'),(1,'Mladost team'),(4,'Nightshift team'),(2,'Okolovrusten team');
/*!40000 ALTER TABLE `teams` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `vehicle_violations`
--

DROP TABLE IF EXISTS `vehicle_violations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `vehicle_violations` (
  `vehicle_id` int NOT NULL,
  `violation_id` int NOT NULL,
  `violation_date` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`vehicle_id`,`violation_id`,`violation_date`),
  KEY `violation_id` (`violation_id`),
  CONSTRAINT `vehicle_violations_ibfk_1` FOREIGN KEY (`vehicle_id`) REFERENCES `vehicles` (`id`),
  CONSTRAINT `vehicle_violations_ibfk_2` FOREIGN KEY (`violation_id`) REFERENCES `violations` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `vehicle_violations`
--

LOCK TABLES `vehicle_violations` WRITE;
/*!40000 ALTER TABLE `vehicle_violations` DISABLE KEYS */;
INSERT INTO `vehicle_violations` VALUES (1,1,'2025-04-01 10:00:00'),(7,1,'2025-04-07 10:20:00'),(2,2,'2025-04-02 15:30:00'),(8,2,'2025-04-08 13:50:00'),(1,3,'2025-04-05 11:15:00'),(9,3,'2025-04-09 09:00:00'),(3,4,'2025-04-03 09:20:00'),(9,4,'2025-04-10 17:30:00'),(3,5,'2025-04-07 14:45:00'),(10,5,'2025-04-11 11:05:00'),(4,6,'2025-04-04 12:10:00'),(11,6,'2025-04-12 14:25:00'),(5,7,'2025-04-05 16:00:00'),(12,7,'2025-04-13 16:40:00'),(6,8,'2025-04-06 08:30:00');
/*!40000 ALTER TABLE `vehicle_violations` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `vehicles`
--

DROP TABLE IF EXISTS `vehicles`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `vehicles` (
  `id` int NOT NULL AUTO_INCREMENT,
  `reg_num` varchar(20) NOT NULL,
  `brand` varchar(50) DEFAULT NULL,
  `model` varchar(50) DEFAULT NULL,
  `owner_id` int DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `reg_num` (`reg_num`),
  KEY `owner_id` (`owner_id`),
  CONSTRAINT `vehicles_ibfk_1` FOREIGN KEY (`owner_id`) REFERENCES `owners` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `vehicles`
--

LOCK TABLES `vehicles` WRITE;
/*!40000 ALTER TABLE `vehicles` DISABLE KEYS */;
INSERT INTO `vehicles` VALUES (1,'CB1234AB','Toyota','Corolla',1),(2,'CA5678PK','BMW','320i',2),(3,'PB3456TX','Volkswagen','Golf',3),(4,'PB7890TX','Volkswagen','Passat',3),(5,'CT7890MH','Audi','A4',4),(6,'B1234XX','Peugeot','308',5),(7,'TX1111TT','Renault','Clio',6),(8,'CB9999KM','Mercedes-Benz','C200',7),(9,'CB7777BB','Skoda','Octavia',8),(10,'A9999BB','Ford','Focus',9),(11,'A8888BB','Ford','Fiesta',9),(12,'B8888XX','Hyundai','i30',10);
/*!40000 ALTER TABLE `vehicles` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `violations`
--

DROP TABLE IF EXISTS `violations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `violations` (
  `id` int NOT NULL AUTO_INCREMENT,
  `violation_type` varchar(100) NOT NULL,
  `violation_description` text,
  `default_fine` decimal(10,2) NOT NULL,
  PRIMARY KEY (`id`),
  CONSTRAINT `violations_chk_1` CHECK ((`default_fine` >= 0))
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `violations`
--

LOCK TABLES `violations` WRITE;
/*!40000 ALTER TABLE `violations` DISABLE KEYS */;
INSERT INTO `violations` VALUES (1,'Illegal Parking','The vehicle is parked in a restricted or unauthorized area.',30.00),(2,'Parking in Disabled Spot without Permit','The vehicle is using a space reserved for disabled individuals without proper authorization.',150.00),(3,'Parking on Pedestrian Crossing','The vehicle blocks a pedestrian crossing, endangering foot traffic.',50.00),(4,'Parking on Sidewalk','The vehicle is obstructing the sidewalk, limiting pedestrian access.',40.00),(5,'No Payment in Blue Zone','The vehicle was left in a paid parking zone without a valid ticket.',25.00),(6,'Expired Parking Time','The vehicle exceeded the paid parking time in a regulated zone.',20.00),(7,'Stopping at Bus Stop','The vehicle stopped in an area designated for public transport.',70.00),(8,'Blocking Access or Exit','The vehicle is obstructing access to garages, buildings, or emergency exits.',60.00);
/*!40000 ALTER TABLE `violations` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping routines for database 'penalty_parking_system'
--
/*!50003 DROP PROCEDURE IF EXISTS `fines_reminders` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `fines_reminders`(IN min_days_delay INT)
BEGIN
  DECLARE done INT DEFAULT 0;
  DECLARE cur_fine_id INT;
  DECLARE cur_vehicle_id INT;
  DECLARE cur_owner_id INT;
  DECLARE cur_fine_amount DECIMAL(10,2);
  DECLARE cur_time_stamp DATETIME;
  DECLARE cur_owner_name VARCHAR(255);
  DECLARE cur_owner_phone VARCHAR(20);
  DECLARE cur_days_count INT DEFAULT 0;

  DECLARE unpaid_sum DECIMAL(10,2) DEFAULT 0.00;

  DECLARE fine_cursor CURSOR FOR
    SELECT fines.id, fines.vehicle_id, vehicles.owner_id, 
    fines.fine_amount, fines.time_stamp, owners.owner_name, 
    owners.phone
    FROM fines
    JOIN vehicles ON fines.vehicle_id = vehicles.id
    JOIN owners ON vehicles.owner_id = owners.id
    WHERE fines.paid = FALSE
	AND fines.time_stamp < DATE_SUB(NOW(), INTERVAL min_days_delay DAY)
    ORDER BY fines.time_stamp;

  DECLARE CONTINUE HANDLER FOR NOT FOUND SET done = 1;

  CREATE TEMPORARY TABLE IF NOT EXISTS temp_fine_reminders (
    reminder_id INT AUTO_INCREMENT PRIMARY KEY,
    owner_id INT NOT NULL,
    owner_name VARCHAR(255) NOT NULL,
    owner_phone VARCHAR(20),
    reminder_date DATETIME DEFAULT NOW(),
    time_stamp DATETIME,
    total_amount DECIMAL(10,2),
    days_count INT DEFAULT NULL

  ) ENGINE=MEMORY;

  START TRANSACTION;
  OPEN fine_cursor;
  
  fine_loop: LOOP
    FETCH fine_cursor INTO cur_fine_id, cur_vehicle_id,
    cur_owner_id, cur_fine_amount, cur_time_stamp, 
    cur_owner_name, cur_owner_phone;
    IF done THEN
      LEAVE fine_loop;
    END IF;

    SET unpaid_sum = unpaid_sum + cur_fine_amount;
    SET cur_days_count = DATEDIFF(NOW(), cur_time_stamp);

    INSERT INTO temp_fine_reminders (
      owner_id, owner_name, owner_phone, time_stamp, total_amount, days_count
    ) VALUES (
      cur_owner_id, cur_owner_name, cur_owner_phone, cur_time_stamp, unpaid_sum, cur_days_count
    );

  END LOOP;
  CLOSE fine_cursor;
  SELECT * FROM temp_fine_reminders;
  COMMIT;
  DROP TEMPORARY TABLE IF EXISTS temp_fine_reminders;

END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-12-01 18:23:42
