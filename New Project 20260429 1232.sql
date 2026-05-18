-- MySQL Administrator dump 1.4
--
-- ------------------------------------------------------
-- Server version	5.5.25a


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8 */;

/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;


--
-- Create schema plastic_driven
--

CREATE DATABASE IF NOT EXISTS plastic_driven;
USE plastic_driven;

--
-- Definition of table `admin`
--

DROP TABLE IF EXISTS `admin`;
CREATE TABLE `admin` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `admin_email` varchar(45) NOT NULL,
  `admin_password` varchar(45) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=latin1;

--
-- Dumping data for table `admin`
--

/*!40000 ALTER TABLE `admin` DISABLE KEYS */;
INSERT INTO `admin` (`id`,`admin_email`,`admin_password`) VALUES 
 (1,'admin@gmail.com','admin11');
/*!40000 ALTER TABLE `admin` ENABLE KEYS */;


--
-- Definition of table `centerqueries`
--

DROP TABLE IF EXISTS `centerqueries`;
CREATE TABLE `centerqueries` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(45) NOT NULL,
  `email` varchar(45) NOT NULL,
  `message` varchar(45) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `centerqueries`
--

/*!40000 ALTER TABLE `centerqueries` DISABLE KEYS */;
/*!40000 ALTER TABLE `centerqueries` ENABLE KEYS */;


--
-- Definition of table `eco_products`
--

DROP TABLE IF EXISTS `eco_products`;
CREATE TABLE `eco_products` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `product_name` varchar(45) NOT NULL,
  `description` varchar(45) NOT NULL,
  `points_required` varchar(45) NOT NULL,
  `img_path` varchar(45) NOT NULL,
  `category` varchar(45) NOT NULL,
  `stock` varchar(45) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=latin1;

--
-- Dumping data for table `eco_products`
--

/*!40000 ALTER TABLE `eco_products` DISABLE KEYS */;
INSERT INTO `eco_products` (`id`,`product_name`,`description`,`points_required`,`img_path`,`category`,`stock`) VALUES 
 (1,'Tea Cups','gku69; ','2','product1.jpg','Home Utility','4');
/*!40000 ALTER TABLE `eco_products` ENABLE KEYS */;


--
-- Definition of table `money_redeemhistory`
--

DROP TABLE IF EXISTS `money_redeemhistory`;
CREATE TABLE `money_redeemhistory` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `request_id` varchar(45) NOT NULL,
  `redeemed_points` int(10) unsigned NOT NULL,
  `money_earned` double NOT NULL,
  `remaining_points` int(10) unsigned NOT NULL,
  `user_id` varchar(45) NOT NULL,
  `acno` varchar(45) NOT NULL,
  `holdername` varchar(45) NOT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=latin1;

--
-- Dumping data for table `money_redeemhistory`
--

/*!40000 ALTER TABLE `money_redeemhistory` DISABLE KEYS */;
INSERT INTO `money_redeemhistory` (`id`,`request_id`,`redeemed_points`,`money_earned`,`remaining_points`,`user_id`,`acno`,`holdername`) VALUES 
 (4,'REQ1774418792926',3,0.6000000000000001,39,'3','Mani','3333333'),
 (6,'REQ1774419298646',2,0.4,37,'3','Mani','3333333'),
 (7,'REQ1774419830957',1,0.2,36,'3','Mani','3333333'),
 (8,'REQ1774419880610',3,0.6000000000000001,39,'3','Mani','3333333');
/*!40000 ALTER TABLE `money_redeemhistory` ENABLE KEYS */;


--
-- Definition of table `points_table`
--

