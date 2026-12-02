CREATE DATABASE  IF NOT EXISTS `luxora` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;
USE `luxora`;
-- MySQL dump 10.13  Distrib 8.0.46, for Win64 (x86_64)
--
-- Host: localhost    Database: luxora
-- ------------------------------------------------------
-- Server version	8.0.46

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
-- Table structure for table `booking_customizations`
--

DROP TABLE IF EXISTS `booking_customizations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `booking_customizations` (
  `booking_id` int NOT NULL,
  `option_id` int NOT NULL,
  `price` decimal(10,2) DEFAULT NULL,
  PRIMARY KEY (`booking_id`,`option_id`),
  KEY `option_id` (`option_id`),
  CONSTRAINT `booking_customizations_ibfk_1` FOREIGN KEY (`booking_id`) REFERENCES `bookings` (`id`) ON DELETE CASCADE,
  CONSTRAINT `booking_customizations_ibfk_2` FOREIGN KEY (`option_id`) REFERENCES `occasion_options` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `booking_customizations`
--

LOCK TABLES `booking_customizations` WRITE;
/*!40000 ALTER TABLE `booking_customizations` DISABLE KEYS */;
/*!40000 ALTER TABLE `booking_customizations` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `booking_services`
--

DROP TABLE IF EXISTS `booking_services`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `booking_services` (
  `booking_id` int NOT NULL,
  `service_id` int NOT NULL,
  `price` decimal(10,2) DEFAULT NULL,
  PRIMARY KEY (`booking_id`,`service_id`),
  KEY `service_id` (`service_id`),
  CONSTRAINT `booking_services_ibfk_1` FOREIGN KEY (`booking_id`) REFERENCES `bookings` (`id`) ON DELETE CASCADE,
  CONSTRAINT `booking_services_ibfk_2` FOREIGN KEY (`service_id`) REFERENCES `services` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `booking_services`
--

LOCK TABLES `booking_services` WRITE;
/*!40000 ALTER TABLE `booking_services` DISABLE KEYS */;
/*!40000 ALTER TABLE `booking_services` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `bookings`
--

DROP TABLE IF EXISTS `bookings`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `bookings` (
  `id` int NOT NULL AUTO_INCREMENT,
  `ref` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `user_id` int NOT NULL,
  `car_id` int NOT NULL,
  `city_id` int NOT NULL,
  `start_date` date NOT NULL,
  `end_date` date NOT NULL,
  `pickup_time` time DEFAULT NULL,
  `return_time` time DEFAULT NULL,
  `days` int DEFAULT NULL,
  `rental_subtotal` decimal(10,2) DEFAULT NULL,
  `extras_total` decimal(10,2) DEFAULT '0.00',
  `discount` decimal(10,2) DEFAULT '0.00',
  `vat` decimal(10,2) DEFAULT '0.00',
  `total` decimal(10,2) DEFAULT NULL,
  `package_id` int DEFAULT NULL,
  `custom_message` varchar(300) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `promo_code` varchar(30) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `notes` text COLLATE utf8mb4_unicode_ci,
  `status` enum('pending','confirmed','rejected','cancelled','completed') COLLATE utf8mb4_unicode_ci DEFAULT 'pending',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `ref` (`ref`),
  KEY `user_id` (`user_id`),
  KEY `package_id` (`package_id`),
  KEY `car_id` (`car_id`,`start_date`,`end_date`,`status`),
  CONSTRAINT `bookings_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`),
  CONSTRAINT `bookings_ibfk_2` FOREIGN KEY (`car_id`) REFERENCES `cars` (`id`),
  CONSTRAINT `bookings_ibfk_3` FOREIGN KEY (`package_id`) REFERENCES `occasion_packages` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `bookings`
--

LOCK TABLES `bookings` WRITE;
/*!40000 ALTER TABLE `bookings` DISABLE KEYS */;
INSERT INTO `bookings` VALUES (2,'LXDEMO1',2,1,1,'2026-09-01','2026-09-03',NULL,NULL,3,3300.00,0.00,0.00,0.00,3795.00,NULL,NULL,NULL,NULL,'completed','2026-12-02 05:14:38');
/*!40000 ALTER TABLE `bookings` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `brands`
--

DROP TABLE IF EXISTS `brands`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `brands` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(60) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `country_id` int DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `name` (`name`),
  KEY `country_id` (`country_id`),
  CONSTRAINT `brands_ibfk_1` FOREIGN KEY (`country_id`) REFERENCES `countries` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=12 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `brands`
--

LOCK TABLES `brands` WRITE;
/*!40000 ALTER TABLE `brands` DISABLE KEYS */;
INSERT INTO `brands` VALUES (1,'Audi',1),(2,'Mercedes-Benz',1),(3,'BMW',1),(4,'Porsche',1),(5,'Rolls-Royce',2),(6,'Bentley',2),(7,'Ferrari',3),(8,'Lamborghini',3),(9,'Cadillac',4),(10,'Chevrolet',4),(11,'McLaren',2);
/*!40000 ALTER TABLE `brands` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `car_blocks`
--

DROP TABLE IF EXISTS `car_blocks`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `car_blocks` (
  `id` int NOT NULL AUTO_INCREMENT,
  `car_id` int NOT NULL,
  `start_date` date NOT NULL,
  `end_date` date NOT NULL,
  `type` enum('blocked','maintenance') COLLATE utf8mb4_unicode_ci DEFAULT 'blocked',
  `note` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `car_id` (`car_id`,`start_date`,`end_date`),
  CONSTRAINT `car_blocks_ibfk_1` FOREIGN KEY (`car_id`) REFERENCES `cars` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `car_blocks`
--

LOCK TABLES `car_blocks` WRITE;
/*!40000 ALTER TABLE `car_blocks` DISABLE KEYS */;
/*!40000 ALTER TABLE `car_blocks` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `car_images`
--

DROP TABLE IF EXISTS `car_images`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `car_images` (
  `id` int NOT NULL AUTO_INCREMENT,
  `car_id` int NOT NULL,
  `url` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `kind` enum('exterior','interior','detail') COLLATE utf8mb4_unicode_ci DEFAULT 'exterior',
  `sort_order` int DEFAULT '0',
  PRIMARY KEY (`id`),
  KEY `car_id` (`car_id`),
  CONSTRAINT `car_images_ibfk_1` FOREIGN KEY (`car_id`) REFERENCES `cars` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `car_images`
--

LOCK TABLES `car_images` WRITE;
/*!40000 ALTER TABLE `car_images` DISABLE KEYS */;
INSERT INTO `car_images` VALUES (4,1,'/uploads/1796190016925-hz8knd.jpg','exterior',1),(5,13,'/uploads/1796190513761-xxtnkm.jpg','exterior',1),(6,14,'/uploads/1796190736063-r5xuf4.jpg','exterior',1),(7,15,'/uploads/1796190746015-tadtf8.jpg','exterior',1);
/*!40000 ALTER TABLE `car_images` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `cars`
--

DROP TABLE IF EXISTS `cars`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cars` (
  `id` int NOT NULL AUTO_INCREMENT,
  `brand_id` int NOT NULL,
  `category_id` int NOT NULL,
  `city_id` int NOT NULL,
  `model` varchar(80) COLLATE utf8mb4_unicode_ci NOT NULL,
  `year` smallint DEFAULT NULL,
  `color` varchar(30) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `mileage` int DEFAULT NULL,
  `transmission` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `fuel` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `engine` varchar(40) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `horsepower` int DEFAULT NULL,
  `seats` tinyint DEFAULT NULL,
  `doors` tinyint DEFAULT NULL,
  `daily_price` decimal(10,2) NOT NULL,
  `weekly_price` decimal(10,2) DEFAULT NULL,
  `monthly_price` decimal(10,2) DEFAULT NULL,
  `desc_en` text COLLATE utf8mb4_unicode_ci,
  `desc_ar` text COLLATE utf8mb4_unicode_ci,
  `features` json DEFAULT NULL,
  `status` enum('available','unavailable','maintenance') COLLATE utf8mb4_unicode_ci DEFAULT 'available',
  `popularity` int DEFAULT '0',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `city_id` (`city_id`),
  KEY `brand_id` (`brand_id`),
  KEY `category_id` (`category_id`),
  KEY `daily_price` (`daily_price`),
  CONSTRAINT `cars_ibfk_1` FOREIGN KEY (`brand_id`) REFERENCES `brands` (`id`),
  CONSTRAINT `cars_ibfk_2` FOREIGN KEY (`category_id`) REFERENCES `categories` (`id`),
  CONSTRAINT `cars_ibfk_3` FOREIGN KEY (`city_id`) REFERENCES `cities` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=53 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cars`
--

LOCK TABLES `cars` WRITE;
/*!40000 ALTER TABLE `cars` DISABLE KEYS */;
INSERT INTO `cars` VALUES (1,1,1,1,'A8 L',2024,'Black',22000,'Automatic','Petrol',NULL,335,5,4,1100.00,6820.00,24200.00,'A8 L — demo vehicle (fictional sample data).','A8 L — سيارة تجريبية (بيانات وهمية).','[\"Leather seats\", \"Panoramic roof\", \"Premium sound system\", \"Adaptive cruise control\", \"Ambient lighting\", \"Wireless charging\", \"Apple CarPlay\", \"Android Auto\", \"Parking sensors\", \"360-degree camera\", \"Heated seats\"]','available',100,'2026-12-02 05:14:37'),(13,2,1,5,'S-Class',2025,'Black',8000,'Automatic','Petrol',NULL,429,5,4,1600.00,9920.00,35200.00,'S-Class — demo vehicle (fictional sample data).','S-Class — سيارة تجريبية (بيانات وهمية).','[\"Leather seats\", \"Panoramic roof\", \"Premium sound system\", \"Adaptive cruise control\", \"Ambient lighting\", \"Wireless charging\", \"Apple CarPlay\", \"Android Auto\", \"Parking sensors\", \"360-degree camera\", \"Heated seats\"]','available',88,'2026-12-02 05:14:37'),(14,2,7,6,'Maybach S-Class',2025,'Black',5000,'Automatic','Petrol',NULL,496,4,4,3200.00,19840.00,70400.00,'Maybach S-Class — demo vehicle (fictional sample data).','Maybach S-Class — سيارة تجريبية (بيانات وهمية).','[\"Leather seats\", \"Panoramic roof\", \"Premium sound system\", \"Adaptive cruise control\", \"Ambient lighting\", \"Wireless charging\", \"Apple CarPlay\", \"Android Auto\", \"Parking sensors\", \"360-degree camera\", \"Heated seats\"]','available',87,'2026-12-02 05:14:37'),(15,2,2,7,'G-Class',2024,'Black',14000,'Automatic','Petrol',NULL,577,5,4,2600.00,16120.00,57200.00,'G-Class — demo vehicle (fictional sample data).','G-Class — سيارة تجريبية (بيانات وهمية).','[\"Leather seats\", \"Panoramic roof\", \"Premium sound system\", \"Adaptive cruise control\", \"Ambient lighting\", \"Wireless charging\", \"Apple CarPlay\", \"Android Auto\", \"Parking sensors\", \"360-degree camera\", \"Heated seats\"]','available',86,'2026-12-02 05:14:37'),(18,2,5,2,'AMG GT',2024,'Black',9000,'Automatic','Petrol',NULL,577,2,2,2800.00,17360.00,61600.00,'AMG GT — demo vehicle (fictional sample data).','AMG GT — سيارة تجريبية (بيانات وهمية).','[\"Leather seats\", \"Panoramic roof\", \"Premium sound system\", \"Adaptive cruise control\", \"Ambient lighting\", \"Wireless charging\", \"Apple CarPlay\", \"Android Auto\", \"Parking sensors\", \"360-degree camera\", \"Heated seats\"]','available',83,'2026-12-02 05:14:37'),(19,2,6,3,'SL',2024,'Black',7000,'Automatic','Petrol',NULL,469,4,4,2300.00,14260.00,50600.00,'SL — demo vehicle (fictional sample data).','SL — سيارة تجريبية (بيانات وهمية).','[\"Leather seats\", \"Panoramic roof\", \"Premium sound system\", \"Adaptive cruise control\", \"Ambient lighting\", \"Wireless charging\", \"Apple CarPlay\", \"Android Auto\", \"Parking sensors\", \"360-degree camera\", \"Heated seats\"]','available',82,'2026-12-02 05:14:37'),(22,3,1,6,'M5',2025,'Black',6000,'Automatic','Petrol',NULL,717,5,4,1700.00,10540.00,37400.00,'M5 — demo vehicle (fictional sample data).','M5 — سيارة تجريبية (بيانات وهمية).','[\"Leather seats\", \"Panoramic roof\", \"Premium sound system\", \"Adaptive cruise control\", \"Ambient lighting\", \"Wireless charging\", \"Apple CarPlay\", \"Android Auto\", \"Parking sensors\", \"360-degree camera\", \"Heated seats\"]','available',79,'2026-12-02 05:14:37'),(23,3,2,7,'X7',2024,'Black',14000,'Automatic','Petrol',NULL,523,7,4,1400.00,8680.00,30800.00,'X7 — demo vehicle (fictional sample data).','X7 — سيارة تجريبية (بيانات وهمية).','[\"Leather seats\", \"Panoramic roof\", \"Premium sound system\", \"Adaptive cruise control\", \"Ambient lighting\", \"Wireless charging\", \"Apple CarPlay\", \"Android Auto\", \"Parking sensors\", \"360-degree camera\", \"Heated seats\"]','available',78,'2026-12-02 05:14:37'),(29,4,3,5,'911 Turbo',2024,'Black',11000,'Automatic','Petrol',NULL,640,4,4,2400.00,14880.00,52800.00,'911 Turbo — demo vehicle (fictional sample data).','911 Turbo — سيارة تجريبية (بيانات وهمية).','[\"Leather seats\", \"Panoramic roof\", \"Premium sound system\", \"Adaptive cruise control\", \"Ambient lighting\", \"Wireless charging\", \"Apple CarPlay\", \"Android Auto\", \"Parking sensors\", \"360-degree camera\", \"Heated seats\"]','available',72,'2026-12-02 05:14:37'),(34,5,1,2,'Ghost',2024,'Black',7000,'Automatic','Petrol',NULL,563,5,4,4000.00,24800.00,88000.00,'Ghost — demo vehicle (fictional sample data).','Ghost — سيارة تجريبية (بيانات وهمية).','[\"Leather seats\", \"Panoramic roof\", \"Premium sound system\", \"Adaptive cruise control\", \"Ambient lighting\", \"Wireless charging\", \"Apple CarPlay\", \"Android Auto\", \"Parking sensors\", \"360-degree camera\", \"Heated seats\"]','available',67,'2026-12-02 05:14:37'),(36,5,2,4,'Cullinan',2024,'Black',6000,'Automatic','Petrol',NULL,563,5,4,4200.00,26040.00,92400.00,'Cullinan — demo vehicle (fictional sample data).','Cullinan — سيارة تجريبية (بيانات وهمية).','[\"Leather seats\", \"Panoramic roof\", \"Premium sound system\", \"Adaptive cruise control\", \"Ambient lighting\", \"Wireless charging\", \"Apple CarPlay\", \"Android Auto\", \"Parking sensors\", \"360-degree camera\", \"Heated seats\"]','available',65,'2026-12-02 05:14:37'),(37,6,5,5,'Continental GT',2024,'Black',7000,'Automatic','Petrol',NULL,650,4,4,3500.00,21700.00,77000.00,'Continental GT — demo vehicle (fictional sample data).','Continental GT — سيارة تجريبية (بيانات وهمية).','[\"Leather seats\", \"Panoramic roof\", \"Premium sound system\", \"Adaptive cruise control\", \"Ambient lighting\", \"Wireless charging\", \"Apple CarPlay\", \"Android Auto\", \"Parking sensors\", \"360-degree camera\", \"Heated seats\"]','available',64,'2026-12-02 05:14:37'),(40,7,4,8,'296 GTB',2024,'Black',5000,'Automatic','Petrol',NULL,818,2,2,4800.00,29760.00,105600.00,'296 GTB — demo vehicle (fictional sample data).','296 GTB — سيارة تجريبية (بيانات وهمية).','[\"Leather seats\", \"Panoramic roof\", \"Premium sound system\", \"Adaptive cruise control\", \"Ambient lighting\", \"Wireless charging\", \"Apple CarPlay\", \"Android Auto\", \"Parking sensors\", \"360-degree camera\", \"Heated seats\"]','available',61,'2026-12-02 05:14:37'),(43,8,4,3,'Huracán',2023,'Black',9500,'Automatic','Petrol',NULL,631,2,2,4500.00,27900.00,99000.00,'Huracán — demo vehicle (fictional sample data).','Huracán — سيارة تجريبية (بيانات وهمية).','[\"Leather seats\", \"Panoramic roof\", \"Premium sound system\", \"Adaptive cruise control\", \"Ambient lighting\", \"Wireless charging\", \"Apple CarPlay\", \"Android Auto\", \"Parking sensors\", \"360-degree camera\", \"Heated seats\"]','available',58,'2026-12-02 05:14:37'),(45,11,4,5,'720S',2023,'Black',9000,'Automatic','Petrol',NULL,710,2,2,5000.00,31000.00,110000.00,'720S — demo vehicle (fictional sample data).','720S — سيارة تجريبية (بيانات وهمية).','[\"Leather seats\", \"Panoramic roof\", \"Premium sound system\", \"Adaptive cruise control\", \"Ambient lighting\", \"Wireless charging\", \"Apple CarPlay\", \"Android Auto\", \"Parking sensors\", \"360-degree camera\", \"Heated seats\"]','available',56,'2026-12-02 05:14:37'),(47,9,2,7,'Escalade',2024,'Black',13000,'Automatic','Petrol',NULL,420,7,4,1200.00,7440.00,26400.00,'Escalade — demo vehicle (fictional sample data).','Escalade — سيارة تجريبية (بيانات وهمية).','[\"Leather seats\", \"Panoramic roof\", \"Premium sound system\", \"Adaptive cruise control\", \"Ambient lighting\", \"Wireless charging\", \"Apple CarPlay\", \"Android Auto\", \"Parking sensors\", \"360-degree camera\", \"Heated seats\"]','available',54,'2026-12-02 05:14:37'),(49,2,8,4,'EQS',2024,'Black',10000,'Automatic','Electric',NULL,516,5,4,1500.00,9300.00,33000.00,'EQS — demo vehicle (fictional sample data).','EQS — سيارة تجريبية (بيانات وهمية).','[\"Leather seats\", \"Panoramic roof\", \"Premium sound system\", \"Adaptive cruise control\", \"Ambient lighting\", \"Wireless charging\", \"Apple CarPlay\", \"Android Auto\", \"Parking sensors\", \"360-degree camera\", \"Heated seats\"]','available',80,'2026-12-02 05:45:21'),(50,4,8,1,'Taycan',2024,'Black',11000,'Automatic','Electric',NULL,523,4,4,1500.00,9300.00,33000.00,'Taycan — demo vehicle (fictional sample data).','Taycan — سيارة تجريبية (بيانات وهمية).','[\"Leather seats\", \"Panoramic roof\", \"Premium sound system\", \"Adaptive cruise control\", \"Ambient lighting\", \"Wireless charging\", \"Apple CarPlay\", \"Android Auto\", \"Parking sensors\", \"360-degree camera\", \"Heated seats\"]','available',79,'2026-12-02 05:45:21'),(51,3,3,1,'M4',2024,'Black',10000,'Automatic','Petrol',NULL,503,4,4,1300.00,8060.00,28600.00,'M4 — demo vehicle (fictional sample data).','M4 — سيارة تجريبية (بيانات وهمية).','[\"Leather seats\", \"Panoramic roof\", \"Premium sound system\", \"Adaptive cruise control\", \"Ambient lighting\", \"Wireless charging\", \"Apple CarPlay\", \"Android Auto\", \"Parking sensors\", \"360-degree camera\", \"Heated seats\"]','available',78,'2026-12-02 05:45:21'),(52,5,7,3,'Phantom',2024,'Black',5000,'Automatic','Petrol',NULL,563,4,4,5500.00,34100.00,121000.00,'Phantom — demo vehicle (fictional sample data).','Phantom — سيارة تجريبية (بيانات وهمية).','[\"Leather seats\", \"Panoramic roof\", \"Premium sound system\", \"Adaptive cruise control\", \"Ambient lighting\", \"Wireless charging\", \"Apple CarPlay\", \"Android Auto\", \"Parking sensors\", \"360-degree camera\", \"Heated seats\"]','available',77,'2026-12-02 05:45:21');
/*!40000 ALTER TABLE `cars` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `categories`
--

DROP TABLE IF EXISTS `categories`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `categories` (
  `id` int NOT NULL AUTO_INCREMENT,
  `slug` varchar(40) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `name_en` varchar(80) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `name_ar` varchar(80) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `desc_en` text COLLATE utf8mb4_unicode_ci,
  `desc_ar` text COLLATE utf8mb4_unicode_ci,
  `image` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `slug` (`slug`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `categories`
--

LOCK TABLES `categories` WRITE;
/*!40000 ALTER TABLE `categories` DISABLE KEYS */;
INSERT INTO `categories` VALUES (1,'sedans','Luxury Sedans','سيدان فاخرة',NULL,NULL,NULL),(2,'suvs','Luxury SUVs','سيارات SUV',NULL,NULL,NULL),(3,'sports','Sports Cars','سيارات رياضية',NULL,NULL,NULL),(4,'supercars','Supercars','سوبر كار',NULL,NULL,NULL),(5,'coupes','Luxury Coupes','كوبيه فاخرة',NULL,NULL,NULL),(6,'convertibles','Convertibles','سيارات مكشوفة',NULL,NULL,NULL),(7,'limousines','Limousines','ليموزين',NULL,NULL,NULL),(8,'electric','Electric Luxury Cars','سيارات كهربائية فاخرة',NULL,NULL,NULL);
/*!40000 ALTER TABLE `categories` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `cities`
--

DROP TABLE IF EXISTS `cities`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cities` (
  `id` int NOT NULL AUTO_INCREMENT,
  `slug` varchar(40) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `name_en` varchar(60) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `name_ar` varchar(60) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `desc_en` text COLLATE utf8mb4_unicode_ci,
  `desc_ar` text COLLATE utf8mb4_unicode_ci,
  `image` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `slug` (`slug`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cities`
--

LOCK TABLES `cities` WRITE;
/*!40000 ALTER TABLE `cities` DISABLE KEYS */;
INSERT INTO `cities` VALUES (1,'riyadh','Riyadh','الرياض',NULL,NULL,NULL),(2,'jeddah','Jeddah','جدة',NULL,NULL,NULL),(3,'makkah','Makkah','مكة المكرمة',NULL,NULL,NULL),(4,'madinah','Madinah','المدينة المنورة',NULL,NULL,NULL),(5,'dammam','Dammam','الدمام',NULL,NULL,NULL),(6,'khobar','Al Khobar','الخبر',NULL,NULL,NULL),(7,'abha','Abha','أبها',NULL,NULL,NULL),(8,'taif','Taif','الطائف',NULL,NULL,NULL);
/*!40000 ALTER TABLE `cities` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `concierge_requests`
--

DROP TABLE IF EXISTS `concierge_requests`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `concierge_requests` (
  `id` int NOT NULL AUTO_INCREMENT,
  `type` varchar(40) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `city_id` int DEFAULT NULL,
  `req_date` date DEFAULT NULL,
  `name` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `email` varchar(120) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `phone` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `details` text COLLATE utf8mb4_unicode_ci,
  `car_id` int DEFAULT NULL,
  `status` enum('new','handled') COLLATE utf8mb4_unicode_ci DEFAULT 'new',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `concierge_requests`
--

LOCK TABLES `concierge_requests` WRITE;
/*!40000 ALTER TABLE `concierge_requests` DISABLE KEYS */;
/*!40000 ALTER TABLE `concierge_requests` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `contact_messages`
--

DROP TABLE IF EXISTS `contact_messages`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `contact_messages` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `email` varchar(120) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `phone` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `subject` varchar(150) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `message` text COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `contact_messages`
--

LOCK TABLES `contact_messages` WRITE;
/*!40000 ALTER TABLE `contact_messages` DISABLE KEYS */;
/*!40000 ALTER TABLE `contact_messages` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `countries`
--

DROP TABLE IF EXISTS `countries`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `countries` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name_en` varchar(60) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `name_ar` varchar(60) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `flag` varchar(8) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `countries`
--

LOCK TABLES `countries` WRITE;
/*!40000 ALTER TABLE `countries` DISABLE KEYS */;
INSERT INTO `countries` VALUES (1,'Germany','ألمانيا','??'),(2,'United Kingdom','المملكة المتحدة','??'),(3,'Italy','إيطاليا','??'),(4,'United States','الولايات المتحدة','??');
/*!40000 ALTER TABLE `countries` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `favorites`
--

DROP TABLE IF EXISTS `favorites`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `favorites` (
  `user_id` int NOT NULL,
  `car_id` int NOT NULL,
  PRIMARY KEY (`user_id`,`car_id`),
  KEY `car_id` (`car_id`),
  CONSTRAINT `favorites_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  CONSTRAINT `favorites_ibfk_2` FOREIGN KEY (`car_id`) REFERENCES `cars` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `favorites`
--

LOCK TABLES `favorites` WRITE;
/*!40000 ALTER TABLE `favorites` DISABLE KEYS */;
/*!40000 ALTER TABLE `favorites` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `newsletter`
--

DROP TABLE IF EXISTS `newsletter`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `newsletter` (
  `id` int NOT NULL AUTO_INCREMENT,
  `email` varchar(120) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `email` (`email`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `newsletter`
--

LOCK TABLES `newsletter` WRITE;
/*!40000 ALTER TABLE `newsletter` DISABLE KEYS */;
/*!40000 ALTER TABLE `newsletter` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `notifications`
--

DROP TABLE IF EXISTS `notifications`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `notifications` (
  `id` int NOT NULL AUTO_INCREMENT,
  `user_id` int DEFAULT NULL,
  `title_en` varchar(120) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `title_ar` varchar(120) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `is_read` tinyint(1) DEFAULT '0',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `notifications`
--

LOCK TABLES `notifications` WRITE;
/*!40000 ALTER TABLE `notifications` DISABLE KEYS */;
/*!40000 ALTER TABLE `notifications` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `occasion_options`
--

DROP TABLE IF EXISTS `occasion_options`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `occasion_options` (
  `id` int NOT NULL AUTO_INCREMENT,
  `package_id` int NOT NULL,
  `kind` enum('color','flower','ribbon','decor') COLLATE utf8mb4_unicode_ci DEFAULT 'decor',
  `name_en` varchar(80) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `name_ar` varchar(80) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `price` decimal(10,2) DEFAULT '0.00',
  `active` tinyint(1) DEFAULT '1',
  PRIMARY KEY (`id`),
  KEY `package_id` (`package_id`),
  CONSTRAINT `occasion_options_ibfk_1` FOREIGN KEY (`package_id`) REFERENCES `occasion_packages` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=31 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `occasion_options`
--

LOCK TABLES `occasion_options` WRITE;
/*!40000 ALTER TABLE `occasion_options` DISABLE KEYS */;
INSERT INTO `occasion_options` VALUES (1,1,'flower','White flowers','زهور بيضاء',250.00,1),(2,1,'flower','Elegant floral arrangement','تنسيق زهور أنيق',400.00,1),(3,1,'ribbon','Wedding ribbons','أشرطة الزفاف',120.00,1),(4,1,'decor','Wedding decoration','تزيين الزفاف',300.00,1),(5,1,'decor','Personalized wedding sign','لوحة زفاف مخصصة',150.00,1),(6,1,'color','White & gold','أبيض وذهبي',0.00,1),(7,1,'color','Ivory & champagne','عاجي وشمبانيا',0.00,1),(8,2,'ribbon','Graduation ribbons','أشرطة التخرج',100.00,1),(9,2,'flower','Graduation flowers','زهور التخرج',200.00,1),(10,2,'decor','Graduation decorations','تزيين التخرج',250.00,1),(11,2,'decor','Graduation signage','لوحة تخرج',120.00,1),(12,2,'color','Black & gold','أسود وذهبي',0.00,1),(13,2,'color','Navy & silver','كحلي وفضي',0.00,1),(14,3,'flower','Romantic floral arrangement','تنسيق زهور رومانسي',400.00,1),(15,3,'ribbon','Elegant ribbons','أشرطة أنيقة',120.00,1),(16,3,'decor','Premium decorations','تزيين فاخر',350.00,1),(17,3,'color','Blush & ivory','وردي فاتح وعاجي',0.00,1),(18,4,'decor','Birthday decorations','تزيين عيد الميلاد',250.00,1),(19,4,'flower','Flowers','زهور',200.00,1),(20,4,'decor','Celebration styling','تنسيق احتفالي',200.00,1),(21,4,'color','Gold','ذهبي',0.00,1),(22,4,'color','Silver','فضي',0.00,1),(23,5,'decor','Elegant interior decorations','تزيين داخلي أنيق',300.00,1),(24,5,'flower','Roses','ورود',350.00,1),(25,5,'decor','Romantic arrangement','ترتيب رومانسي',250.00,1),(26,5,'color','Red & black','أحمر وأسود',0.00,1),(27,6,'decor','Business pickup arrangement','ترتيب استقبال أعمال',200.00,1),(28,6,'decor','Professional presentation','عرض احترافي',250.00,1),(29,7,'decor','Personalized VIP service','خدمة VIP مخصصة',400.00,1),(30,7,'decor','VIP transportation arrangements','ترتيبات نقل VIP',500.00,1);
/*!40000 ALTER TABLE `occasion_options` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `occasion_packages`
--

DROP TABLE IF EXISTS `occasion_packages`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `occasion_packages` (
  `id` int NOT NULL AUTO_INCREMENT,
  `occasion` varchar(30) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `name_en` varchar(80) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `name_ar` varchar(80) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `price` decimal(10,2) DEFAULT NULL,
  `active` tinyint(1) DEFAULT '1',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `occasion_packages`
--

LOCK TABLES `occasion_packages` WRITE;
/*!40000 ALTER TABLE `occasion_packages` DISABLE KEYS */;
INSERT INTO `occasion_packages` VALUES (1,'wedding','Wedding Package','باقة الزفاف',900.00,1),(2,'graduation','Graduation Package','باقة التخرج',600.00,1),(3,'engagement','Engagement Package','باقة الخطوبة',700.00,1),(4,'birthday','Birthday Package','باقة عيد الميلاد',500.00,1),(5,'romantic','Romantic Package','الباقة الرومانسية',650.00,1),(6,'corporate','Corporate Package','باقة الشركات',800.00,1),(7,'vip','VIP Package','باقة VIP',1200.00,1);
/*!40000 ALTER TABLE `occasion_packages` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `promotions`
--

DROP TABLE IF EXISTS `promotions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `promotions` (
  `id` int NOT NULL AUTO_INCREMENT,
  `code` varchar(30) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `percent` decimal(5,2) DEFAULT '0.00',
  `fixed` decimal(10,2) DEFAULT '0.00',
  `starts_on` date DEFAULT NULL,
  `ends_on` date DEFAULT NULL,
  `active` tinyint(1) DEFAULT '1',
  PRIMARY KEY (`id`),
  UNIQUE KEY `code` (`code`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `promotions`
--

LOCK TABLES `promotions` WRITE;
/*!40000 ALTER TABLE `promotions` DISABLE KEYS */;
INSERT INTO `promotions` VALUES (1,'WELCOME10',10.00,0.00,'2026-01-01','2027-12-31',1);
/*!40000 ALTER TABLE `promotions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `reviews`
--

DROP TABLE IF EXISTS `reviews`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `reviews` (
  `id` int NOT NULL AUTO_INCREMENT,
  `booking_id` int DEFAULT NULL,
  `user_id` int DEFAULT NULL,
  `car_id` int DEFAULT NULL,
  `rating` tinyint DEFAULT NULL,
  `body` text COLLATE utf8mb4_unicode_ci,
  `visible` tinyint(1) DEFAULT '1',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `booking_id` (`booking_id`),
  CONSTRAINT `reviews_ibfk_1` FOREIGN KEY (`booking_id`) REFERENCES `bookings` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `reviews`
--

LOCK TABLES `reviews` WRITE;
/*!40000 ALTER TABLE `reviews` DISABLE KEYS */;
INSERT INTO `reviews` VALUES (2,2,2,1,5,'Elegant, spotless and delivered right on time.',1,'2026-12-02 05:14:38');
/*!40000 ALTER TABLE `reviews` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `services`
--

DROP TABLE IF EXISTS `services`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `services` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name_en` varchar(80) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `name_ar` varchar(80) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `desc_en` text COLLATE utf8mb4_unicode_ci,
  `desc_ar` text COLLATE utf8mb4_unicode_ci,
  `price` decimal(10,2) DEFAULT NULL,
  `active` tinyint(1) DEFAULT '1',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `services`
--

LOCK TABLES `services` WRITE;
/*!40000 ALTER TABLE `services` DISABLE KEYS */;
INSERT INTO `services` VALUES (1,'Professional chauffeur','سائق محترف',NULL,NULL,500.00,1),(2,'Airport pickup','استقبال من المطار',NULL,NULL,250.00,1),(3,'Airport drop-off','توصيل إلى المطار',NULL,NULL,250.00,1),(4,'Hotel delivery','توصيل إلى الفندق',NULL,NULL,200.00,1),(5,'Vehicle collection','استلام السيارة من العميل',NULL,NULL,200.00,1),(6,'Additional driver','سائق إضافي',NULL,NULL,100.00,1);
/*!40000 ALTER TABLE `services` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `users` (
  `id` int NOT NULL AUTO_INCREMENT,
  `full_name` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(120) COLLATE utf8mb4_unicode_ci NOT NULL,
  `phone` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `password_hash` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `role` enum('customer','admin') COLLATE utf8mb4_unicode_ci DEFAULT 'customer',
  `suspended` tinyint(1) DEFAULT '0',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `email` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES (1,'LUXORA Admin','admin@luxora.test','0500000000','$2a$10$QmKd1KT3ZPzhnUFY0ezKwu8ZahJna6zJ5wsm/znCWb6uiXZTWhQU.','admin',0,'2026-12-02 05:14:38'),(2,'Demo Customer','customer@luxora.test','0511111111','$2a$10$SQB1BuQUL.UyXrLF9D6lneuvF2Yryj9NFM7PgIQOiFnkw7CreBHwm','customer',0,'2026-12-02 05:14:38');
/*!40000 ALTER TABLE `users` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-12-02  8:59:18
