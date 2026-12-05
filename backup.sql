-- MySQL dump 10.13  Distrib 8.4.7, for Win64 (x86_64)
--
-- Host: localhost    Database: wazabi
-- ------------------------------------------------------
-- Server version	8.4.7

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
-- Table structure for table `attender`
--

DROP TABLE IF EXISTS `attender`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `attender` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL,
  `code` varchar(255) DEFAULT NULL,
  `is_active` int DEFAULT '1',
  `branch_id` int DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `attender`
--

LOCK TABLES `attender` WRITE;
/*!40000 ALTER TABLE `attender` DISABLE KEYS */;
/*!40000 ALTER TABLE `attender` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `bill_type`
--

DROP TABLE IF EXISTS `bill_type`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `bill_type` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `type` varchar(255) DEFAULT NULL,
  `table` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `bill_type`
--

LOCK TABLES `bill_type` WRITE;
/*!40000 ALTER TABLE `bill_type` DISABLE KEYS */;
INSERT INTO `bill_type` VALUES (1,'customer bill','prod_bill'),(2,'customer balance collection','prod_bill_due'),(3,'customer add advance','prod_bill_due'),(4,'Customer old Balance add','prod_bill_due'),(5,'purchase entry','prod_purchase'),(6,'supplier balance collection','prod_supplier_due'),(7,'supplier add advance','prod_supplier_due'),(8,'Purchase Return','prod_purchase_return'),(9,'Expense Entry','expense_entry'),(11,'opening balance',NULL),(12,'supplier old balance add','prod_supplier_due');
/*!40000 ALTER TABLE `bill_type` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `company_details`
--

DROP TABLE IF EXISTS `company_details`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `company_details` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `shop_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `address` text,
  `gstin` varchar(255) DEFAULT NULL,
  `print_type` int NOT NULL DEFAULT '0',
  `bank_details` varchar(255) DEFAULT NULL,
  `barcode_printer` varchar(255) DEFAULT NULL,
  `billing_type` int NOT NULL DEFAULT '1',
  `barcode_per_row` int NOT NULL DEFAULT '1',
  `barcode_width_mm` int NOT NULL DEFAULT '50',
  `barcode_height_mm` int NOT NULL DEFAULT '30',
  `printer_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `thermal_print_type` int DEFAULT '1' COMMENT '1=local,2=cloud',
  `thermal_txt_file` int DEFAULT '1' COMMENT '1=txt file in bill folder',
  `is_editable_price` int NOT NULL DEFAULT '1',
  `branch_code` varchar(64) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `company_details`
--

LOCK TABLES `company_details` WRITE;
/*!40000 ALTER TABLE `company_details` DISABLE KEYS */;
INSERT INTO `company_details` VALUES (1,'Wazabi','SALEM','',1,'Bank Details','AP4909',1,3,50,30,'TVSE RP3200 Lite',1,0,0,'WZ01');
/*!40000 ALTER TABLE `company_details` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `configure_bank_details`
--

DROP TABLE IF EXISTS `configure_bank_details`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `configure_bank_details` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL,
  `is_blocked` tinyint unsigned NOT NULL DEFAULT '0',
  `branch_id` int DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `configure_bank_details`
--

LOCK TABLES `configure_bank_details` WRITE;
/*!40000 ALTER TABLE `configure_bank_details` DISABLE KEYS */;
INSERT INTO `configure_bank_details` VALUES (1,'SBI BANK',0,1),(2,'CANARA BANK',0,1),(3,'AXIS BANK',0,1),(4,'IOB BANK',0,1);
/*!40000 ALTER TABLE `configure_bank_details` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `configure_payment_type`
--

DROP TABLE IF EXISTS `configure_payment_type`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `configure_payment_type` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL,
  `is_blocked` int unsigned NOT NULL DEFAULT '0',
  `type_id` int unsigned NOT NULL DEFAULT '0',
  `branch_id` int DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `configure_payment_type`
--

LOCK TABLES `configure_payment_type` WRITE;
/*!40000 ALTER TABLE `configure_payment_type` DISABLE KEYS */;
INSERT INTO `configure_payment_type` VALUES (1,'Cash',0,1,1),(2,'BANK',0,2,1);
/*!40000 ALTER TABLE `configure_payment_type` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `credit_days`
--

DROP TABLE IF EXISTS `credit_days`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `credit_days` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `credit_days` int NOT NULL,
  `branch_id` int DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `credit_days`
--

LOCK TABLES `credit_days` WRITE;
/*!40000 ALTER TABLE `credit_days` DISABLE KEYS */;
INSERT INTO `credit_days` VALUES (1,10,1);
/*!40000 ALTER TABLE `credit_days` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `customer_account`
--

DROP TABLE IF EXISTS `customer_account`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `customer_account` (
  `id` int NOT NULL AUTO_INCREMENT,
  `customer_id` int NOT NULL,
  `advance` decimal(10,2) NOT NULL DEFAULT '0.00',
  `balance` decimal(10,2) NOT NULL DEFAULT '0.00',
  `branch_id` int DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `customer_id` (`customer_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `customer_account`
--

LOCK TABLES `customer_account` WRITE;
/*!40000 ALTER TABLE `customer_account` DISABLE KEYS */;
/*!40000 ALTER TABLE `customer_account` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `customers`
--

DROP TABLE IF EXISTS `customers`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `customers` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL,
  `phone_number` varchar(255) DEFAULT NULL,
  `address` varchar(255) DEFAULT NULL,
  `date` date DEFAULT NULL,
  `time` time DEFAULT NULL,
  `is_eligible_for_commission` tinyint DEFAULT '1',
  `is_active` int DEFAULT '1',
  `gstin` varchar(255) DEFAULT NULL,
  `is_gst` int DEFAULT '0',
  `salesman` int DEFAULT NULL,
  `area` int DEFAULT NULL,
  `credit_limit` double(10,2) NOT NULL DEFAULT '0.00',
  `local` int DEFAULT '1',
  `exchange_point` double(10,3) DEFAULT '0.000',
  `branch_id` int DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `customers`
--

LOCK TABLES `customers` WRITE;
/*!40000 ALTER TABLE `customers` DISABLE KEYS */;
/*!40000 ALTER TABLE `customers` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `customers_exchange_point`
--

DROP TABLE IF EXISTS `customers_exchange_point`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `customers_exchange_point` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `customer_id` int NOT NULL,
  `bill_id` int NOT NULL,
  `old_point` double(10,3) DEFAULT '0.000',
  `exchange_point` double(10,3) DEFAULT '0.000',
  `total_point` double(10,3) DEFAULT '0.000',
  `uid` int DEFAULT NULL,
  `date_time` datetime DEFAULT NULL,
  `notes` text,
  `branch_id` int DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `customers_exchange_point`
--

LOCK TABLES `customers_exchange_point` WRITE;
/*!40000 ALTER TABLE `customers_exchange_point` DISABLE KEYS */;
/*!40000 ALTER TABLE `customers_exchange_point` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `daybook_opening_balance`
--

DROP TABLE IF EXISTS `daybook_opening_balance`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `daybook_opening_balance` (
  `id` int NOT NULL AUTO_INCREMENT,
  `balance_date` date NOT NULL,
  `amount` decimal(12,2) NOT NULL DEFAULT '0.00',
  `notes` varchar(255) DEFAULT NULL,
  `uid` int DEFAULT NULL,
  `entry_date` date NOT NULL,
  `entry_time` time NOT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `branch_id` int DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `idx_balance_date` (`balance_date`),
  KEY `idx_active_date` (`is_active`,`balance_date`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `daybook_opening_balance`
--

LOCK TABLES `daybook_opening_balance` WRITE;
/*!40000 ALTER TABLE `daybook_opening_balance` DISABLE KEYS */;
/*!40000 ALTER TABLE `daybook_opening_balance` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `expense_entry`
--

DROP TABLE IF EXISTS `expense_entry`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `expense_entry` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `exp_type` int NOT NULL,
  `content` varchar(255) NOT NULL,
  `amount` decimal(10,2) NOT NULL,
  `description` text,
  `exc_date_time` datetime DEFAULT NULL,
  `entry_date_time` datetime DEFAULT NULL,
  `is_active` int DEFAULT '1',
  `uid` int NOT NULL,
  `branch_id` int DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `type` (`exp_type`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `expense_entry`
--

LOCK TABLES `expense_entry` WRITE;
/*!40000 ALTER TABLE `expense_entry` DISABLE KEYS */;
/*!40000 ALTER TABLE `expense_entry` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `expense_type`
--

DROP TABLE IF EXISTS `expense_type`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `expense_type` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `type` varchar(255) NOT NULL,
  `is_active` int DEFAULT '1',
  `branch_id` int DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `expense_type`
--

LOCK TABLES `expense_type` WRITE;
/*!40000 ALTER TABLE `expense_type` DISABLE KEYS */;
/*!40000 ALTER TABLE `expense_type` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `gstin`
--

DROP TABLE IF EXISTS `gstin`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `gstin` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `gstin` varchar(255) NOT NULL,
  `shop_name` varchar(255) NOT NULL,
  `branch_id` int DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `gstin`
--

LOCK TABLES `gstin` WRITE;
/*!40000 ALTER TABLE `gstin` DISABLE KEYS */;
/*!40000 ALTER TABLE `gstin` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `heading`
--

DROP TABLE IF EXISTS `heading`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `heading` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `head1` varchar(255) DEFAULT NULL,
  `head2` varchar(255) DEFAULT NULL,
  `head3` varchar(255) DEFAULT NULL,
  `active` int DEFAULT '0',
  `starting_date` date DEFAULT NULL,
  `is_active` tinyint NOT NULL DEFAULT '1',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `heading`
--

LOCK TABLES `heading` WRITE;
/*!40000 ALTER TABLE `heading` DISABLE KEYS */;
INSERT INTO `heading` VALUES (1,'Category','Brand','Product',5,'2026-11-27',0);
/*!40000 ALTER TABLE `heading` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `order_tables`
--

DROP TABLE IF EXISTS `order_tables`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `order_tables` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL,
  `is_occupied` int NOT NULL DEFAULT '0',
  `branch_id` int DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `order_tables`
--

LOCK TABLES `order_tables` WRITE;
/*!40000 ALTER TABLE `order_tables` DISABLE KEYS */;
/*!40000 ALTER TABLE `order_tables` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `pro_bill_exchange`
--

DROP TABLE IF EXISTS `pro_bill_exchange`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `pro_bill_exchange` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `bill_id` int NOT NULL,
  `customer_id` int NOT NULL,
  `old_prod_id` int NOT NULL,
  `new_prod_id` int NOT NULL,
  `uid` int NOT NULL,
  `date_time` datetime DEFAULT NULL,
  `branch_id` int DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `pro_bill_exchange`
--

LOCK TABLES `pro_bill_exchange` WRITE;
/*!40000 ALTER TABLE `pro_bill_exchange` DISABLE KEYS */;
/*!40000 ALTER TABLE `pro_bill_exchange` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `prod_batch`
--

DROP TABLE IF EXISTS `prod_batch`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `prod_batch` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL,
  `product_id` int NOT NULL,
  `cost` double(10,3) DEFAULT '0.000',
  `mrp` double(10,3) DEFAULT '0.000',
  `commission` double(10,3) DEFAULT '0.000',
  `stock` decimal(10,2) NOT NULL,
  `disc_type` int DEFAULT '0' COMMENT '1=rs 2=%',
  `discount` double(10,3) DEFAULT '0.000',
  `date` date DEFAULT NULL,
  `time` time DEFAULT '00:00:00',
  `added_stock` decimal(10,2) NOT NULL,
  `uid` int NOT NULL,
  `branch_id` int DEFAULT NULL,
  `size` varchar(50) NOT NULL DEFAULT '',
  `color` varchar(50) NOT NULL DEFAULT '',
  PRIMARY KEY (`id`),
  KEY `prod` (`product_id`),
  KEY `disc` (`disc_type`),
  KEY `uid` (`uid`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `prod_batch`
--

LOCK TABLES `prod_batch` WRITE;
/*!40000 ALTER TABLE `prod_batch` DISABLE KEYS */;
INSERT INTO `prod_batch` VALUES (1,'Zvkc001',1,150.000,200.000,0.000,0.00,0,0.000,'2026-12-02','15:52:00',1.00,4,1,'6','Black'),(2,'Zvkc001',1,150.000,200.000,0.000,0.00,0,0.000,'2026-12-02','15:52:00',1.00,4,1,'6','White'),(3,'Zvkc001',1,150.000,200.000,0.000,0.00,0,0.000,'2026-12-02','15:52:00',1.00,4,1,'6','Brown'),(4,'Zvkc001',1,150.000,200.000,0.000,0.00,0,0.000,'2026-12-02','15:52:00',1.00,4,1,'9','Black'),(5,'Zvkc001',1,150.000,200.000,0.000,0.00,0,0.000,'2026-12-02','15:52:00',1.00,4,1,'9','White'),(6,'Zvkc001',1,150.000,200.000,0.000,0.00,0,0.000,'2026-12-02','15:52:00',1.00,4,1,'9','Brown');
/*!40000 ALTER TABLE `prod_batch` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `prod_batch_updated`
--

DROP TABLE IF EXISTS `prod_batch_updated`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `prod_batch_updated` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL,
  `product_id` int NOT NULL,
  `cost` double(10,3) NOT NULL DEFAULT '0.000',
  `mrp` double(10,3) NOT NULL DEFAULT '0.000',
  `stock` decimal(10,2) NOT NULL,
  `disc_type` int DEFAULT '0' COMMENT '1=rs 2=%',
  `discount` double(10,3) DEFAULT '0.000',
  `date` date DEFAULT NULL,
  `time` time DEFAULT '00:00:00',
  `added_stock` decimal(10,2) NOT NULL,
  `uid` int NOT NULL DEFAULT '0',
  `updatedDate` date DEFAULT NULL,
  `updatedTime` time DEFAULT '00:00:00',
  `updatedUid` int NOT NULL,
  `branch_id` int DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `prod` (`product_id`),
  KEY `disc` (`disc_type`),
  KEY `uid` (`uid`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `prod_batch_updated`
--

LOCK TABLES `prod_batch_updated` WRITE;
/*!40000 ALTER TABLE `prod_batch_updated` DISABLE KEYS */;
/*!40000 ALTER TABLE `prod_batch_updated` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `prod_batch_zero_stock_bill`
--

DROP TABLE IF EXISTS `prod_batch_zero_stock_bill`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `prod_batch_zero_stock_bill` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `batch_id` varchar(255) NOT NULL,
  `product_id` int NOT NULL,
  `qty` decimal(10,2) NOT NULL,
  `date` date DEFAULT NULL,
  `time` time DEFAULT '00:00:00',
  `uid` int NOT NULL,
  `branch_id` int DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `batch` (`batch_id`),
  KEY `prod` (`product_id`),
  KEY `uid` (`uid`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `prod_batch_zero_stock_bill`
--

LOCK TABLES `prod_batch_zero_stock_bill` WRITE;
/*!40000 ALTER TABLE `prod_batch_zero_stock_bill` DISABLE KEYS */;
/*!40000 ALTER TABLE `prod_batch_zero_stock_bill` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `prod_bill`
--

DROP TABLE IF EXISTS `prod_bill`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `prod_bill` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `bill_display` varchar(255) NOT NULL,
  `is_tax_bill` tinyint(1) DEFAULT '1',
  `is_receipt` int DEFAULT '1',
  `total` double(10,3) DEFAULT '0.000',
  `prodDisc` double(10,3) DEFAULT '0.000',
  `extraDisc` double(10,3) DEFAULT '0.000',
  `payable` double(10,3) DEFAULT '0.000',
  `paid` double(10,3) DEFAULT '0.000',
  `balance` double(10,3) DEFAULT '0.000',
  `currentBalance` double(10,3) DEFAULT '0.000',
  `is_balance` int DEFAULT '0',
  `paymentMode` int NOT NULL COMMENT 'prod_bill_payment_mode',
  `paymentType` int DEFAULT '0' COMMENT 'prod_bill_payment_type',
  `uid` int NOT NULL,
  `date` date NOT NULL,
  `time` time NOT NULL DEFAULT '00:00:00',
  `is_cancelled` int DEFAULT '0',
  `bill_type` int DEFAULT '1' COMMENT '1=prod bill',
  `cusName` varchar(255) DEFAULT '""',
  `cusPhn` varchar(255) DEFAULT '-',
  `customerId` int DEFAULT NULL,
  `price_category` int NOT NULL,
  `lr_no` varchar(255) DEFAULT NULL,
  `lr_date` date DEFAULT NULL,
  `lr_name` varchar(255) DEFAULT NULL,
  `attender_id` int DEFAULT NULL,
  `exchPoint` double(10,3) NOT NULL DEFAULT '0.000',
  `oldBalance` double(10,3) NOT NULL DEFAULT '0.000',
  `branch_id` int DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `uid` (`uid`),
  KEY `mode` (`paymentMode`),
  KEY `type` (`paymentType`),
  KEY `idx_is_tax_bill` (`is_tax_bill`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `prod_bill`
--

LOCK TABLES `prod_bill` WRITE;
/*!40000 ALTER TABLE `prod_bill` DISABLE KEYS */;
INSERT INTO `prod_bill` VALUES (1,'1',0,1,200.000,0.000,0.000,200.000,200.000,0.000,0.000,0,2,1,4,'2026-12-02','15:53:06',0,1,'-','-',NULL,3,NULL,NULL,NULL,NULL,0.000,0.000,1),(2,'2',0,1,200.000,0.000,0.000,200.000,200.000,0.000,0.000,0,1,0,4,'2026-12-02','16:16:23',0,1,'-','-',NULL,3,NULL,NULL,NULL,NULL,0.000,0.000,1),(3,'3',0,1,400.000,0.000,0.000,400.000,400.000,0.000,0.000,0,2,1,4,'2026-12-04','14:34:51',0,1,'-','-',NULL,3,NULL,NULL,NULL,NULL,0.000,0.000,1),(4,'4',0,1,200.000,0.000,0.000,200.000,200.000,0.000,0.000,0,1,0,4,'2026-12-04','14:48:20',0,1,'-','-',NULL,3,NULL,NULL,NULL,NULL,0.000,0.000,1),(5,'5',0,1,200.000,0.000,0.000,200.000,200.000,0.000,0.000,0,1,0,4,'2026-12-04','14:52:14',0,1,'-','-',NULL,3,NULL,NULL,NULL,NULL,0.000,0.000,1);
/*!40000 ALTER TABLE `prod_bill` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `prod_bill_cancel`
--

DROP TABLE IF EXISTS `prod_bill_cancel`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `prod_bill_cancel` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `bill_id` int NOT NULL,
  `reason` text,
  `date` date DEFAULT NULL,
  `time` time DEFAULT NULL,
  `uid` int DEFAULT NULL,
  `branch_id` int DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `billId` (`bill_id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `prod_bill_cancel`
--

LOCK TABLES `prod_bill_cancel` WRITE;
/*!40000 ALTER TABLE `prod_bill_cancel` DISABLE KEYS */;
/*!40000 ALTER TABLE `prod_bill_cancel` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `prod_bill_datechange`
--

DROP TABLE IF EXISTS `prod_bill_datechange`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `prod_bill_datechange` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `billId` int NOT NULL,
  `oldDate` date DEFAULT NULL,
  `changeDate` date DEFAULT NULL,
  `date` date DEFAULT NULL,
  `time` time DEFAULT NULL,
  `uid` int NOT NULL,
  `branch_id` int DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `billId` (`billId`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `prod_bill_datechange`
--

LOCK TABLES `prod_bill_datechange` WRITE;
/*!40000 ALTER TABLE `prod_bill_datechange` DISABLE KEYS */;
/*!40000 ALTER TABLE `prod_bill_datechange` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `prod_bill_details`
--

DROP TABLE IF EXISTS `prod_bill_details`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `prod_bill_details` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `bill_id` int NOT NULL,
  `prod_id` int NOT NULL,
  `qty` decimal(10,2) NOT NULL,
  `price` double(10,3) DEFAULT '0.000',
  `disc` double(10,3) DEFAULT '0.000',
  `total` double(10,3) DEFAULT '0.000',
  `cost` double(10,3) DEFAULT '0.000',
  `commission` double(10,3) DEFAULT '0.000',
  `gst` int NOT NULL DEFAULT '0',
  `is_cancelled` int DEFAULT '0',
  `cancel_date` datetime DEFAULT NULL,
  `is_exchanged` int DEFAULT '0',
  `branch_id` int DEFAULT NULL,
  `batch_id` int DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `bill` (`bill_id`),
  KEY `prod` (`prod_id`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `prod_bill_details`
--

LOCK TABLES `prod_bill_details` WRITE;
/*!40000 ALTER TABLE `prod_bill_details` DISABLE KEYS */;
INSERT INTO `prod_bill_details` VALUES (1,1,1,1.00,200.000,0.000,200.000,150.000,0.000,0,0,NULL,0,1,4),(2,2,1,1.00,200.000,0.000,200.000,150.000,0.000,0,0,NULL,0,1,1),(3,3,1,1.00,200.000,0.000,200.000,150.000,0.000,0,0,NULL,0,1,3),(4,3,1,1.00,200.000,0.000,200.000,150.000,0.000,0,0,NULL,0,1,5),(5,4,1,1.00,200.000,0.000,200.000,150.000,0.000,0,0,NULL,0,1,2),(6,5,1,1.00,200.000,0.000,200.000,150.000,0.000,0,0,NULL,0,1,6);
/*!40000 ALTER TABLE `prod_bill_details` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `prod_bill_due`
--

DROP TABLE IF EXISTS `prod_bill_due`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `prod_bill_due` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `customer_id` int NOT NULL,
  `amount` double(10,3) NOT NULL DEFAULT '0.000',
  `cash_paid` double(10,3) NOT NULL DEFAULT '0.000',
  `bank_paid` double(10,3) NOT NULL DEFAULT '0.000',
  `balance` double(10,3) NOT NULL DEFAULT '0.000',
  `pay_mode` tinyint NOT NULL DEFAULT '1',
  `pay_type` tinyint NOT NULL DEFAULT '0',
  `txn_type` varchar(20) NOT NULL DEFAULT 'COLLECTION',
  `notes` varchar(255) DEFAULT NULL,
  `uid` int NOT NULL,
  `date` date NOT NULL,
  `time` time NOT NULL,
  `branch_id` int DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `prod_bill_due`
--

LOCK TABLES `prod_bill_due` WRITE;
/*!40000 ALTER TABLE `prod_bill_due` DISABLE KEYS */;
/*!40000 ALTER TABLE `prod_bill_due` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `prod_bill_due_collection`
--

DROP TABLE IF EXISTS `prod_bill_due_collection`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `prod_bill_due_collection` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `bill_id` int NOT NULL,
  `balance` double(10,2) DEFAULT NULL,
  `paid` double(10,2) DEFAULT NULL,
  `finalBalance` double(10,2) DEFAULT NULL,
  `mode` int DEFAULT NULL,
  `bankOption` int DEFAULT NULL,
  `uid` int NOT NULL,
  `collectDate` varchar(255) DEFAULT NULL,
  `collectTime` varchar(255) DEFAULT NULL,
  `date` date DEFAULT NULL,
  `time` time DEFAULT NULL,
  `branch_id` int DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `billId` (`bill_id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `prod_bill_due_collection`
--

LOCK TABLES `prod_bill_due_collection` WRITE;
/*!40000 ALTER TABLE `prod_bill_due_collection` DISABLE KEYS */;
/*!40000 ALTER TABLE `prod_bill_due_collection` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `prod_bill_edit_log`
--

DROP TABLE IF EXISTS `prod_bill_edit_log`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `prod_bill_edit_log` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `bill_id` bigint DEFAULT NULL,
  `bill_display` varchar(64) DEFAULT NULL,
  `action` varchar(32) NOT NULL,
  `details` text,
  `uid` bigint DEFAULT NULL,
  `date` date DEFAULT NULL,
  `time` time DEFAULT NULL,
  `branch_id` int DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `idx_edit_log_date` (`date`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `prod_bill_edit_log`
--

LOCK TABLES `prod_bill_edit_log` WRITE;
/*!40000 ALTER TABLE `prod_bill_edit_log` DISABLE KEYS */;
INSERT INTO `prod_bill_edit_log` VALUES (1,1,'26-1','EDIT','Payable 200.00 → 400.00. Cash 200.00 → 400.00. Bank 0.00 → 0.00. Extra disc 0.00 → 0.00. Items before: 1 x1.00 @200.00. Items after: 1 x1.00 @200.00, 1 x1.00 @200.00',1,'2026-09-10','12:15:24',1),(2,1,'26-1','CANCEL','Cancelled. Reason: sum',1,'2026-09-10','12:16:38',1),(3,2,'26-2','EDIT','Payable 200.00 → 200.00. Cash 200.00 → 100.00. Bank 0.00 → 0.00. Extra disc 0.00 → 0.00. Items before: 1 x1.00 @200.00. Items after: 1 x1.00 @200.00',1,'2026-09-10','12:20:18',1),(4,2,'26-2','EDIT','Payable 200.00 → 400.00. Cash 100.00 → 200.00. Bank 0.00 → 0.00. Extra disc 0.00 → 0.00. Items before: 1 x1.00 @200.00. Items after: 1 x1.00 @200.00, 1 x1.00 @200.00',1,'2026-09-10','12:21:03',1),(5,1,'26-1','EDIT','Payable 1000.00 → 1000.00. Cash 1000.00 → 0.00. Bank 0.00 → 1000.00. Extra disc 0.00 → 0.00. Items before: 1 x1.00 @1000.00. Items after: 1 x1.00 @1000.00',1,'2026-10-19','21:54:45',1);
/*!40000 ALTER TABLE `prod_bill_edit_log` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `prod_bill_payment`
--

DROP TABLE IF EXISTS `prod_bill_payment`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `prod_bill_payment` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `bill_id` int NOT NULL,
  `cash` double(10,2) DEFAULT '0.00',
  `bank` double(10,2) DEFAULT '0.00',
  `paymentType` int DEFAULT '0' COMMENT 'prod_bill_payment_type',
  `branch_id` int DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `billid` (`bill_id`),
  KEY `paymentType` (`paymentType`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `prod_bill_payment`
--

LOCK TABLES `prod_bill_payment` WRITE;
/*!40000 ALTER TABLE `prod_bill_payment` DISABLE KEYS */;
INSERT INTO `prod_bill_payment` VALUES (1,1,0.00,200.00,1,1),(2,2,200.00,0.00,0,1),(3,3,0.00,400.00,1,1),(4,4,200.00,0.00,0,1),(5,5,200.00,0.00,0,1);
/*!40000 ALTER TABLE `prod_bill_payment` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `prod_bill_payment_mode`
--

DROP TABLE IF EXISTS `prod_bill_payment_mode`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `prod_bill_payment_mode` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `mode` varchar(255) NOT NULL,
  `is_active` int DEFAULT '1',
  `branch_id` int DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `prod_bill_payment_mode`
--

LOCK TABLES `prod_bill_payment_mode` WRITE;
/*!40000 ALTER TABLE `prod_bill_payment_mode` DISABLE KEYS */;
INSERT INTO `prod_bill_payment_mode` VALUES (1,'cash',1,1),(2,'bank',1,1),(3,'mixed',1,1);
/*!40000 ALTER TABLE `prod_bill_payment_mode` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `prod_bill_payment_type`
--

DROP TABLE IF EXISTS `prod_bill_payment_type`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `prod_bill_payment_type` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `type` varchar(255) NOT NULL,
  `is_active` int DEFAULT '1',
  `branch_id` int DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `prod_bill_payment_type`
--

LOCK TABLES `prod_bill_payment_type` WRITE;
/*!40000 ALTER TABLE `prod_bill_payment_type` DISABLE KEYS */;
INSERT INTO `prod_bill_payment_type` VALUES (0,'CASH',1,1),(1,'UPI',1,1),(2,'DEBIT CARD',1,1),(3,'CREDIT CARD',1,1),(4,'NET BANKING',1,1),(5,'WALLET',1,1),(6,'CHEQUE',1,1);
/*!40000 ALTER TABLE `prod_bill_payment_type` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `prod_bill_payment_type_change`
--

DROP TABLE IF EXISTS `prod_bill_payment_type_change`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `prod_bill_payment_type_change` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `bill_id` int NOT NULL,
  `old_cash_amount` double(10,3) DEFAULT NULL,
  `cash_amount` double(10,3) DEFAULT NULL,
  `old_bank_amount` double(10,3) DEFAULT NULL,
  `bank_amount` double(10,3) DEFAULT NULL,
  `bank_mode` int DEFAULT NULL,
  `uid` int DEFAULT NULL,
  `date_time` datetime DEFAULT NULL,
  `branch_id` int DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `prod_bill_payment_type_change`
--

LOCK TABLES `prod_bill_payment_type_change` WRITE;
/*!40000 ALTER TABLE `prod_bill_payment_type_change` DISABLE KEYS */;
/*!40000 ALTER TABLE `prod_bill_payment_type_change` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `prod_brands`
--

DROP TABLE IF EXISTS `prod_brands`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `prod_brands` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL,
  `date` date NOT NULL,
  `time` time NOT NULL,
  `is_active` int DEFAULT '1',
  `branch_id` int DEFAULT NULL,
  PRIMARY KEY (`id`,`name`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `prod_brands`
--

LOCK TABLES `prod_brands` WRITE;
/*!40000 ALTER TABLE `prod_brands` DISABLE KEYS */;
INSERT INTO `prod_brands` VALUES (1,'Others','2026-12-02','15:51:10',1,1);
/*!40000 ALTER TABLE `prod_brands` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `prod_category`
--

DROP TABLE IF EXISTS `prod_category`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `prod_category` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) DEFAULT NULL,
  `date` date NOT NULL,
  `time` time NOT NULL,
  `is_active` int DEFAULT '1',
  `branch_id` int DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `prod_category`
--

LOCK TABLES `prod_category` WRITE;
/*!40000 ALTER TABLE `prod_category` DISABLE KEYS */;
INSERT INTO `prod_category` VALUES (1,'Slipper','2026-12-02','15:51:06',1,1);
/*!40000 ALTER TABLE `prod_category` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `prod_cheque_allocation`
--

DROP TABLE IF EXISTS `prod_cheque_allocation`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `prod_cheque_allocation` (
  `id` int NOT NULL AUTO_INCREMENT,
  `cheque_id` int NOT NULL,
  `bill_id` int NOT NULL,
  `allocated_amount` double NOT NULL,
  `allocated_date` date DEFAULT NULL,
  `allocated_time` time DEFAULT NULL,
  `due_date` date NOT NULL,
  `credit_days` int DEFAULT '10',
  `status` enum('ALLOCATED','CLEARED','REVERSED','BOUNCED') DEFAULT 'ALLOCATED',
  `cleared_date` date DEFAULT NULL,
  `cleared_time` time DEFAULT NULL,
  `reversed_date` date DEFAULT NULL,
  `reversed_time` time DEFAULT NULL,
  `reversed_by` int DEFAULT NULL,
  `is_reversed` tinyint DEFAULT '0',
  `uid` int NOT NULL,
  `notes` text,
  `branch_id` int DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `idx_cheque` (`cheque_id`),
  KEY `idx_bill` (`bill_id`),
  KEY `idx_status` (`status`),
  KEY `idx_due_date` (`due_date`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `prod_cheque_allocation`
--

LOCK TABLES `prod_cheque_allocation` WRITE;
/*!40000 ALTER TABLE `prod_cheque_allocation` DISABLE KEYS */;
/*!40000 ALTER TABLE `prod_cheque_allocation` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `prod_cheque_events`
--

DROP TABLE IF EXISTS `prod_cheque_events`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `prod_cheque_events` (
  `id` int NOT NULL AUTO_INCREMENT,
  `cheque_id` int NOT NULL,
  `event_type` enum('BOUNCE','EXPIRY','MANUAL_CLEAR') NOT NULL,
  `event_date` date DEFAULT NULL,
  `event_time` time DEFAULT NULL,
  `reason` text,
  `uid` int NOT NULL,
  `branch_id` int DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `idx_cheque` (`cheque_id`),
  KEY `idx_event_type` (`event_type`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `prod_cheque_events`
--

LOCK TABLES `prod_cheque_events` WRITE;
/*!40000 ALTER TABLE `prod_cheque_events` DISABLE KEYS */;
/*!40000 ALTER TABLE `prod_cheque_events` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `prod_cheque_stock`
--

DROP TABLE IF EXISTS `prod_cheque_stock`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `prod_cheque_stock` (
  `id` int NOT NULL AUTO_INCREMENT,
  `customer_id` int NOT NULL,
  `cheque_number` varchar(50) NOT NULL,
  `bank_name` text,
  `status` enum('AVAILABLE','PARTIAL','FULLY_USED','CLEARED','BOUNCED','EXPIRED') DEFAULT 'AVAILABLE',
  `entry_date` date DEFAULT NULL,
  `entry_time` time DEFAULT NULL,
  `uid` int NOT NULL,
  `notes` text,
  `is_active` tinyint DEFAULT '1',
  `branch_id` int DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `idx_customer` (`customer_id`),
  KEY `idx_status` (`status`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `prod_cheque_stock`
--

LOCK TABLES `prod_cheque_stock` WRITE;
/*!40000 ALTER TABLE `prod_cheque_stock` DISABLE KEYS */;
/*!40000 ALTER TABLE `prod_cheque_stock` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `prod_ledger`
--

DROP TABLE IF EXISTS `prod_ledger`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `prod_ledger` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `bill_type` int NOT NULL COMMENT 'FK logical: bill_type.id',
  `bill_id` int NOT NULL DEFAULT '0' COMMENT 'Source row id e.g. prod_bill.id',
  `customer_id` int DEFAULT NULL,
  `supplier_id` int DEFAULT NULL,
  `payment_mode` tinyint NOT NULL DEFAULT '1' COMMENT '1=Cash 2=Bank 3=Mixed',
  `bill_amount` decimal(12,2) NOT NULL DEFAULT '0.00',
  `cash_paid` decimal(12,2) NOT NULL DEFAULT '0.00',
  `bank_paid` decimal(12,2) NOT NULL DEFAULT '0.00',
  `payment_type` tinyint NOT NULL DEFAULT '0' COMMENT 'UPI, card, etc. from configure_payment_type',
  `uid` int NOT NULL,
  `date_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `branch_id` int DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `idx_bill_type_id` (`bill_type`,`bill_id`),
  KEY `idx_customer` (`customer_id`),
  KEY `idx_supplier` (`supplier_id`),
  KEY `idx_date_time` (`date_time`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `prod_ledger`
--

LOCK TABLES `prod_ledger` WRITE;
/*!40000 ALTER TABLE `prod_ledger` DISABLE KEYS */;
INSERT INTO `prod_ledger` VALUES (1,1,1,NULL,NULL,2,200.00,0.00,200.00,1,4,'2026-12-02 15:53:06',1),(2,1,2,NULL,NULL,1,200.00,200.00,0.00,0,4,'2026-12-02 16:16:23',1),(3,1,3,NULL,NULL,2,400.00,0.00,400.00,1,4,'2026-12-04 14:34:51',1),(4,1,4,NULL,NULL,1,200.00,200.00,0.00,0,4,'2026-12-04 14:48:20',1),(5,1,5,NULL,NULL,1,200.00,200.00,0.00,0,4,'2026-12-04 14:52:14',1);
/*!40000 ALTER TABLE `prod_ledger` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `prod_lifecycle`
--

DROP TABLE IF EXISTS `prod_lifecycle`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `prod_lifecycle` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `bill_id` int NOT NULL DEFAULT '0',
  `batch_id` int NOT NULL,
  `product_id` int NOT NULL,
  `stock_in` decimal(10,2) NOT NULL DEFAULT '0.00',
  `stock_out` decimal(10,2) NOT NULL DEFAULT '0.00',
  `stock_now` decimal(10,2) NOT NULL,
  `is_zero_stock_bill` int DEFAULT '0',
  `notes` text,
  `date` date DEFAULT NULL,
  `time` time DEFAULT NULL,
  `uid` int NOT NULL,
  `stock_type` int DEFAULT '1' COMMENT '1=stock 2=noStock',
  `stockAdjType` int DEFAULT '0' COMMENT '1=add 2=remove',
  `branch_id` int DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `batch` (`batch_id`),
  KEY `prod` (`product_id`),
  KEY `uid` (`uid`),
  KEY `stock` (`stockAdjType`),
  KEY `billId` (`bill_id`)
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `prod_lifecycle`
--

LOCK TABLES `prod_lifecycle` WRITE;
/*!40000 ALTER TABLE `prod_lifecycle` DISABLE KEYS */;
INSERT INTO `prod_lifecycle` VALUES (1,0,1,1,1.00,0.00,1.00,0,'WHILE ADD PRODUCT','2026-12-02','15:52:00',4,1,0,1),(2,0,2,1,1.00,0.00,1.00,0,'WHILE ADD PRODUCT','2026-12-02','15:52:00',4,1,0,1),(3,0,3,1,1.00,0.00,1.00,0,'WHILE ADD PRODUCT','2026-12-02','15:52:00',4,1,0,1),(4,0,4,1,1.00,0.00,1.00,0,'WHILE ADD PRODUCT','2026-12-02','15:52:00',4,1,0,1),(5,0,5,1,1.00,0.00,1.00,0,'WHILE ADD PRODUCT','2026-12-02','15:52:00',4,1,0,1),(6,0,6,1,1.00,0.00,1.00,0,'WHILE ADD PRODUCT','2026-12-02','15:52:00',4,1,0,1),(7,1,4,1,0.00,1.00,0.00,0,'WHILE BILLING','2026-12-02','15:53:06',4,1,0,1),(8,2,1,1,0.00,1.00,0.00,0,'WHILE BILLING','2026-12-02','16:16:23',4,1,0,1),(9,3,3,1,0.00,1.00,0.00,0,'WHILE BILLING','2026-12-04','14:34:51',4,1,0,1),(10,3,5,1,0.00,1.00,0.00,0,'WHILE BILLING','2026-12-04','14:34:51',4,1,0,1),(11,4,2,1,0.00,1.00,0.00,0,'WHILE BILLING','2026-12-04','14:48:20',4,1,0,1),(12,5,6,1,0.00,1.00,0.00,0,'WHILE BILLING','2026-12-04','14:52:14',4,1,0,1);
/*!40000 ALTER TABLE `prod_lifecycle` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `prod_order`
--

DROP TABLE IF EXISTS `prod_order`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `prod_order` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `order_no` varchar(255) NOT NULL,
  `table_id` int NOT NULL,
  `is_delivered` int DEFAULT '0',
  `is_billed` int DEFAULT '0',
  `is_cancelled` int DEFAULT '0',
  `date` date DEFAULT NULL,
  `time` time DEFAULT NULL,
  `uid` int NOT NULL,
  `branch_id` int DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `prod_order`
--

LOCK TABLES `prod_order` WRITE;
/*!40000 ALTER TABLE `prod_order` DISABLE KEYS */;
/*!40000 ALTER TABLE `prod_order` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `prod_order_details`
--

DROP TABLE IF EXISTS `prod_order_details`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `prod_order_details` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `order_id` int NOT NULL,
  `prod_id` int NOT NULL,
  `qty` int NOT NULL,
  `price` double(10,3) DEFAULT '0.000',
  `total` double(10,3) DEFAULT '0.000',
  `is_delivered` int DEFAULT '0',
  `branch_id` int DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `prod_order_details`
--

LOCK TABLES `prod_order_details` WRITE;
/*!40000 ALTER TABLE `prod_order_details` DISABLE KEYS */;
/*!40000 ALTER TABLE `prod_order_details` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `prod_product`
--

DROP TABLE IF EXISTS `prod_product`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `prod_product` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL,
  `code` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT '0',
  `category_id` int NOT NULL,
  `brand_id` int NOT NULL,
  `unit_id` int DEFAULT '1',
  `hsn` int DEFAULT NULL,
  `uid` int NOT NULL,
  `date` date DEFAULT NULL,
  `time` time DEFAULT NULL,
  `is_active` int DEFAULT '1',
  `gst` int NOT NULL,
  `branch_id` int DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `cat` (`category_id`),
  KEY `brand` (`brand_id`),
  KEY `uid` (`uid`),
  KEY `unit` (`unit_id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `prod_product`
--

LOCK TABLES `prod_product` WRITE;
/*!40000 ALTER TABLE `prod_product` DISABLE KEYS */;
INSERT INTO `prod_product` VALUES (1,'VKC','vkc001',1,1,1,NULL,4,'2026-12-02','15:52:00',1,0,1);
/*!40000 ALTER TABLE `prod_product` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `prod_product_components`
--

DROP TABLE IF EXISTS `prod_product_components`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `prod_product_components` (
  `id` int NOT NULL AUTO_INCREMENT,
  `product_id` int NOT NULL COMMENT 'Main product ID',
  `component_product_id` int NOT NULL COMMENT 'Component product ID',
  `quantity` decimal(10,2) DEFAULT '1.00' COMMENT 'Quantity needed',
  `created_date` datetime DEFAULT CURRENT_TIMESTAMP,
  `created_by` int DEFAULT NULL,
  `branch_id` int DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `prod` (`product_id`),
  KEY `compo` (`component_product_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `prod_product_components`
--

LOCK TABLES `prod_product_components` WRITE;
/*!40000 ALTER TABLE `prod_product_components` DISABLE KEYS */;
/*!40000 ALTER TABLE `prod_product_components` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `prod_purchase`
--

DROP TABLE IF EXISTS `prod_purchase`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `prod_purchase` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `prno` varchar(25) NOT NULL DEFAULT '',
  `invno` varchar(255) DEFAULT '',
  `invdate` date DEFAULT NULL,
  `total` double(10,2) NOT NULL DEFAULT '0.00',
  `paid` double(10,2) NOT NULL DEFAULT '0.00',
  `balance` double(10,2) DEFAULT '0.00',
  `discount` double(10,2) DEFAULT '0.00',
  `net` double NOT NULL DEFAULT '0',
  `ent_date` date NOT NULL DEFAULT '0001-01-01',
  `ent_time` time NOT NULL DEFAULT '00:00:00',
  `ent_uid` int unsigned NOT NULL DEFAULT '0',
  `ispending` tinyint unsigned DEFAULT '0',
  `pay_type` int unsigned NOT NULL DEFAULT '0',
  `bank_id` int unsigned NOT NULL DEFAULT '0',
  `deal_id` int unsigned DEFAULT '0',
  `remark` varchar(100) NOT NULL DEFAULT '0',
  `is_cancelled` tinyint(1) NOT NULL DEFAULT '0',
  `cancel_date` date DEFAULT '0001-01-01',
  `cancel_time` time DEFAULT '00:00:00',
  `cancel_uid` varchar(10) DEFAULT '0',
  `is_po` tinyint DEFAULT '0',
  `po_status` tinyint DEFAULT '1',
  `pr_id` int DEFAULT NULL,
  `grn_id` int DEFAULT '0',
  `expected_date` date DEFAULT NULL,
  `po_notes` text,
  `offer` text,
  `offer_date` date DEFAULT NULL,
  `lr_no` varchar(255) DEFAULT NULL,
  `lr_date` date DEFAULT NULL,
  `lr_name` varchar(255) DEFAULT NULL,
  `branch_id` int DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `prno` (`prno`),
  KEY `dealer` (`deal_id`),
  KEY `grnid` (`grn_id`),
  KEY `status` (`po_status`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `prod_purchase`
--

LOCK TABLES `prod_purchase` WRITE;
/*!40000 ALTER TABLE `prod_purchase` DISABLE KEYS */;
/*!40000 ALTER TABLE `prod_purchase` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `prod_purchase_counter`
--

DROP TABLE IF EXISTS `prod_purchase_counter`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `prod_purchase_counter` (
  `id` int NOT NULL,
  `last_pr_no` int DEFAULT '0',
  `branch_id` int DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `prod_purchase_counter`
--

LOCK TABLES `prod_purchase_counter` WRITE;
/*!40000 ALTER TABLE `prod_purchase_counter` DISABLE KEYS */;
/*!40000 ALTER TABLE `prod_purchase_counter` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `prod_purchase_details`
--

DROP TABLE IF EXISTS `prod_purchase_details`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `prod_purchase_details` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `prid` int unsigned DEFAULT '0',
  `prods_id` int DEFAULT '0',
  `pack` int DEFAULT '0',
  `qtypack` decimal(10,2) DEFAULT '0.00',
  `quantity` decimal(10,2) unsigned DEFAULT '0.00',
  `free` int unsigned DEFAULT '0',
  `rate` double(10,3) DEFAULT '0.000',
  `mrp` double(10,3) DEFAULT '0.000',
  `totalamt` double(10,3) DEFAULT '0.000',
  `tax` double(10,2) NOT NULL DEFAULT '0.00',
  `tax_amt` double(10,3) DEFAULT '0.000',
  `mrp_vat_amt` double(10,2) DEFAULT '0.00',
  `disc_per` double(10,2) DEFAULT '0.00',
  `disc` double(10,3) DEFAULT '0.000',
  `netamt` double(10,3) DEFAULT '0.000',
  `isinvoicereceived` int unsigned NOT NULL DEFAULT '0',
  `hsn_code` varchar(20) NOT NULL DEFAULT '0',
  `sgst_per` double(10,2) NOT NULL DEFAULT '0.00',
  `cgst_per` double(10,2) NOT NULL DEFAULT '0.00',
  `igst_per` double(10,2) NOT NULL DEFAULT '0.00',
  `sgst_amt` double(10,2) NOT NULL DEFAULT '0.00',
  `cgst_amt` double(10,2) NOT NULL DEFAULT '0.00',
  `igst_amt` double(10,2) NOT NULL DEFAULT '0.00',
  `unitrate` double(10,3) DEFAULT '0.000',
  `unitmrp` double(10,3) DEFAULT '0.000',
  `ordered_qty` int DEFAULT '0',
  `received_qty` int DEFAULT '0',
  `pending_qty` int DEFAULT '0',
  `is_fully_received` tinyint DEFAULT '0',
  `is_cancelled` tinyint(1) NOT NULL DEFAULT '0' COMMENT '1 = this item was cancelled',
  `branch_id` int DEFAULT NULL,
  `batch_id` int DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `prid` (`prid`),
  KEY `prod` (`prods_id`),
  KEY `fullyreceive` (`is_fully_received`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `prod_purchase_details`
--

LOCK TABLES `prod_purchase_details` WRITE;
/*!40000 ALTER TABLE `prod_purchase_details` DISABLE KEYS */;
/*!40000 ALTER TABLE `prod_purchase_details` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `prod_purchase_edit_log`
--

DROP TABLE IF EXISTS `prod_purchase_edit_log`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `prod_purchase_edit_log` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `purchase_id` int NOT NULL,
  `purchase_detail_id` int NOT NULL,
  `product_id` int NOT NULL,
  `edit_type` enum('price_edit','cancel') NOT NULL,
  `old_rate` double DEFAULT NULL,
  `new_rate` double DEFAULT NULL,
  `old_mrp` double DEFAULT NULL,
  `new_mrp` double DEFAULT NULL,
  `qty` double DEFAULT NULL,
  `reason` text,
  `uid` int NOT NULL,
  `date_time` datetime DEFAULT NULL,
  `branch_id` int DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `purchase_id` (`purchase_id`),
  KEY `product_id` (`product_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `prod_purchase_edit_log`
--

LOCK TABLES `prod_purchase_edit_log` WRITE;
/*!40000 ALTER TABLE `prod_purchase_edit_log` DISABLE KEYS */;
/*!40000 ALTER TABLE `prod_purchase_edit_log` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `prod_purchase_entry_details_link`
--

DROP TABLE IF EXISTS `prod_purchase_entry_details_link`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `prod_purchase_entry_details_link` (
  `id` int NOT NULL AUTO_INCREMENT,
  `link_id` int NOT NULL,
  `po_detail_id` bigint unsigned NOT NULL,
  `pe_detail_id` bigint unsigned NOT NULL,
  `quantity_received` int NOT NULL,
  `branch_id` int DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `prod_purchase_entry_details_link`
--

LOCK TABLES `prod_purchase_entry_details_link` WRITE;
/*!40000 ALTER TABLE `prod_purchase_entry_details_link` DISABLE KEYS */;
/*!40000 ALTER TABLE `prod_purchase_entry_details_link` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `prod_purchase_entry_link`
--

DROP TABLE IF EXISTS `prod_purchase_entry_link`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `prod_purchase_entry_link` (
  `id` int NOT NULL AUTO_INCREMENT,
  `po_id` bigint unsigned NOT NULL,
  `pe_id` bigint unsigned NOT NULL,
  `receipt_no` varchar(50) DEFAULT NULL,
  `receipt_date` date DEFAULT NULL,
  `received_by` int DEFAULT NULL,
  `notes` text,
  `created_date` date NOT NULL,
  `created_time` time NOT NULL,
  `uid` int NOT NULL,
  `branch_id` int DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `prod_purchase_entry_link`
--

LOCK TABLES `prod_purchase_entry_link` WRITE;
/*!40000 ALTER TABLE `prod_purchase_entry_link` DISABLE KEYS */;
/*!40000 ALTER TABLE `prod_purchase_entry_link` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `prod_purchase_order_counter`
--

DROP TABLE IF EXISTS `prod_purchase_order_counter`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `prod_purchase_order_counter` (
  `id` int NOT NULL DEFAULT '1',
  `last_po_no` int DEFAULT '0',
  `branch_id` int DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `prod_purchase_order_counter`
--

LOCK TABLES `prod_purchase_order_counter` WRITE;
/*!40000 ALTER TABLE `prod_purchase_order_counter` DISABLE KEYS */;
/*!40000 ALTER TABLE `prod_purchase_order_counter` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `prod_purchase_request`
--

DROP TABLE IF EXISTS `prod_purchase_request`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `prod_purchase_request` (
  `id` int NOT NULL AUTO_INCREMENT,
  `req_no` varchar(50) NOT NULL COMMENT 'REQ1, REQ2, REQ3...',
  `req_date` date NOT NULL,
  `req_time` time NOT NULL,
  `deal_id` int DEFAULT NULL COMMENT 'Supplier ID - can be null for TBD supplier',
  `total` decimal(15,2) DEFAULT '0.00' COMMENT 'Total request amount',
  `pr_status` tinyint DEFAULT '1' COMMENT '1=Draft, 2=Submitted, 3=Approved, 4=Rejected, 5=Converted to PO',
  `notes` text COMMENT 'Request notes/justification',
  `requested_by` int NOT NULL COMMENT 'User ID who created the request',
  `approver_id` int DEFAULT NULL COMMENT 'User ID who approved/rejected - for future multi-level approval',
  `approved_date` date DEFAULT NULL COMMENT 'Approval date',
  `approved_time` time DEFAULT NULL COMMENT 'Approval time',
  `approval_notes` text COMMENT 'Approval/rejection notes',
  `po_id` int DEFAULT NULL COMMENT 'Link to PO if converted',
  `is_cancelled` tinyint DEFAULT '0' COMMENT '0=Active, 1=Cancelled',
  `ent_date` date NOT NULL,
  `ent_time` time NOT NULL,
  `ent_uid` int NOT NULL COMMENT 'Entry user ID',
  `branch_id` int DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `req_no` (`req_no`),
  KEY `deal` (`deal_id`),
  KEY `status` (`pr_status`),
  KEY `po` (`po_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='Purchase Request Header';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `prod_purchase_request`
--

LOCK TABLES `prod_purchase_request` WRITE;
/*!40000 ALTER TABLE `prod_purchase_request` DISABLE KEYS */;
/*!40000 ALTER TABLE `prod_purchase_request` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `prod_purchase_request_counter`
--

DROP TABLE IF EXISTS `prod_purchase_request_counter`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `prod_purchase_request_counter` (
  `id` int NOT NULL DEFAULT '1',
  `last_req_no` int DEFAULT '0',
  `branch_id` int DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `prod_purchase_request_counter`
--

LOCK TABLES `prod_purchase_request_counter` WRITE;
/*!40000 ALTER TABLE `prod_purchase_request_counter` DISABLE KEYS */;
/*!40000 ALTER TABLE `prod_purchase_request_counter` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `prod_purchase_request_details`
--

DROP TABLE IF EXISTS `prod_purchase_request_details`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `prod_purchase_request_details` (
  `id` int NOT NULL AUTO_INCREMENT,
  `pr_id` int NOT NULL COMMENT 'Foreign key to prod_purchase_request',
  `prods_id` int NOT NULL COMMENT 'Product ID',
  `pack` int DEFAULT '1' COMMENT 'Number of packs',
  `qtypack` int DEFAULT '1' COMMENT 'Quantity per pack',
  `quantity` int NOT NULL COMMENT 'Total quantity requested',
  `free` int DEFAULT '0' COMMENT 'Free quantity expected',
  `rate` decimal(15,2) DEFAULT '0.00' COMMENT 'Expected cost per unit',
  `mrp` decimal(15,2) DEFAULT '0.00' COMMENT 'Expected MRP',
  `total` decimal(15,2) DEFAULT '0.00' COMMENT 'Line total',
  `tax` decimal(5,2) DEFAULT '0.00' COMMENT 'Tax percentage',
  `tax_amt` decimal(15,2) DEFAULT '0.00' COMMENT 'Tax amount',
  `disc_per` decimal(5,2) DEFAULT '0.00' COMMENT 'Discount percentage',
  `disc_amt` decimal(15,2) DEFAULT '0.00' COMMENT 'Discount amount',
  `net` decimal(15,2) DEFAULT '0.00' COMMENT 'Net amount',
  `notes` text COMMENT 'Item notes',
  `branch_id` int DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `idx_pr_id` (`pr_id`),
  KEY `idx_prods_id` (`prods_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='Purchase Request Line Items';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `prod_purchase_request_details`
--

LOCK TABLES `prod_purchase_request_details` WRITE;
/*!40000 ALTER TABLE `prod_purchase_request_details` DISABLE KEYS */;
/*!40000 ALTER TABLE `prod_purchase_request_details` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `prod_purchase_return`
--

DROP TABLE IF EXISTS `prod_purchase_return`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `prod_purchase_return` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `return_no` varchar(50) DEFAULT NULL,
  `purchase_id` int NOT NULL,
  `supplier_id` int DEFAULT NULL,
  `total` double DEFAULT '0',
  `notes` text,
  `uid` int NOT NULL,
  `date_time` datetime DEFAULT NULL,
  `branch_id` int DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `purchase_id` (`purchase_id`),
  KEY `supplier_id` (`supplier_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `prod_purchase_return`
--

LOCK TABLES `prod_purchase_return` WRITE;
/*!40000 ALTER TABLE `prod_purchase_return` DISABLE KEYS */;
/*!40000 ALTER TABLE `prod_purchase_return` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `prod_purchase_return_details`
--

DROP TABLE IF EXISTS `prod_purchase_return_details`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `prod_purchase_return_details` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `return_id` int NOT NULL,
  `purchase_detail_id` int NOT NULL,
  `product_id` int NOT NULL,
  `qty` double DEFAULT '0',
  `rate` double DEFAULT '0',
  `total` double DEFAULT '0',
  `uid` int NOT NULL,
  `date_time` datetime DEFAULT NULL,
  `branch_id` int DEFAULT NULL,
  `batch_id` int DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `return_id` (`return_id`),
  KEY `purchase_detail_id` (`purchase_detail_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `prod_purchase_return_details`
--

LOCK TABLES `prod_purchase_return_details` WRITE;
/*!40000 ALTER TABLE `prod_purchase_return_details` DISABLE KEYS */;
/*!40000 ALTER TABLE `prod_purchase_return_details` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `prod_purchase_supplier_payment`
--

DROP TABLE IF EXISTS `prod_purchase_supplier_payment`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `prod_purchase_supplier_payment` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `prid` int NOT NULL,
  `deal_id` int NOT NULL,
  `total` double(10,2) DEFAULT NULL,
  `paid` double(10,2) DEFAULT NULL,
  `balance` double(10,2) DEFAULT NULL,
  `is_active` int DEFAULT NULL,
  `branch_id` int DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `prid` (`prid`),
  KEY `deal` (`deal_id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `prod_purchase_supplier_payment`
--

LOCK TABLES `prod_purchase_supplier_payment` WRITE;
/*!40000 ALTER TABLE `prod_purchase_supplier_payment` DISABLE KEYS */;
/*!40000 ALTER TABLE `prod_purchase_supplier_payment` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `prod_purchase_supplier_payment_details`
--

DROP TABLE IF EXISTS `prod_purchase_supplier_payment_details`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `prod_purchase_supplier_payment_details` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `supPayId` int NOT NULL,
  `payable` double(10,2) DEFAULT NULL,
  `paid` double(10,2) DEFAULT NULL,
  `balance` double(10,2) DEFAULT NULL,
  `pay_type` int DEFAULT NULL,
  `pay_mode` int DEFAULT '0',
  `uid` int DEFAULT NULL,
  `notes` text,
  `date` date DEFAULT NULL,
  `time` time DEFAULT NULL,
  `branch_id` int DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `payId` (`supPayId`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `prod_purchase_supplier_payment_details`
--

LOCK TABLES `prod_purchase_supplier_payment_details` WRITE;
/*!40000 ALTER TABLE `prod_purchase_supplier_payment_details` DISABLE KEYS */;
/*!40000 ALTER TABLE `prod_purchase_supplier_payment_details` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `prod_quotation`
--

DROP TABLE IF EXISTS `prod_quotation`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `prod_quotation` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `bill_display` varchar(255) NOT NULL,
  `total` double(10,3) DEFAULT '0.000',
  `prodDisc` double(10,3) DEFAULT '0.000',
  `extraDisc` double(10,3) DEFAULT '0.000',
  `payable` double(10,3) DEFAULT '0.000',
  `is_billed` int DEFAULT '0',
  `is_cancelled` int DEFAULT '0',
  `cusName` varchar(255) DEFAULT NULL,
  `cusPhn` varchar(255) DEFAULT NULL,
  `customerId` int DEFAULT NULL,
  `date` date DEFAULT NULL,
  `time` time DEFAULT NULL,
  `uid` int DEFAULT NULL,
  `is_tax_bill` tinyint NOT NULL DEFAULT '1',
  `is_commission` tinyint NOT NULL DEFAULT '0',
  `branch_id` int DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `prod_quotation`
--

LOCK TABLES `prod_quotation` WRITE;
/*!40000 ALTER TABLE `prod_quotation` DISABLE KEYS */;
/*!40000 ALTER TABLE `prod_quotation` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `prod_quotation_details`
--

DROP TABLE IF EXISTS `prod_quotation_details`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `prod_quotation_details` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `quot_id` int NOT NULL,
  `prod_id` int NOT NULL,
  `qty` decimal(10,2) NOT NULL,
  `price` double(10,3) NOT NULL,
  `disc` double(10,3) DEFAULT NULL,
  `total` double(10,3) DEFAULT NULL,
  `gst` int DEFAULT NULL,
  `is_cancelled` int DEFAULT NULL,
  `branch_id` int DEFAULT NULL,
  `batch_id` int DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `prod_quotation_details`
--

LOCK TABLES `prod_quotation_details` WRITE;
/*!40000 ALTER TABLE `prod_quotation_details` DISABLE KEYS */;
/*!40000 ALTER TABLE `prod_quotation_details` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `prod_stock_adjustment`
--

DROP TABLE IF EXISTS `prod_stock_adjustment`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `prod_stock_adjustment` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `product_id` int NOT NULL,
  `batch_id` int NOT NULL,
  `stockType` int NOT NULL COMMENT '1=add 2=minus',
  `stock` decimal(10,2) NOT NULL,
  `date` date DEFAULT NULL,
  `time` time DEFAULT NULL,
  `notes` text,
  `uid` int NOT NULL,
  `branch_id` int DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `prod` (`product_id`),
  KEY `batch` (`batch_id`),
  KEY `stock` (`stockType`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `prod_stock_adjustment`
--

LOCK TABLES `prod_stock_adjustment` WRITE;
/*!40000 ALTER TABLE `prod_stock_adjustment` DISABLE KEYS */;
/*!40000 ALTER TABLE `prod_stock_adjustment` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `prod_stock_totals`
--

DROP TABLE IF EXISTS `prod_stock_totals`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `prod_stock_totals` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `prods_id` int unsigned NOT NULL DEFAULT '0',
  `stock` decimal(10,2) unsigned NOT NULL DEFAULT '0.00',
  `rack` char(1) NOT NULL DEFAULT '',
  `shelf` int NOT NULL DEFAULT '0',
  `userlog` text,
  `extra1` tinyint unsigned DEFAULT '0',
  `extra2` tinyint unsigned DEFAULT '0',
  `branch_id` int DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `store_id_index` (`prods_id`),
  KEY `stock` (`stock`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `prod_stock_totals`
--

LOCK TABLES `prod_stock_totals` WRITE;
/*!40000 ALTER TABLE `prod_stock_totals` DISABLE KEYS */;
/*!40000 ALTER TABLE `prod_stock_totals` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `prod_supplier`
--

DROP TABLE IF EXISTS `prod_supplier`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `prod_supplier` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL,
  `phone_number` varchar(255) DEFAULT NULL,
  `description` varchar(255) DEFAULT NULL,
  `date` date DEFAULT NULL,
  `time` time DEFAULT NULL,
  `is_active` int DEFAULT '1',
  `gstin` varchar(255) DEFAULT NULL,
  `is_gst` int DEFAULT '0',
  `branch_id` int DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `prod_supplier`
--

LOCK TABLES `prod_supplier` WRITE;
/*!40000 ALTER TABLE `prod_supplier` DISABLE KEYS */;
/*!40000 ALTER TABLE `prod_supplier` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `prod_supplier_cheque_allocation`
--

DROP TABLE IF EXISTS `prod_supplier_cheque_allocation`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `prod_supplier_cheque_allocation` (
  `id` int NOT NULL AUTO_INCREMENT,
  `cheque_id` int NOT NULL,
  `purchase_id` int NOT NULL,
  `allocated_amount` decimal(10,2) NOT NULL,
  `allocated_date` date NOT NULL,
  `allocated_time` time NOT NULL,
  `allocated_uid` int NOT NULL,
  `due_date` date DEFAULT NULL,
  `credit_days` int DEFAULT '10',
  `status` varchar(20) NOT NULL DEFAULT 'ALLOCATED',
  `cleared_date` date DEFAULT NULL,
  `cleared_time` time DEFAULT NULL,
  `cleared_uid` int DEFAULT NULL,
  `is_reversed` tinyint(1) DEFAULT '0',
  `reversed_date` date DEFAULT NULL,
  `reversed_time` time DEFAULT NULL,
  `reversed_uid` int DEFAULT NULL,
  `is_active` tinyint(1) DEFAULT '1',
  `branch_id` int DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `idx_cheque` (`cheque_id`),
  KEY `idx_purchase` (`purchase_id`),
  KEY `idx_status` (`status`),
  KEY `idx_active` (`is_active`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `prod_supplier_cheque_allocation`
--

LOCK TABLES `prod_supplier_cheque_allocation` WRITE;
/*!40000 ALTER TABLE `prod_supplier_cheque_allocation` DISABLE KEYS */;
/*!40000 ALTER TABLE `prod_supplier_cheque_allocation` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `prod_supplier_cheque_events`
--

DROP TABLE IF EXISTS `prod_supplier_cheque_events`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `prod_supplier_cheque_events` (
  `id` int NOT NULL AUTO_INCREMENT,
  `cheque_id` int NOT NULL,
  `event_type` varchar(20) NOT NULL,
  `event_date` date NOT NULL,
  `event_time` time NOT NULL,
  `event_uid` int NOT NULL,
  `reason` text,
  `branch_id` int DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `idx_cheque` (`cheque_id`),
  KEY `idx_event_type` (`event_type`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `prod_supplier_cheque_events`
--

LOCK TABLES `prod_supplier_cheque_events` WRITE;
/*!40000 ALTER TABLE `prod_supplier_cheque_events` DISABLE KEYS */;
/*!40000 ALTER TABLE `prod_supplier_cheque_events` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `prod_supplier_cheque_stock`
--

DROP TABLE IF EXISTS `prod_supplier_cheque_stock`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `prod_supplier_cheque_stock` (
  `id` int NOT NULL AUTO_INCREMENT,
  `supplier_id` int NOT NULL,
  `cheque_number` varchar(255) NOT NULL,
  `bank_name` text,
  `entry_date` date NOT NULL,
  `entry_time` time NOT NULL,
  `entry_uid` int NOT NULL,
  `status` varchar(20) NOT NULL DEFAULT 'AVAILABLE',
  `is_active` tinyint(1) DEFAULT '1',
  `branch_id` int DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `idx_supplier` (`supplier_id`),
  KEY `idx_status` (`status`),
  KEY `idx_active` (`is_active`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `prod_supplier_cheque_stock`
--

LOCK TABLES `prod_supplier_cheque_stock` WRITE;
/*!40000 ALTER TABLE `prod_supplier_cheque_stock` DISABLE KEYS */;
/*!40000 ALTER TABLE `prod_supplier_cheque_stock` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `prod_supplier_due`
--

DROP TABLE IF EXISTS `prod_supplier_due`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `prod_supplier_due` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `supplier_id` int NOT NULL,
  `amount` decimal(12,2) NOT NULL DEFAULT '0.00',
  `cash_paid` decimal(12,2) NOT NULL DEFAULT '0.00',
  `bank_paid` decimal(12,2) NOT NULL DEFAULT '0.00',
  `balance` decimal(12,2) NOT NULL DEFAULT '0.00',
  `pay_mode` tinyint NOT NULL DEFAULT '1',
  `pay_type` tinyint NOT NULL DEFAULT '0',
  `txn_type` varchar(20) NOT NULL DEFAULT 'COLLECTION',
  `notes` varchar(255) DEFAULT NULL,
  `uid` int NOT NULL,
  `date` date NOT NULL,
  `time` time NOT NULL,
  `branch_id` int DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `idx_supplier` (`supplier_id`),
  KEY `idx_txn_type` (`txn_type`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `prod_supplier_due`
--

LOCK TABLES `prod_supplier_due` WRITE;
/*!40000 ALTER TABLE `prod_supplier_due` DISABLE KEYS */;
/*!40000 ALTER TABLE `prod_supplier_due` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `prod_units`
--

DROP TABLE IF EXISTS `prod_units`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `prod_units` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) DEFAULT NULL,
  `convertion_unit` varchar(255) DEFAULT NULL,
  `convertion_calculation` decimal(10,2) DEFAULT NULL,
  `is_active` int DEFAULT '1',
  `branch_id` int DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `prod_units`
--

LOCK TABLES `prod_units` WRITE;
/*!40000 ALTER TABLE `prod_units` DISABLE KEYS */;
INSERT INTO `prod_units` VALUES (1,'NOS',NULL,NULL,1,1),(2,'Gram',NULL,NULL,1,1),(3,'KG',NULL,NULL,1,1),(4,'Meter',NULL,NULL,1,1),(5,'length','Feet',20.00,1,1),(6,'NOS',NULL,NULL,1,2);
/*!40000 ALTER TABLE `prod_units` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sales_area`
--

DROP TABLE IF EXISTS `sales_area`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sales_area` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL,
  `is_active` int DEFAULT NULL,
  `created_date` datetime DEFAULT NULL,
  `branch_id` int DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sales_area`
--

LOCK TABLES `sales_area` WRITE;
/*!40000 ALTER TABLE `sales_area` DISABLE KEYS */;
/*!40000 ALTER TABLE `sales_area` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sales_man`
--

DROP TABLE IF EXISTS `sales_man`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sales_man` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL,
  `is_active` int DEFAULT '1',
  `created_date` datetime DEFAULT NULL,
  `branch_id` int DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sales_man`
--

LOCK TABLES `sales_man` WRITE;
/*!40000 ALTER TABLE `sales_man` DISABLE KEYS */;
/*!40000 ALTER TABLE `sales_man` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `special_permission`
--

DROP TABLE IF EXISTS `special_permission`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `special_permission` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `content` varchar(255) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `special_permission`
--

LOCK TABLES `special_permission` WRITE;
/*!40000 ALTER TABLE `special_permission` DISABLE KEYS */;
INSERT INTO `special_permission` VALUES (1,'allow to Zero stock billing ');
/*!40000 ALTER TABLE `special_permission` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `supplier_account`
--

DROP TABLE IF EXISTS `supplier_account`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `supplier_account` (
  `id` int NOT NULL AUTO_INCREMENT,
  `supplier_id` int NOT NULL,
  `advance` decimal(12,2) NOT NULL DEFAULT '0.00',
  `balance` decimal(12,2) NOT NULL DEFAULT '0.00',
  `branch_id` int DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_supplier` (`supplier_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `supplier_account`
--

LOCK TABLES `supplier_account` WRITE;
/*!40000 ALTER TABLE `supplier_account` DISABLE KEYS */;
/*!40000 ALTER TABLE `supplier_account` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `user_modules`
--

DROP TABLE IF EXISTS `user_modules`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `user_modules` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `module_name` varchar(255) NOT NULL,
  `is_group` int NOT NULL DEFAULT '1',
  `group_id` int NOT NULL DEFAULT '0',
  `is_active` int NOT NULL DEFAULT '1',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=200 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `user_modules`
--

LOCK TABLES `user_modules` WRITE;
/*!40000 ALTER TABLE `user_modules` DISABLE KEYS */;
INSERT INTO `user_modules` VALUES (1,'Billing',1,0,1),(2,'Master',1,0,1),(3,'Stock Reports',1,0,1),(4,'User management',1,0,1),(5,'Inventory',1,0,1),(6,'Sales Reports',1,0,1),(7,'Admin',1,0,1),(8,'Statistics',1,0,1),(10,'Credit Management',1,0,1),(11,'Order list',1,0,1),(12,'Expense',1,0,1),(101,'Category',0,2,1),(102,'Brands',0,2,1),(103,'Product',0,2,1),(104,'Config Product Material',0,2,1),(105,'Product Master',0,2,1),(106,'Stock Management',0,2,1),(107,'Customers',0,2,1),(108,'Cafe Tables',0,2,1),(109,'Units',0,2,1),(110,'Bar Code',0,2,1),(111,'Supplier',0,5,1),(112,'Purchase Entry',0,5,1),(113,'Purchase Return',0,5,1),(114,'Purchase Report',0,5,1),(115,'Purchase Return Report',0,5,1),(116,'Supplier Payment Report',0,5,1),(117,'Profit Analysis Report',0,8,1),(118,'Dashboard',0,8,1),(119,'Category Sales Statistics',0,8,1),(120,'Product Analysis Report',0,8,1),(121,'Current Stock',0,3,1),(122,'Zero Stock Report',0,3,1),(123,'Product Transaction',0,3,1),(124,'Stock Adjustment',0,3,1),(125,'Sales Report',0,6,1),(126,'Sales by Category',0,6,1),(127,'Sales by Department',0,6,1),(128,'Sales by Product',0,6,1),(129,'Sales by Customer',0,6,1),(130,'Sales by Attender',0,6,1),(131,'Day Book',0,6,1),(132,'Commission Report',0,6,1),(133,'GSTR-1',0,6,1),(134,'Sales Summary',0,6,1),(135,'Bill Wise Sales GST',0,6,1),(136,'Item Wise Sales GST',0,6,1),(137,'HSN Sales GST',0,6,1),(138,'Purchase GST',0,6,1),(139,'Purchase GST Summary',0,6,1),(140,'Customers Balance',0,10,1),(141,'Supplier Payment',0,10,1),(142,'Create User',0,4,1),(143,'Module Permission',0,4,1),(144,'Special Permission',0,4,1),(145,'Attender Management',0,4,1),(146,'User Discount',0,4,1),(147,'Company Details',0,7,1),(148,'Edit Bill',0,7,1),(149,'Edit Log',0,7,1),(150,'Exchange',0,7,1),(151,'Exchange & Return Report',0,7,1),(152,'Expense Type',0,12,1),(153,'Expense Entry',0,12,1),(154,'Expense Report',0,12,1);
/*!40000 ALTER TABLE `user_modules` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `user_permission`
--

DROP TABLE IF EXISTS `user_permission`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `user_permission` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `module_id` int NOT NULL,
  `uid` int NOT NULL,
  `date` date DEFAULT NULL,
  `time` time DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `mod` (`module_id`),
  KEY `uid` (`uid`)
) ENGINE=InnoDB AUTO_INCREMENT=709 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `user_permission`
--

LOCK TABLES `user_permission` WRITE;
/*!40000 ALTER TABLE `user_permission` DISABLE KEYS */;
INSERT INTO `user_permission` VALUES (260,1,1,'2026-11-30','21:34:48'),(261,3,1,'2026-11-30','21:34:48'),(262,4,1,'2026-11-30','21:34:48'),(263,5,1,'2026-11-30','21:34:48'),(264,6,1,'2026-11-30','21:34:48'),(265,7,1,'2026-11-30','21:34:48'),(266,8,1,'2026-11-30','21:34:48'),(267,9,1,'2026-11-30','21:34:48'),(268,10,1,'2026-11-30','21:34:48'),(269,11,1,'2026-11-30','21:34:48'),(270,12,1,'2026-11-30','21:34:48'),(271,101,1,'2026-11-30','21:34:48'),(272,102,1,'2026-11-30','21:34:48'),(273,103,1,'2026-11-30','21:34:48'),(274,104,1,'2026-11-30','21:34:48'),(275,105,1,'2026-11-30','21:34:48'),(276,106,1,'2026-11-30','21:34:48'),(277,107,1,'2026-11-30','21:34:48'),(278,109,1,'2026-11-30','21:34:48'),(279,110,1,'2026-11-30','21:34:48'),(280,121,1,'2026-11-30','21:34:48'),(281,122,1,'2026-11-30','21:34:48'),(282,123,1,'2026-11-30','21:34:48'),(283,124,1,'2026-11-30','21:34:48'),(284,142,1,'2026-11-30','21:34:48'),(285,143,1,'2026-11-30','21:34:48'),(286,144,1,'2026-11-30','21:34:48'),(287,145,1,'2026-11-30','21:34:48'),(288,146,1,'2026-11-30','21:34:48'),(289,111,1,'2026-11-30','21:34:48'),(290,112,1,'2026-11-30','21:34:48'),(291,113,1,'2026-11-30','21:34:48'),(292,114,1,'2026-11-30','21:34:48'),(293,115,1,'2026-11-30','21:34:48'),(294,116,1,'2026-11-30','21:34:48'),(295,125,1,'2026-11-30','21:34:48'),(296,126,1,'2026-11-30','21:34:48'),(297,127,1,'2026-11-30','21:34:48'),(298,128,1,'2026-11-30','21:34:48'),(299,129,1,'2026-11-30','21:34:48'),(300,130,1,'2026-11-30','21:34:48'),(301,131,1,'2026-11-30','21:34:48'),(302,132,1,'2026-11-30','21:34:48'),(303,133,1,'2026-11-30','21:34:48'),(304,134,1,'2026-11-30','21:34:48'),(305,135,1,'2026-11-30','21:34:48'),(306,136,1,'2026-11-30','21:34:48'),(307,137,1,'2026-11-30','21:34:48'),(308,138,1,'2026-11-30','21:34:48'),(309,139,1,'2026-11-30','21:34:48'),(310,147,1,'2026-11-30','21:34:48'),(311,148,1,'2026-11-30','21:34:48'),(312,149,1,'2026-11-30','21:34:48'),(313,150,1,'2026-11-30','21:34:48'),(314,151,1,'2026-11-30','21:34:48'),(315,117,1,'2026-11-30','21:34:48'),(316,118,1,'2026-11-30','21:34:48'),(317,119,1,'2026-11-30','21:34:48'),(318,120,1,'2026-11-30','21:34:48'),(319,140,1,'2026-11-30','21:34:48'),(320,141,1,'2026-11-30','21:34:48'),(321,152,1,'2026-11-30','21:34:48'),(322,153,1,'2026-11-30','21:34:48'),(323,154,1,'2026-11-30','21:34:48'),(324,2,1,'2026-11-30','21:34:48'),(602,1,5,'2026-12-01','16:01:50'),(603,3,5,'2026-12-01','16:01:50'),(604,4,5,'2026-12-01','16:01:50'),(605,5,5,'2026-12-01','16:01:50'),(606,6,5,'2026-12-01','16:01:50'),(607,7,5,'2026-12-01','16:01:50'),(608,8,5,'2026-12-01','16:01:50'),(609,9,5,'2026-12-01','16:01:50'),(610,10,5,'2026-12-01','16:01:50'),(611,11,5,'2026-12-01','16:01:50'),(612,12,5,'2026-12-01','16:01:50'),(613,101,5,'2026-12-01','16:01:50'),(614,102,5,'2026-12-01','16:01:50'),(615,103,5,'2026-12-01','16:01:50'),(616,104,5,'2026-12-01','16:01:50'),(617,105,5,'2026-12-01','16:01:50'),(618,106,5,'2026-12-01','16:01:50'),(619,107,5,'2026-12-01','16:01:50'),(620,109,5,'2026-12-01','16:01:50'),(621,110,5,'2026-12-01','16:01:50'),(622,121,5,'2026-12-01','16:01:50'),(623,122,5,'2026-12-01','16:01:50'),(624,123,5,'2026-12-01','16:01:50'),(625,124,5,'2026-12-01','16:01:50'),(626,142,5,'2026-12-01','16:01:50'),(627,143,5,'2026-12-01','16:01:50'),(628,144,5,'2026-12-01','16:01:50'),(629,145,5,'2026-12-01','16:01:50'),(630,146,5,'2026-12-01','16:01:50'),(631,111,5,'2026-12-01','16:01:50'),(632,112,5,'2026-12-01','16:01:50'),(633,113,5,'2026-12-01','16:01:50'),(634,114,5,'2026-12-01','16:01:50'),(635,115,5,'2026-12-01','16:01:50'),(636,116,5,'2026-12-01','16:01:50'),(637,125,5,'2026-12-01','16:01:50'),(638,126,5,'2026-12-01','16:01:50'),(639,127,5,'2026-12-01','16:01:50'),(640,128,5,'2026-12-01','16:01:50'),(641,129,5,'2026-12-01','16:01:50'),(642,130,5,'2026-12-01','16:01:50'),(643,131,5,'2026-12-01','16:01:50'),(644,132,5,'2026-12-01','16:01:50'),(645,133,5,'2026-12-01','16:01:50'),(646,134,5,'2026-12-01','16:01:50'),(647,135,5,'2026-12-01','16:01:50'),(648,136,5,'2026-12-01','16:01:50'),(649,137,5,'2026-12-01','16:01:50'),(650,138,5,'2026-12-01','16:01:50'),(651,139,5,'2026-12-01','16:01:50'),(652,147,5,'2026-12-01','16:01:50'),(653,148,5,'2026-12-01','16:01:50'),(654,149,5,'2026-12-01','16:01:50'),(655,150,5,'2026-12-01','16:01:50'),(656,151,5,'2026-12-01','16:01:50'),(657,117,5,'2026-12-01','16:01:50'),(658,118,5,'2026-12-01','16:01:50'),(659,119,5,'2026-12-01','16:01:50'),(660,120,5,'2026-12-01','16:01:50'),(661,140,5,'2026-12-01','16:01:50'),(662,141,5,'2026-12-01','16:01:50'),(663,152,5,'2026-12-01','16:01:50'),(664,153,5,'2026-12-01','16:01:50'),(665,154,5,'2026-12-01','16:01:50'),(666,2,5,'2026-12-01','16:01:50'),(667,1,4,'2026-12-02','15:47:01'),(668,101,4,'2026-12-02','15:47:01'),(669,102,4,'2026-12-02','15:47:01'),(670,103,4,'2026-12-02','15:47:01'),(671,105,4,'2026-12-02','15:47:01'),(672,106,4,'2026-12-02','15:47:01'),(673,107,4,'2026-12-02','15:47:01'),(674,110,4,'2026-12-02','15:47:01'),(675,2,4,'2026-12-02','15:47:01'),(676,121,4,'2026-12-02','15:47:01'),(677,122,4,'2026-12-02','15:47:01'),(678,123,4,'2026-12-02','15:47:01'),(679,124,4,'2026-12-02','15:47:01'),(680,3,4,'2026-12-02','15:47:01'),(681,111,4,'2026-12-02','15:47:01'),(682,112,4,'2026-12-02','15:47:01'),(683,113,4,'2026-12-02','15:47:01'),(684,114,4,'2026-12-02','15:47:01'),(685,115,4,'2026-12-02','15:47:01'),(686,116,4,'2026-12-02','15:47:01'),(687,5,4,'2026-12-02','15:47:01'),(688,117,4,'2026-12-02','15:47:01'),(689,118,4,'2026-12-02','15:47:01'),(690,119,4,'2026-12-02','15:47:01'),(691,120,4,'2026-12-02','15:47:01'),(692,8,4,'2026-12-02','15:47:01'),(693,125,4,'2026-12-02','15:47:01'),(694,131,4,'2026-12-02','15:47:01'),(695,6,4,'2026-12-02','15:47:01'),(696,12,4,'2026-12-02','15:47:01'),(697,152,4,'2026-12-02','15:47:01'),(698,153,4,'2026-12-02','15:47:01'),(699,154,4,'2026-12-02','15:47:01'),(700,10,4,'2026-12-02','15:47:01'),(701,140,4,'2026-12-02','15:47:01'),(702,141,4,'2026-12-02','15:47:01'),(703,147,4,'2026-12-02','15:47:01'),(704,148,4,'2026-12-02','15:47:01'),(705,149,4,'2026-12-02','15:47:01'),(706,150,4,'2026-12-02','15:47:01'),(707,151,4,'2026-12-02','15:47:01'),(708,7,4,'2026-12-02','15:47:01');
/*!40000 ALTER TABLE `user_permission` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `user_special_permission`
--

DROP TABLE IF EXISTS `user_special_permission`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `user_special_permission` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `content_id` int NOT NULL,
  `user_id` int NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `user_special_permission`
--

LOCK TABLES `user_special_permission` WRITE;
/*!40000 ALTER TABLE `user_special_permission` DISABLE KEYS */;
INSERT INTO `user_special_permission` VALUES (3,1,1),(4,1,5);
/*!40000 ALTER TABLE `user_special_permission` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `users` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `user_name` varchar(255) NOT NULL,
  `password` varchar(255) NOT NULL,
  `is_active` int DEFAULT '1',
  `fullName` varchar(255) DEFAULT NULL,
  `disc_per` int DEFAULT '100',
  `branch_id` int DEFAULT NULL,
  `is_admin` int NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES (1,'admin','aecbf9a63cec1e93327dfc212f31acdb31c4f5d10bedccf8fbb8b042a6f0f39155797bdd04517905ae5d98b69fdc452cdb61b018e10939740ec96f36e133d639',1,'admin',100,1,1),(4,'wazabi','3c9909afec25354d551dae21590bb26e38d53f2173b8d3dc3eee4c047e7ab1c1eb8b85103e3be7ba613b31bb5c9c36214dc9f14a42fd7a2fdb84856bca5c44c2',1,'Wazabi',100,1,0);
/*!40000 ALTER TABLE `users` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping events for database 'wazabi'
--

--
-- Dumping routines for database 'wazabi'
--
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-12-05 14:04:58