DROP TABLE IF EXISTS `points_table`;
CREATE TABLE `points_table` (
  `request_id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(45) NOT NULL,
  `contact` varchar(45) NOT NULL,
  `kg` varchar(45) NOT NULL,
  `points` varchar(45) NOT NULL,
  `center_name` varchar(45) NOT NULL,
  PRIMARY KEY (`request_id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=latin1;

--
-- Dumping data for table `points_table`
--

/*!40000 ALTER TABLE `points_table` DISABLE KEYS */;
INSERT INTO `points_table` (`request_id`,`name`,`contact`,`kg`,`points`,`center_name`) VALUES 
 (3,'Mani','(073) 387-2323','5','26','ReplastGreenHub'),
 (4,'Mani','(073) 387-2323','15','150','ReplastGreenHub');
/*!40000 ALTER TABLE `points_table` ENABLE KEYS */;


--
-- Definition of table `purchase_history`
--

DROP TABLE IF EXISTS `purchase_history`;
CREATE TABLE `purchase_history` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `user_id` varchar(45) NOT NULL,
  `product_id` varchar(45) NOT NULL,
  `quantity` varchar(45) NOT NULL,
  `spent_point` varchar(45) NOT NULL,
  `purchase_date` varchar(45) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `purchase_history`
--

/*!40000 ALTER TABLE `purchase_history` DISABLE KEYS */;
/*!40000 ALTER TABLE `purchase_history` ENABLE KEYS */;


--
-- Definition of table `queries`
--

DROP TABLE IF EXISTS `queries`;
CREATE TABLE `queries` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(45) NOT NULL,
  `email` varchar(45) NOT NULL,
  `message` varchar(45) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=latin1;

--
-- Dumping data for table `queries`
--

/*!40000 ALTER TABLE `queries` DISABLE KEYS */;
INSERT INTO `queries` (`id`,`name`,`email`,`message`) VALUES 
 (1,'Mani','mani@gmail.com','ym ');
/*!40000 ALTER TABLE `queries` ENABLE KEYS */;


--
-- Definition of table `recyclecenter`
--

DROP TABLE IF EXISTS `recyclecenter`;
CREATE TABLE `recyclecenter` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `center_name` varchar(45) NOT NULL,
  `center_location` varchar(45) NOT NULL,
  `employe_name` varchar(45) NOT NULL,
  `contact_number` varchar(45) NOT NULL,
  `emp_email` varchar(45) NOT NULL,
  `emp_id` varchar(45) NOT NULL,
  `password` varchar(45) NOT NULL,
  `center_license` varchar(255) NOT NULL,
  `admin_status` varchar(45) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=latin1;

--
-- Dumping data for table `recyclecenter`
--

/*!40000 ALTER TABLE `recyclecenter` DISABLE KEYS */;
INSERT INTO `recyclecenter` (`id`,`center_name`,`center_location`,`employe_name`,`contact_number`,`emp_email`,`emp_id`,`password`,`center_license`,`admin_status`) VALUES 
 (1,'ReplastGreenHub','IndraNagar','suresh','(123) 456-7898','suresh@gmail.com','S01','22','license3.jpg','Accept');
/*!40000 ALTER TABLE `recyclecenter` ENABLE KEYS */;


--
-- Definition of table `upload_request`
--

DROP TABLE IF EXISTS `upload_request`;
CREATE TABLE `upload_request` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(45) NOT NULL,
  `contact` varchar(45) NOT NULL,
  `location` varchar(45) NOT NULL,
  `plasticimg` varchar(255) NOT NULL,
  `status` varchar(45) NOT NULL,
  `center_name` varchar(45) NOT NULL,
  `center_actions` varchar(45) NOT NULL,
  `points` varchar(45) NOT NULL,
  `created_at` varchar(45) NOT NULL,
  `address` varchar(255) NOT NULL,
  `totalkg` varchar(45) NOT NULL,
  `usedkg` varchar(45) NOT NULL,
  `wastekg` varchar(45) NOT NULL,
  `usedkgplstics` varchar(45) NOT NULL,
  `usedkgothers` varchar(45) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=latin1;

--
-- Dumping data for table `upload_request`
--

/*!40000 ALTER TABLE `upload_request` DISABLE KEYS */;
INSERT INTO `upload_request` (`id`,`name`,`contact`,`location`,`plasticimg`,`status`,`center_name`,`center_actions`,`points`,`created_at`,`address`,`totalkg`,`usedkg`,`wastekg`,`usedkgplstics`,`usedkgothers`) VALUES 
 (3,'Mani','(073) 387-2323','IndraNagar','Detail-trash-can-filled-with-plastic_Shutterstock.jpg','accept','ReplastGreenHub','Collect','50','2026-03-24 15:35:06','Chennai,T.Nagar,indranagar,bui;hq7 9','','','','',''),
 (4,'Mani','(073) 387-2323','IndraNagar','Detail-trash-can-filled-with-plastic_Shutterstock.jpg','accept','ReplastGreenHub','Collect','150','2026-04-29 11:12:16','3rd Floor, Upstairs Hotel Murugan Idly, 78, N Usman Rd, T. Nagar, Chennai, Tamil Nadu 600017','20','15','5','15','5');
/*!40000 ALTER TABLE `upload_request` ENABLE KEYS */;


--
-- Definition of table `user`
--

DROP TABLE IF EXISTS `user`;
CREATE TABLE `user` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `username` varchar(45) NOT NULL,
  `usermail` varchar(45) NOT NULL,
  `userlocation` varchar(45) NOT NULL,
  `userpassword` varchar(45) NOT NULL,
  `useraddress` varchar(255) NOT NULL,
  `usercontact` varchar(45) NOT NULL,
  `credit_points` varchar(45) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=latin1;

--
-- Dumping data for table `user`
--

/*!40000 ALTER TABLE `user` DISABLE KEYS */;
INSERT INTO `user` (`id`,`username`,`usermail`,`userlocation`,`userpassword`,`useraddress`,`usercontact`,`credit_points`) VALUES 
 (5,'Mani','mani@gmail.com','IndraNagar','11','chennai,IndraNagar','07338723231','50');
/*!40000 ALTER TABLE `user` ENABLE KEYS */;


--
-- Definition of table `vouchers`
--

DROP TABLE IF EXISTS `vouchers`;
CREATE TABLE `vouchers` (
  `idvouchers` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `request_id` varchar(45) NOT NULL,
  `vouchersname` varchar(45) NOT NULL,
  `cost` varchar(45) NOT NULL,
  `buyeduser` varchar(45) NOT NULL,
  PRIMARY KEY (`idvouchers`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=latin1;

--
-- Dumping data for table `vouchers`
--

/*!40000 ALTER TABLE `vouchers` DISABLE KEYS */;
INSERT INTO `vouchers` (`idvouchers`,`request_id`,`vouchersname`,`cost`,`buyeduser`) VALUES 
 (1,'3','Swiggy','8','null');
/*!40000 ALTER TABLE `vouchers` ENABLE KEYS */;




/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
