-- MySQL dump 10.13  Distrib 8.0.46, for Linux (x86_64)
--
-- Host: localhost    Database: dental_office_db
-- ------------------------------------------------------
-- Server version	8.0.46-0ubuntu0.24.04.5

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
-- Table structure for table `Appointment`
--

DROP TABLE IF EXISTS `Appointment`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Appointment` (
  `appointment_id` int NOT NULL AUTO_INCREMENT,
  `appointment_date` date DEFAULT NULL,
  `appointment_time` time DEFAULT NULL,
  `status` varchar(20) DEFAULT NULL,
  `patient_id` int DEFAULT NULL,
  `dentist_id` int DEFAULT NULL,
  PRIMARY KEY (`appointment_id`),
  KEY `fk_appointment_patient` (`patient_id`),
  KEY `fk_appointment_dentist` (`dentist_id`),
  CONSTRAINT `fk_appointment_dentist` FOREIGN KEY (`dentist_id`) REFERENCES `Dentist` (`dentist_id`),
  CONSTRAINT `fk_appointment_patient` FOREIGN KEY (`patient_id`) REFERENCES `Patient` (`patient_id`)
) ENGINE=InnoDB AUTO_INCREMENT=12 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Appointment`
--

LOCK TABLES `Appointment` WRITE;
/*!40000 ALTER TABLE `Appointment` DISABLE KEYS */;
INSERT INTO `Appointment` VALUES (1,'2026-12-01','10:00:00','Scheduled',1,1),(2,'2026-10-01','09:00:00','Completed',1,1),(3,'2026-10-01','10:00:00','Completed',2,2),(4,'2026-10-02','11:00:00','Completed',3,3),(5,'2026-10-02','13:00:00','Completed',4,4),(6,'2026-10-03','14:00:00','Completed',5,5),(7,'2026-10-05','09:30:00','Completed',6,1),(8,'2026-10-05','10:30:00','Completed',7,2),(9,'2026-10-06','11:30:00','Completed',8,3),(10,'2026-12-02','13:30:00','Scheduled',9,4),(11,'2026-12-03','15:00:00','Scheduled',10,5);
/*!40000 ALTER TABLE `Appointment` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `Dentist`
--

DROP TABLE IF EXISTS `Dentist`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Dentist` (
  `dentist_id` int NOT NULL AUTO_INCREMENT,
  `first_name` varchar(50) NOT NULL,
  `last_name` varchar(50) NOT NULL,
  `specialty` varchar(100) DEFAULT NULL,
  `phone` varchar(20) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`dentist_id`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Dentist`
--

LOCK TABLES `Dentist` WRITE;
/*!40000 ALTER TABLE `Dentist` DISABLE KEYS */;
INSERT INTO `Dentist` VALUES (1,'Sarah','Johnson','General Dentistry','2025556787','sarah@example.com'),(2,'Sarah','Williams','General Dentistry','2025550201','sarah@example.com'),(3,'James','Anderson','Orthodontics','2025550202','jamesa@example.com'),(4,'Emily','Taylor','Pediatric Dentistry','2025550203','emily@example.com'),(5,'Michael','Moore','Endodontics','2025550204','michaelm@example.com'),(6,'Jessica','Lee','Periodontics','2025550205','jessica@example.com');
/*!40000 ALTER TABLE `Dentist` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `Patient`
--

DROP TABLE IF EXISTS `Patient`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Patient` (
  `patient_id` int NOT NULL AUTO_INCREMENT,
  `first_name` varchar(50) NOT NULL,
  `last_name` varchar(50) NOT NULL,
  `date_of_birth` date DEFAULT NULL,
  `phone` varchar(20) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`patient_id`)
) ENGINE=InnoDB AUTO_INCREMENT=12 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Patient`
--

LOCK TABLES `Patient` WRITE;
/*!40000 ALTER TABLE `Patient` DISABLE KEYS */;
INSERT INTO `Patient` VALUES (1,'John','Smith','1990-05-15','2025551234','john@example.com'),(2,'John','Smith','1985-04-12','2025550101','john@example.com'),(3,'Mary','Johnson','1990-07-25','2025550102','mary@example.com'),(4,'James','Brown','1978-11-03','2025550103','james@example.com'),(5,'Lisa','Davis','1995-02-18','2025550104','lisa@example.com'),(6,'Robert','Wilson','1982-09-30','2025550105','robert@example.com'),(7,'Angela','Thomas','1988-06-14','2025550106','angela@example.com'),(8,'Michael','Harris','1992-03-21','2025550107','michael@example.com'),(9,'Jennifer','Martin','1980-12-05','2025550108','jennifer@example.com'),(10,'David','Jackson','1975-08-17','2025550109','david@example.com'),(11,'Nicole','White','1998-10-09','2025550110','nicole@example.com');
/*!40000 ALTER TABLE `Patient` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `Payment`
--

DROP TABLE IF EXISTS `Payment`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Payment` (
  `payment_id` int NOT NULL AUTO_INCREMENT,
  `payment_date` date DEFAULT NULL,
  `amount` decimal(10,2) DEFAULT NULL,
  `payment_method` varchar(50) DEFAULT NULL,
  `appointment_id` int DEFAULT NULL,
  PRIMARY KEY (`payment_id`),
  KEY `fk_payment_appointment` (`appointment_id`),
  CONSTRAINT `fk_payment_appointment` FOREIGN KEY (`appointment_id`) REFERENCES `Appointment` (`appointment_id`)
) ENGINE=InnoDB AUTO_INCREMENT=12 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Payment`
--

LOCK TABLES `Payment` WRITE;
/*!40000 ALTER TABLE `Payment` DISABLE KEYS */;
INSERT INTO `Payment` VALUES (1,'2026-12-01',100.00,'Credit Card',1),(2,'2026-10-01',100.00,'Cash',1),(3,'2026-10-01',150.00,'Credit Card',2),(4,'2026-10-02',800.00,'Insurance',3),(5,'2026-10-02',200.00,'Debit Card',4),(6,'2026-10-03',300.00,'Credit Card',5),(7,'2026-10-05',100.00,'Insurance',6),(8,'2026-10-05',150.00,'Cash',7),(9,'2026-10-06',800.00,'Insurance',8),(10,'2026-10-06',50.00,'Credit Card',6),(11,'2026-10-06',75.00,'Debit Card',7);
/*!40000 ALTER TABLE `Payment` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `Service`
--

DROP TABLE IF EXISTS `Service`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Service` (
  `service_id` int NOT NULL AUTO_INCREMENT,
  `service_name` varchar(100) DEFAULT NULL,
  `description` varchar(225) DEFAULT NULL,
  `cost` decimal(10,2) DEFAULT NULL,
  PRIMARY KEY (`service_id`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Service`
--

LOCK TABLES `Service` WRITE;
/*!40000 ALTER TABLE `Service` DISABLE KEYS */;
INSERT INTO `Service` VALUES (1,'Teeth Cleaning','Routine dental cleaning',100.00),(2,'Dental Cleaning','Routine teeth cleaning',100.00),(3,'Dental Filling','Treatment for tooth cavities',150.00),(4,'Root Canal','Treatment for infected tooth',800.00),(5,'Tooth Extraction','Removal of a tooth',200.00),(6,'Teeth Whitening','Cosmetic teeth whitening',300.00);
/*!40000 ALTER TABLE `Service` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `Treatment`
--

DROP TABLE IF EXISTS `Treatment`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Treatment` (
  `treatment_id` int NOT NULL AUTO_INCREMENT,
  `treatment_date` date DEFAULT NULL,
  `notes` varchar(255) DEFAULT NULL,
  `appointment_id` int DEFAULT NULL,
  `service_id` int DEFAULT NULL,
  `dentist_id` int DEFAULT NULL,
  PRIMARY KEY (`treatment_id`),
  KEY `fk_treatment_appointment` (`appointment_id`),
  KEY `fk_treatment_service` (`service_id`),
  KEY `fk_treatment_dentist` (`dentist_id`),
  CONSTRAINT `fk_treatment_appointment` FOREIGN KEY (`appointment_id`) REFERENCES `Appointment` (`appointment_id`),
  CONSTRAINT `fk_treatment_dentist` FOREIGN KEY (`dentist_id`) REFERENCES `Dentist` (`dentist_id`),
  CONSTRAINT `fk_treatment_service` FOREIGN KEY (`service_id`) REFERENCES `Service` (`service_id`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Treatment`
--

LOCK TABLES `Treatment` WRITE;
/*!40000 ALTER TABLE `Treatment` DISABLE KEYS */;
INSERT INTO `Treatment` VALUES (1,'2026-12-01','Routine teeth cleaning',1,1,1),(2,'2026-10-01','Routine cleaning completed',1,1,1),(3,'2026-10-01','Dental filling completed',2,2,2),(4,'2026-10-02','Root canal completed',3,3,3),(5,'2026-10-02','Tooth extraction completed',4,4,4),(6,'2026-10-03','Teeth whitening completed',5,5,5),(7,'2026-10-05','Routine cleaning completed',6,1,1),(8,'2026-10-05','Dental filling completed',7,2,2),(9,'2026-10-06','Follow-up cleaning completed',6,1,1),(10,'2026-10-06','Follow-up filling completed',7,2,2);
/*!40000 ALTER TABLE `Treatment` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-11-29 13:10:04
