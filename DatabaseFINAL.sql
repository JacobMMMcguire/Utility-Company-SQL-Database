-- MySQL dump 10.13  Distrib 8.0.45, for Win64 (x86_64)
--
-- Host: localhost    Database: utility_service_provider
-- ------------------------------------------------------
-- Server version	8.0.45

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
-- Table structure for table `bill`
--

DROP TABLE IF EXISTS `bill`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `bill` (
  `DateIssued` date NOT NULL,
  `SSN` char(11) NOT NULL,
  `ProductName` varchar(50) NOT NULL,
  `CompanyName` varchar(50) NOT NULL,
  `AmountUsed` decimal(10,1) DEFAULT NULL,
  `Paid` tinyint(1) DEFAULT NULL,
  PRIMARY KEY (`DateIssued`,`SSN`,`ProductName`,`CompanyName`),
  KEY `SSN` (`SSN`),
  KEY `CompanyName` (`CompanyName`),
  KEY `ProductName` (`ProductName`),
  CONSTRAINT `bill_ibfk_1` FOREIGN KEY (`SSN`) REFERENCES `customer` (`SSN`),
  CONSTRAINT `bill_ibfk_2` FOREIGN KEY (`CompanyName`) REFERENCES `provider` (`CompanyName`),
  CONSTRAINT `bill_ibfk_3` FOREIGN KEY (`ProductName`) REFERENCES `products` (`ProductName`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `bill`
--

LOCK TABLES `bill` WRITE;
/*!40000 ALTER TABLE `bill` DISABLE KEYS */;
INSERT INTO `bill` VALUES ('2025-10-15','100-00-0001','Electricity','Central Utility',350.5,1),('2025-10-16','100-00-0031','Natural Gas','Central Utility',99.9,1),('2025-10-17','100-00-0025','Electricity','Central Utility',330.2,1),('2025-10-17','100-00-0067','Natural Gas','Central Utility',103.3,1),('2025-10-18','100-00-0013','Electricity','Central Utility',290.0,1),('2025-10-18','100-00-0097','Electricity','Central Utility',325.4,1),('2025-10-19','100-00-0043','Natural Gas','Central Utility',101.7,1),('2025-10-19','100-00-0085','Electricity','Central Utility',335.6,1),('2025-10-20','100-00-0073','Electricity','Central Utility',310.1,1),('2025-10-21','100-00-0019','Natural Gas','Central Utility',102.4,1),('2025-10-21','100-00-0061','Electricity','Central Utility',320.2,1),('2025-10-22','100-00-0037','Electricity','Central Utility',315.8,1),('2025-10-22','100-00-0079','Natural Gas','Central Utility',100.8,1),('2025-10-23','100-00-0049','Electricity','Central Utility',340.9,1),('2025-10-23','100-00-0091','Natural Gas','Central Utility',102.9,1),('2025-10-25','100-00-0007','Natural Gas','Central Utility',98.3,1),('2025-10-27','100-00-0055','Natural Gas','Central Utility',97.5,1),('2025-11-10','100-00-0002','Water','Premium Utility',25.2,1),('2025-11-11','100-00-0032','Sewerage','Premium Utility',23.0,0),('2025-11-12','100-00-0020','Sewerage','Premium Utility',21.5,0),('2025-11-12','100-00-0068','Sewerage','Premium Utility',22.4,0),('2025-11-13','100-00-0038','Water','Premium Utility',30.1,0),('2025-11-13','100-00-0080','Sewerage','Premium Utility',21.7,0),('2025-11-14','100-00-0008','Sewerage','Premium Utility',22.1,0),('2025-11-14','100-00-0056','Sewerage','Premium Utility',21.9,0),('2025-11-14','100-00-0098','Water','Premium Utility',30.9,0),('2025-11-15','100-00-0050','Water','Premium Utility',31.0,0),('2025-11-16','100-00-0062','Water','Premium Utility',30.7,0),('2025-11-17','100-00-0092','Sewerage','Premium Utility',22.8,0),('2025-11-21','100-00-0086','Water','Premium Utility',30.2,0),('2025-11-22','100-00-0014','Water','Premium Utility',31.8,0),('2025-11-23','100-00-0044','Sewerage','Premium Utility',22.6,0),('2025-11-24','100-00-0074','Water','Premium Utility',31.5,0),('2025-11-25','100-00-0026','Water','Premium Utility',29.5,0),('2025-12-01','100-00-0009','Electricity','Utility United',310.6,1),('2025-12-01','100-00-0039','Natural Gas','Utility United',108.2,1),('2025-12-01','100-00-0069','Electricity','Utility United',300.6,1),('2025-12-02','100-00-0027','Natural Gas','Utility United',115.0,1),('2025-12-02','100-00-0099','Natural Gas','Utility United',110.3,1),('2025-12-03','100-00-0057','Electricity','Utility United',285.7,1),('2025-12-04','100-00-0033','Electricity','Utility United',305.5,1),('2025-12-04','100-00-0063','Natural Gas','Utility United',109.6,1),('2025-12-05','100-00-0003','Natural Gas','Utility United',120.8,0),('2025-12-05','100-00-0081','Electricity','Utility United',292.3,1),('2025-12-06','100-00-0021','Electricity','Utility United',275.3,1),('2025-12-06','100-00-0051','Natural Gas','Utility United',112.4,1),('2025-12-06','100-00-0093','Electricity','Utility United',298.7,1),('2025-12-08','100-00-0045','Electricity','Utility United',295.0,1),('2025-12-09','100-00-0075','Natural Gas','Utility United',111.9,1),('2025-12-11','100-00-0015','Natural Gas','Utility United',110.5,1),('2025-12-11','100-00-0087','Natural Gas','Utility United',113.7,1),('2026-01-18','100-00-0052','Sewerage','Central Utility',19.1,1),('2026-01-20','100-00-0004','Sewerage','Central Utility',18.5,1),('2026-01-24','100-00-0028','Sewerage','Central Utility',20.4,1),('2026-01-25','100-00-0064','Sewerage','Central Utility',20.2,1),('2026-01-26','100-00-0046','Water','Central Utility',27.0,1),('2026-01-26','100-00-0076','Sewerage','Central Utility',18.3,1),('2026-01-27','100-00-0016','Sewerage','Central Utility',17.7,1),('2026-01-27','100-00-0088','Sewerage','Central Utility',20.1,1),('2026-01-28','100-00-0034','Water','Central Utility',26.3,1),('2026-01-28','100-00-0094','Water','Central Utility',26.8,1),('2026-01-29','100-00-0022','Water','Central Utility',26.7,1),('2026-01-29','100-00-0070','Water','Central Utility',27.2,1),('2026-01-30','100-00-0010','Water','Central Utility',27.4,1),('2026-01-30','100-00-0058','Water','Central Utility',26.5,1),('2026-01-30','100-00-0100','Sewerage','Central Utility',18.7,1),('2026-01-31','100-00-0040','Sewerage','Central Utility',18.2,1),('2026-01-31','100-00-0082','Water','Central Utility',26.9,1),('2026-02-05','100-00-0011','Natural Gas','Premium Utility',135.2,0),('2026-02-06','100-00-0041','Electricity','Premium Utility',410.4,0),('2026-02-07','100-00-0071','Natural Gas','Premium Utility',136.0,0),('2026-02-08','100-00-0023','Natural Gas','Premium Utility',140.9,0),('2026-02-09','100-00-0059','Natural Gas','Premium Utility',134.1,0),('2026-02-10','100-00-0083','Natural Gas','Premium Utility',137.5,0),('2026-02-15','100-00-0089','Electricity','Premium Utility',395.2,0),('2026-02-16','100-00-0017','Electricity','Premium Utility',405.9,0),('2026-02-17','100-00-0047','Natural Gas','Premium Utility',138.8,0),('2026-02-18','100-00-0005','Electricity','Premium Utility',420.1,0),('2026-02-18','100-00-0077','Electricity','Premium Utility',407.6,0),('2026-02-19','100-00-0029','Electricity','Premium Utility',390.7,0),('2026-02-20','100-00-0053','Electricity','Premium Utility',399.3,0),('2026-02-21','100-00-0035','Natural Gas','Premium Utility',132.6,0),('2026-02-22','100-00-0065','Electricity','Premium Utility',412.8,0),('2026-02-22','100-00-0095','Natural Gas','Premium Utility',139.2,0),('2026-03-02','100-00-0048','Sewerage','Utility United',20.0,1),('2026-03-02','100-00-0078','Water','Utility United',28.4,1),('2026-03-03','100-00-0018','Water','Utility United',28.6,1),('2026-03-03','100-00-0090','Water','Utility United',27.6,1),('2026-03-05','100-00-0042','Water','Utility United',29.3,1),('2026-03-06','100-00-0072','Sewerage','Utility United',19.8,1),('2026-03-07','100-00-0030','Water','Utility United',27.8,1),('2026-03-07','100-00-0060','Sewerage','Utility United',18.6,1),('2026-03-08','100-00-0012','Sewerage','Utility United',19.3,1),('2026-03-08','100-00-0084','Sewerage','Utility United',19.4,1),('2026-03-09','100-00-0036','Sewerage','Utility United',19.7,1),('2026-03-10','100-00-0024','Sewerage','Utility United',18.9,1),('2026-03-10','100-00-0066','Water','Utility United',29.8,1),('2026-03-10','100-00-0096','Sewerage','Utility United',19.6,1),('2026-03-11','100-00-0054','Water','Utility United',28.9,1),('2026-03-12','100-00-0006','Water','Utility United',30.0,1);
/*!40000 ALTER TABLE `bill` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Temporary view structure for view `company_earnings`
--

DROP TABLE IF EXISTS `company_earnings`;
/*!50001 DROP VIEW IF EXISTS `company_earnings`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `company_earnings` AS SELECT 
 1 AS `CompanyName`,
 1 AS `GrossEarnings`*/;
SET character_set_client = @saved_cs_client;

--
-- Table structure for table `customer`
--

DROP TABLE IF EXISTS `customer`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `customer` (
  `SSN` char(11) NOT NULL,
  `DOB` date DEFAULT NULL,
  `Fname` varchar(25) DEFAULT NULL,
  `Minit` char(1) DEFAULT NULL,
  `Lname` varchar(25) DEFAULT NULL,
  `Email` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`SSN`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `customer`
--

LOCK TABLES `customer` WRITE;
/*!40000 ALTER TABLE `customer` DISABLE KEYS */;
INSERT INTO `customer` VALUES ('100-00-0001','1984-02-11','Michael','A','Nguyen','michael.nguyen@gmail.com'),('100-00-0002','1991-07-23','Sarah','B','Patel','sarah.patel@yahoo.com'),('100-00-0003','1979-11-05','David','C','Chen','david.chen@outlook.com'),('100-00-0004','1988-03-14','Emily','D','Wilson','emily.wilson@gmail.com'),('100-00-0005','1995-09-30','Daniel','E','Khan','daniel.khan@hotmail.com'),('100-00-0006','1987-01-19','Jessica','F','Smith','jessica.smith@gmail.com'),('100-00-0007','1976-12-08','Robert','G','Brown','robert.brown@yahoo.com'),('100-00-0008','1993-04-27','Amanda','H','Garcia','amanda.garcia@gmail.com'),('100-00-0009','1982-06-16','James','I','Martinez','james.martinez@outlook.com'),('100-00-0010','1990-10-02','Olivia','J','Lee','olivia.lee@gmail.com'),('100-00-0011','1985-05-21','Kevin','K','Wong','kevin.wong@gmail.com'),('100-00-0012','1992-08-13','Chloe','L','Taylor','chloe.taylor@yahoo.com'),('100-00-0013','1978-09-07','Andrew','M','Anderson','andrew.anderson@gmail.com'),('100-00-0014','1989-12-25','Natalie','N','Thomas','natalie.thomas@hotmail.com'),('100-00-0015','1996-03-18','Brandon','O','Jackson','brandon.jackson@gmail.com'),('100-00-0016','1983-07-09','Samantha','P','White','samantha.white@yahoo.com'),('100-00-0017','1977-11-30','Christopher','Q','Harris','chris.harris@gmail.com'),('100-00-0018','1994-01-22','Ashley','R','Martin','ashley.martin@outlook.com'),('100-00-0019','1986-06-11','Matthew','S','Thompson','matt.thompson@gmail.com'),('100-00-0020','1991-02-28','Jennifer','T','Moore','jennifer.moore@gmail.com'),('100-00-0021','1980-04-03','Joshua','U','Clark','joshua.clark@yahoo.com'),('100-00-0022','1993-09-19','Stephanie','V','Lewis','steph.lewis@gmail.com'),('100-00-0023','1987-10-10','Justin','W','Walker','justin.walker@gmail.com'),('100-00-0024','1995-12-01','Megan','X','Hall','megan.hall@hotmail.com'),('100-00-0025','1984-08-15','Ryan','Y','Allen','ryan.allen@gmail.com'),('100-00-0026','1992-05-06','Rebecca','Z','Young','rebecca.young@yahoo.com'),('100-00-0027','1979-01-29','Tyler','A','King','tyler.king@gmail.com'),('100-00-0028','1988-07-17','Laura','B','Wright','laura.wright@gmail.com'),('100-00-0029','1990-11-08','Eric','C','Scott','eric.scott@outlook.com'),('100-00-0030','1996-02-20','Hannah','D','Green','hannah.green@gmail.com'),('100-00-0031','1983-03-12','Sean','E','Baker','sean.baker@yahoo.com'),('100-00-0032','1991-06-25','Kaitlyn','F','Adams','kaitlyn.adams@gmail.com'),('100-00-0033','1975-09-14','Victor','G','Nelson','victor.nelson@hotmail.com'),('100-00-0034','1986-10-30','Lily','H','Carter','lily.carter@gmail.com'),('100-00-0035','1994-12-09','Patrick','I','Mitchell','patrick.mitchell@gmail.com'),('100-00-0036','1982-01-27','Grace','J','Perez','grace.perez@yahoo.com'),('100-00-0037','1989-04-16','Zachary','K','Roberts','zachary.roberts@gmail.com'),('100-00-0038','1993-07-05','Victoria','L','Turner','victoria.turner@gmail.com'),('100-00-0039','1981-08-22','Adam','M','Phillips','adam.phillips@hotmail.com'),('100-00-0040','1995-11-11','Sophia','N','Campbell','sophia.campbell@gmail.com'),('100-00-0041','1984-02-02','Jason','O','Parker','jason.parker@yahoo.com'),('100-00-0042','1990-03-23','Isabella','P','Evans','isabella.evans@gmail.com'),('100-00-0043','1978-05-18','Mark','Q','Edwards','mark.edwards@gmail.com'),('100-00-0044','1992-09-01','Alyssa','R','Collins','alyssa.collins@hotmail.com'),('100-00-0045','1987-12-12','Jordan','S','Stewart','jordan.stewart@gmail.com'),('100-00-0046','1996-01-08','Brianna','T','Sanchez','brianna.sanchez@gmail.com'),('100-00-0047','1985-04-29','Aaron','U','Morris','aaron.morris@yahoo.com'),('100-00-0048','1991-06-14','Kayla','V','Rogers','kayla.rogers@gmail.com'),('100-00-0049','1983-10-03','Nathan','W','Reed','nathan.reed@gmail.com'),('100-00-0050','1994-11-27','Julia','X','Cook','julia.cook@hotmail.com'),('100-00-0051','1986-02-17','Ethan','Y','Morgan','ethan.morgan@gmail.com'),('100-00-0052','1993-03-09','Leah','Z','Bell','leah.bell@yahoo.com'),('100-00-0053','1980-06-21','Caleb','A','Murphy','caleb.murphy@gmail.com'),('100-00-0054','1992-07-12','Vanessa','B','Bailey','vanessa.bailey@gmail.com'),('100-00-0055','1988-09-25','Luke','C','Rivera','luke.rivera@hotmail.com'),('100-00-0056','1995-10-30','Allison','D','Cooper','allison.cooper@gmail.com'),('100-00-0057','1982-12-14','Connor','E','Richardson','connor.richardson@yahoo.com'),('100-00-0058','1991-01-05','Paige','F','Cox','paige.cox@gmail.com'),('100-00-0059','1987-03-28','Tristan','G','Howard','tristan.howard@gmail.com'),('100-00-0060','1996-05-16','Madison','H','Ward','madison.ward@hotmail.com'),('100-00-0061','1984-07-07','Logan','I','Torres','logan.torres@gmail.com'),('100-00-0062','1990-08-18','Erin','J','Peterson','erin.peterson@yahoo.com'),('100-00-0063','1979-10-02','Derek','K','Gray','derek.gray@gmail.com'),('100-00-0064','1993-11-22','Claire','L','Ramirez','claire.ramirez@gmail.com'),('100-00-0065','1985-01-15','Colin','M','James','colin.james@hotmail.com'),('100-00-0066','1992-02-26','Faith','N','Watson','faith.watson@gmail.com'),('100-00-0067','1981-04-30','Brent','O','Brooks','brent.brooks@yahoo.com'),('100-00-0068','1994-06-11','Nicole','P','Kelly','nicole.kelly@gmail.com'),('100-00-0069','1986-08-03','Shawn','Q','Sanders','shawn.sanders@gmail.com'),('100-00-0070','1995-09-19','Hailey','R','Price','hailey.price@hotmail.com'),('100-00-0071','1983-11-01','Corey','S','Bennett','corey.bennett@gmail.com'),('100-00-0072','1991-12-13','Kelsey','T','Wood','kelsey.wood@yahoo.com'),('100-00-0073','1977-02-24','Spencer','U','Barnes','spencer.barnes@gmail.com'),('100-00-0074','1989-03-17','Jade','V','Ross','jade.ross@gmail.com'),('100-00-0075','1996-05-05','Blake','W','Henderson','blake.henderson@hotmail.com'),('100-00-0076','1984-06-26','Tara','X','Coleman','tara.coleman@gmail.com'),('100-00-0077','1990-08-08','Gavin','Y','Jenkins','gavin.jenkins@yahoo.com'),('100-00-0078','1987-09-29','Monica','Z','Perry','monica.perry@gmail.com'),('100-00-0079','1993-11-10','Dylan','A','Powell','dylan.powell@gmail.com'),('100-00-0080','1982-12-22','Cassandra','B','Long','cassandra.long@hotmail.com'),('100-00-0081','1995-02-14','Marcus','C','Patterson','marcus.patterson@gmail.com'),('100-00-0082','1986-03-03','Tiffany','D','Hughes','tiffany.hughes@yahoo.com'),('100-00-0083','1991-04-19','Grant','E','Flores','grant.flores@gmail.com'),('100-00-0084','1983-06-07','Danielle','F','Washington','danielle.washington@gmail.com'),('100-00-0085','1994-07-28','Oscar','G','Butler','oscar.butler@hotmail.com'),('100-00-0086','1985-09-16','Naomi','H','Simmons','naomi.simmons@gmail.com'),('100-00-0087','1992-10-04','Riley','I','Foster','riley.foster@yahoo.com'),('100-00-0088','1987-11-21','Victor','J','Gonzalez','victor.gonzalez@gmail.com'),('100-00-0089','1996-01-30','Alexa','K','Bryant','alexa.bryant@gmail.com'),('100-00-0090','1984-03-11','Julian','L','Alexander','julian.alexander@hotmail.com'),('100-00-0091','1990-05-22','Maya','M','Russell','maya.russell@gmail.com'),('100-00-0092','1988-06-18','Evan','N','Griffin','evan.griffin@yahoo.com'),('100-00-0093','1993-08-07','Kiara','O','Diaz','kiara.diaz@gmail.com'),('100-00-0094','1982-09-25','Preston','P','Hayes','preston.hayes@gmail.com'),('100-00-0095','1995-11-14','Elena','Q','Myers','elena.myers@hotmail.com'),('100-00-0096','1986-12-05','Travis','R','Ford','travis.ford@gmail.com'),('100-00-0097','1991-01-27','Sabrina','S','Hamilton','sabrina.hamilton@yahoo.com'),('100-00-0098','1987-04-09','Cole','T','Graham','cole.graham@gmail.com'),('100-00-0099','1994-06-20','Melanie','U','Sullivan','melanie.sullivan@gmail.com'),('100-00-0100','1983-07-31','Joel','V','Wallace','joel.wallace@hotmail.com');
/*!40000 ALTER TABLE `customer` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `customer_addresses`
--

DROP TABLE IF EXISTS `customer_addresses`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `customer_addresses` (
  `SSN` char(11) NOT NULL,
  `Sname` varchar(50) DEFAULT NULL,
  `Snum` varchar(50) DEFAULT NULL,
  `City` varchar(50) DEFAULT NULL,
  `Pcode` char(6) DEFAULT NULL,
  PRIMARY KEY (`SSN`),
  CONSTRAINT `customer_addresses_ibfk_1` FOREIGN KEY (`SSN`) REFERENCES `customer` (`SSN`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `customer_addresses`
--

LOCK TABLES `customer_addresses` WRITE;
/*!40000 ALTER TABLE `customer_addresses` DISABLE KEYS */;
INSERT INTO `customer_addresses` VALUES ('100-00-0001','Yonge St','101','Toronto','M4W2L1'),('100-00-0002','Bloor St W','202','Toronto','M5S1T8'),('100-00-0003','Queen St W','303','Toronto','M5V2B6'),('100-00-0004','King St E','404','Toronto','M5C1G3'),('100-00-0005','Spadina Ave','505','Toronto','M5T2E4'),('100-00-0006','Bay St','606','Toronto','M5J2N8'),('100-00-0007','Dundas St W','707','Toronto','M5T1G4'),('100-00-0008','College St','808','Toronto','M5T1R7'),('100-00-0009','Front St W','909','Toronto','M5J1E6'),('100-00-0010','Richmond St W','110','Toronto','M5H2N2'),('100-00-0011','Adelaide St W','111','Toronto','M5H1T1'),('100-00-0012','King St W','112','Toronto','M5V1M3'),('100-00-0013','Queen St E','113','Toronto','M5C2B5'),('100-00-0014','Danforth Ave','114','Toronto','M4K1N2'),('100-00-0015','St Clair Ave W','115','Toronto','M6C1C4'),('100-00-0016','Eglington Ave W','116','Toronto','M5N1A1'),('100-00-0017','Lawrence Ave W','117','Toronto','M6A1A2'),('100-00-0018','Sheppard Ave E','118','North York','M2N5N1'),('100-00-0019','Finch Ave W','119','North York','M3J2G6'),('100-00-0020','Don Mills Rd','120','North York','M3C1V4'),('100-00-0021','Bathurst St','121','Toronto','M5R3G5'),('100-00-0022','Dufferin St','122','Toronto','M6H3K4'),('100-00-0023','Keele St','123','Toronto','M6N3E1'),('100-00-0024','Jane St','124','Toronto','M6N4B3'),('100-00-0025','Wilson Ave','125','North York','M3H1S6'),('100-00-0026','York Mills Rd','126','North York','M2L1L2'),('100-00-0027','Leslie St','127','North York','M2K1E6'),('100-00-0028','Victoria Park Ave','128','Scarborough','M1L2T3'),('100-00-0029','Midland Ave','129','Scarborough','M1P3B6'),('100-00-0030','Markham Rd','130','Scarborough','M1H2Y5'),('100-00-0031','McCowan Rd','131','Scarborough','M1S3B4'),('100-00-0032','Brimley Rd','132','Scarborough','M1J1A7'),('100-00-0033','Birchmount Rd','133','Scarborough','M1K1M3'),('100-00-0034','Warden Ave','134','Scarborough','M1L3Z2'),('100-00-0035','Kingston Rd','135','Scarborough','M1N1T7'),('100-00-0036','Lawrence Ave E','136','Scarborough','M1R2Y8'),('100-00-0037','Ellesmere Rd','137','Scarborough','M1P2Y3'),('100-00-0038','Sheppard Ave W','138','North York','M3H2S1'),('100-00-0039','Albion Rd','139','Etobicoke','M9V1A1'),('100-00-0040','Dixon Rd','140','Etobicoke','M9W1J5'),('100-00-0041','Royal York Rd','141','Etobicoke','M9P2B2'),('100-00-0042','Islington Ave','142','Etobicoke','M9A3L2'),('100-00-0043','Kipling Ave','143','Etobicoke','M9B3L9'),('100-00-0044','Burnhamthorpe Rd','144','Etobicoke','M9C2A2'),('100-00-0045','Lakeshore Blvd W','145','Etobicoke','M8V1C2'),('100-00-0046','Park Lawn Rd','146','Etobicoke','M8Y3H8'),('100-00-0047','Bloor St E','147','Toronto','M4W1A8'),('100-00-0048','Mount Pleasant Rd','148','Toronto','M4P2L4'),('100-00-0049','Avenue Rd','149','Toronto','M5R2G2'),('100-00-0050','Jarvis St','150','Toronto','M5B2C2'),('100-00-0051','Church St','151','Toronto','M4Y2C5'),('100-00-0052','Parliament St','152','Toronto','M5A3A4'),('100-00-0053','Sherbourne St','153','Toronto','M5A2R1'),('100-00-0054','Broadview Ave','154','Toronto','M4K2N4'),('100-00-0055','Coxwell Ave','155','Toronto','M4L3B2'),('100-00-0056','Greenwood Ave','156','Toronto','M4L2R5'),('100-00-0057','Pape Ave','157','Toronto','M4K3S5'),('100-00-0058','Woodbine Ave','158','Toronto','M4L3P1'),('100-00-0059','Ossington Ave','159','Toronto','M6J2Z5'),('100-00-0060','Lansdowne Ave','160','Toronto','M6H3Y1'),('100-00-0061','Roncesvalles Ave','161','Toronto','M6R2L5'),('100-00-0062','High Park Ave','162','Toronto','M6P2S3'),('100-00-0063','Bathurst St','163','Toronto','M5S2R4'),('100-00-0064','Dufferin St','164','Toronto','M6K1T6'),('100-00-0065','Keele St','165','Toronto','M6P2K6'),('100-00-0066','Jane St','166','Toronto','M6L2K1'),('100-00-0067','Weston Rd','167','York','M9N1V8'),('100-00-0068','St Clair Ave E','168','Toronto','M4T1N6'),('100-00-0069','Millwood Rd','169','Toronto','M4S1J9'),('100-00-0070','Overlea Blvd','170','East York','M4H1A4'),('100-00-0071','Donlands Ave','171','Toronto','M4J3S2'),('100-00-0072','Victoria Park Ave','172','Scarborough','M1L4A1'),('100-00-0073','Pharmacy Ave','173','Scarborough','M1L3H1'),('100-00-0074','Birchmount Rd','174','Scarborough','M1K1R2'),('100-00-0075','Midland Ave','175','Scarborough','M1P4Z2'),('100-00-0076','Brimley Rd','176','Scarborough','M1J2E5'),('100-00-0077','Markham Rd','177','Scarborough','M1H3C3'),('100-00-0078','McCowan Rd','178','Scarborough','M1S5C7'),('100-00-0079','Bayview Ave','179','North York','M2K1E2'),('100-00-0080','Yonge St','180','North York','M2N6N4'),('100-00-0081','Sheppard Ave E','181','North York','M2N7K2'),('100-00-0082','Finch Ave E','182','North York','M2J2X2'),('100-00-0083','Don Mills Rd','183','North York','M3B3K4'),('100-00-0084','Leslie St','184','North York','M2K2C4'),('100-00-0085','Steeles Ave W','185','North York','M3J2Z2'),('100-00-0086','Wilson Ave','186','North York','M3H5Y6'),('100-00-0087','Lawrence Ave W','187','Toronto','M6A1C3'),('100-00-0088','Eglinton Ave W','188','Toronto','M6E2G1'),('100-00-0089','St Clair Ave W','189','Toronto','M6C1B7'),('100-00-0090','Bloor St W','190','Toronto','M6P3L4'),('100-00-0091','Dundas St W','191','Toronto','M6J1V2'),('100-00-0092','Queen St W','192','Toronto','M6J1E5'),('100-00-0093','King St W','193','Toronto','M5V1J5'),('100-00-0094','Front St W','194','Toronto','M5J2N8'),('100-00-0095','Spadina Ave','195','Toronto','M5T2G3'),('100-00-0096','Bay St','196','Toronto','M5G2C8'),('100-00-0097','University Ave','197','Toronto','M5G1L7'),('100-00-0098','Jarvis St','198','Toronto','M5B2C2'),('100-00-0099','Church St','199','Toronto','M4Y2C5'),('100-00-0100','Adelaide St W','200','Toronto','M5H1T1');
/*!40000 ALTER TABLE `customer_addresses` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Temporary view structure for view `outstanding_bills`
--

DROP TABLE IF EXISTS `outstanding_bills`;
/*!50001 DROP VIEW IF EXISTS `outstanding_bills`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `outstanding_bills` AS SELECT 
 1 AS `Fname`,
 1 AS `Minit`,
 1 AS `Lname`,
 1 AS `DateIssued`,
 1 AS `ProductName`,
 1 AS `CompanyName`,
 1 AS `AmountUsed`,
 1 AS `Paid`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `overdue_bills`
--

DROP TABLE IF EXISTS `overdue_bills`;
/*!50001 DROP VIEW IF EXISTS `overdue_bills`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `overdue_bills` AS SELECT 
 1 AS `Fname`,
 1 AS `Minit`,
 1 AS `Lname`,
 1 AS `DateIssued`,
 1 AS `ProductName`,
 1 AS `CompanyName`,
 1 AS `AmountUsed`,
 1 AS `Paid`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `paid_bills`
--

DROP TABLE IF EXISTS `paid_bills`;
/*!50001 DROP VIEW IF EXISTS `paid_bills`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `paid_bills` AS SELECT 
 1 AS `Fname`,
 1 AS `Minit`,
 1 AS `Lname`,
 1 AS `DateIssued`,
 1 AS `ProductName`,
 1 AS `CompanyName`,
 1 AS `AmountUsed`,
 1 AS `Paid`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `price_guide`
--

DROP TABLE IF EXISTS `price_guide`;
/*!50001 DROP VIEW IF EXISTS `price_guide`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `price_guide` AS SELECT 
 1 AS `ProductName`,
 1 AS `CompanyName`,
 1 AS `PRICE`*/;
SET character_set_client = @saved_cs_client;

--
-- Table structure for table `products`
--

DROP TABLE IF EXISTS `products`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `products` (
  `ProductName` varchar(50) NOT NULL,
  `CompanyName` varchar(50) NOT NULL,
  `Price` decimal(10,2) DEFAULT NULL,
  PRIMARY KEY (`ProductName`,`CompanyName`),
  KEY `CompanyName` (`CompanyName`),
  CONSTRAINT `products_ibfk_1` FOREIGN KEY (`CompanyName`) REFERENCES `provider` (`CompanyName`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `products`
--

LOCK TABLES `products` WRITE;
/*!40000 ALTER TABLE `products` DISABLE KEYS */;
INSERT INTO `products` VALUES ('Electricity','Central Utility',0.12),('Electricity','Premium Utility',0.15),('Electricity','Utility United',0.10),('Natural Gas','Central Utility',0.06),('Natural Gas','Premium Utility',0.07),('Natural Gas','Utility United',0.05),('Sewerage','Central Utility',1.45),('Sewerage','Premium Utility',1.80),('Sewerage','Utility United',1.20),('Water','Central Utility',1.35),('Water','Premium Utility',1.50),('Water','Utility United',1.25);
/*!40000 ALTER TABLE `products` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `provider`
--

DROP TABLE IF EXISTS `provider`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `provider` (
  `CompanyName` varchar(50) NOT NULL,
  PRIMARY KEY (`CompanyName`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `provider`
--

LOCK TABLES `provider` WRITE;
/*!40000 ALTER TABLE `provider` DISABLE KEYS */;
INSERT INTO `provider` VALUES ('Central Utility'),('Premium Utility'),('Utility United');
/*!40000 ALTER TABLE `provider` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Final view structure for view `company_earnings`
--

/*!50001 DROP VIEW IF EXISTS `company_earnings`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = cp850 */;
/*!50001 SET character_set_results     = cp850 */;
/*!50001 SET collation_connection      = cp850_general_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `company_earnings` AS select `b`.`CompanyName` AS `CompanyName`,sum((`p`.`Price` * `b`.`AmountUsed`)) AS `GrossEarnings` from (`products` `p` join `bill` `b`) where ((`p`.`CompanyName` = `b`.`CompanyName`) and (`p`.`ProductName` = `b`.`ProductName`) and (`b`.`Paid` = 1)) group by `b`.`CompanyName` */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `outstanding_bills`
--

/*!50001 DROP VIEW IF EXISTS `outstanding_bills`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = cp850 */;
/*!50001 SET character_set_results     = cp850 */;
/*!50001 SET collation_connection      = cp850_general_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `outstanding_bills` AS select `customer`.`Fname` AS `Fname`,`customer`.`Minit` AS `Minit`,`customer`.`Lname` AS `Lname`,`bill`.`DateIssued` AS `DateIssued`,`bill`.`ProductName` AS `ProductName`,`bill`.`CompanyName` AS `CompanyName`,`bill`.`AmountUsed` AS `AmountUsed`,`bill`.`Paid` AS `Paid` from (`customer` join `bill` on((`customer`.`SSN` = `bill`.`SSN`))) where (`bill`.`Paid` = 0) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `overdue_bills`
--

/*!50001 DROP VIEW IF EXISTS `overdue_bills`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = cp850 */;
/*!50001 SET character_set_results     = cp850 */;
/*!50001 SET collation_connection      = cp850_general_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `overdue_bills` AS select `customer`.`Fname` AS `Fname`,`customer`.`Minit` AS `Minit`,`customer`.`Lname` AS `Lname`,`bill`.`DateIssued` AS `DateIssued`,`bill`.`ProductName` AS `ProductName`,`bill`.`CompanyName` AS `CompanyName`,`bill`.`AmountUsed` AS `AmountUsed`,`bill`.`Paid` AS `Paid` from (`customer` join `bill` on((`customer`.`SSN` = `bill`.`SSN`))) where ((`bill`.`Paid` = 0) and (`bill`.`DateIssued` < (curdate() - interval 30 day))) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `paid_bills`
--

/*!50001 DROP VIEW IF EXISTS `paid_bills`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = cp850 */;
/*!50001 SET character_set_results     = cp850 */;
/*!50001 SET collation_connection      = cp850_general_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `paid_bills` AS select `customer`.`Fname` AS `Fname`,`customer`.`Minit` AS `Minit`,`customer`.`Lname` AS `Lname`,`bill`.`DateIssued` AS `DateIssued`,`bill`.`ProductName` AS `ProductName`,`bill`.`CompanyName` AS `CompanyName`,`bill`.`AmountUsed` AS `AmountUsed`,`bill`.`Paid` AS `Paid` from (`customer` join `bill` on((`customer`.`SSN` = `bill`.`SSN`))) where (`bill`.`Paid` = 1) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `price_guide`
--

/*!50001 DROP VIEW IF EXISTS `price_guide`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = cp850 */;
/*!50001 SET character_set_results     = cp850 */;
/*!50001 SET collation_connection      = cp850_general_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `price_guide` AS select `products`.`ProductName` AS `ProductName`,`products`.`CompanyName` AS `CompanyName`,`products`.`Price` AS `PRICE` from `products` order by `products`.`ProductName`,`products`.`Price` */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-04-01 12:08:20
