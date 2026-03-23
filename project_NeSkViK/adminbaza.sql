/*M!999999\- enable the sandbox mode */ 
-- MariaDB dump 10.19-12.0.2-MariaDB, for Win64 (AMD64)
--
-- Host: localhost    Database: mydb
-- ------------------------------------------------------
-- Server version	12.0.2-MariaDB

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*M!100616 SET @OLD_NOTE_VERBOSITY=@@NOTE_VERBOSITY, NOTE_VERBOSITY=0 */;

--
-- Table structure for table `administrator`
--

DROP TABLE IF EXISTS `administrator`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `administrator` (
  `kategorija` int(11) DEFAULT NULL,
  `Korisnik_idKorisnik` int(11) NOT NULL,
  KEY `fk_Administrator_Korisnik1_idx` (`Korisnik_idKorisnik`),
  CONSTRAINT `fk_Administrator_Korisnik1` FOREIGN KEY (`Korisnik_idKorisnik`) REFERENCES `korisnik` (`idKorisnik`) ON DELETE NO ACTION ON UPDATE NO ACTION
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `administrator`
--

LOCK TABLES `administrator` WRITE;
/*!40000 ALTER TABLE `administrator` DISABLE KEYS */;
set autocommit=0;
INSERT INTO `administrator` VALUES
(4,7);
/*!40000 ALTER TABLE `administrator` ENABLE KEYS */;
UNLOCK TABLES;
commit;

--
-- Table structure for table `auth_group`
--

DROP TABLE IF EXISTS `auth_group`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `auth_group` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(150) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `name` (`name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `auth_group`
--

LOCK TABLES `auth_group` WRITE;
/*!40000 ALTER TABLE `auth_group` DISABLE KEYS */;
set autocommit=0;
/*!40000 ALTER TABLE `auth_group` ENABLE KEYS */;
UNLOCK TABLES;
commit;

--
-- Table structure for table `auth_group_permissions`
--

DROP TABLE IF EXISTS `auth_group_permissions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `auth_group_permissions` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `group_id` int(11) NOT NULL,
  `permission_id` int(11) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `auth_group_permissions_group_id_permission_id_0cd325b0_uniq` (`group_id`,`permission_id`),
  KEY `auth_group_permissio_permission_id_84c5c92e_fk_auth_perm` (`permission_id`),
  CONSTRAINT `auth_group_permissio_permission_id_84c5c92e_fk_auth_perm` FOREIGN KEY (`permission_id`) REFERENCES `auth_permission` (`id`),
  CONSTRAINT `auth_group_permissions_group_id_b120cbf9_fk_auth_group_id` FOREIGN KEY (`group_id`) REFERENCES `auth_group` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `auth_group_permissions`
--

LOCK TABLES `auth_group_permissions` WRITE;
/*!40000 ALTER TABLE `auth_group_permissions` DISABLE KEYS */;
set autocommit=0;
/*!40000 ALTER TABLE `auth_group_permissions` ENABLE KEYS */;
UNLOCK TABLES;
commit;

--
-- Table structure for table `auth_permission`
--

DROP TABLE IF EXISTS `auth_permission`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `auth_permission` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL,
  `content_type_id` int(11) NOT NULL,
  `codename` varchar(100) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `auth_permission_content_type_id_codename_01ab375a_uniq` (`content_type_id`,`codename`),
  CONSTRAINT `auth_permission_content_type_id_2f476e4b_fk_django_co` FOREIGN KEY (`content_type_id`) REFERENCES `django_content_type` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=80 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `auth_permission`
--

LOCK TABLES `auth_permission` WRITE;
/*!40000 ALTER TABLE `auth_permission` DISABLE KEYS */;
set autocommit=0;
INSERT INTO `auth_permission` VALUES
(1,'Can add permission',1,'add_permission'),
(2,'Can change permission',1,'change_permission'),
(3,'Can delete permission',1,'delete_permission'),
(4,'Can view permission',1,'view_permission'),
(5,'Can add group',2,'add_group'),
(6,'Can change group',2,'change_group'),
(7,'Can delete group',2,'delete_group'),
(8,'Can view group',2,'view_group'),
(9,'Can add content type',3,'add_contenttype'),
(10,'Can change content type',3,'change_contenttype'),
(11,'Can delete content type',3,'delete_contenttype'),
(12,'Can view content type',3,'view_contenttype'),
(13,'Can add log entry',4,'add_logentry'),
(14,'Can change log entry',4,'change_logentry'),
(15,'Can delete log entry',4,'delete_logentry'),
(16,'Can view log entry',4,'view_logentry'),
(17,'Can add session',5,'add_session'),
(18,'Can change session',5,'change_session'),
(19,'Can delete session',5,'delete_session'),
(20,'Can view session',5,'view_session'),
(21,'Can add rezervacija opreme',6,'add_rezervacijaopreme'),
(22,'Can change rezervacija opreme',6,'change_rezervacijaopreme'),
(23,'Can delete rezervacija opreme',6,'delete_rezervacijaopreme'),
(24,'Can view rezervacija opreme',6,'view_rezervacijaopreme'),
(25,'Can add cas',7,'add_cas'),
(26,'Can change cas',7,'change_cas'),
(27,'Can delete cas',7,'delete_cas'),
(28,'Can view cas',7,'view_cas'),
(29,'Can add korisnik',8,'add_korisnik'),
(30,'Can change korisnik',8,'change_korisnik'),
(31,'Can delete korisnik',8,'delete_korisnik'),
(32,'Can view korisnik',8,'view_korisnik'),
(33,'Can add skijaliste',9,'add_skijaliste'),
(34,'Can change skijaliste',9,'change_skijaliste'),
(35,'Can delete skijaliste',9,'delete_skijaliste'),
(36,'Can view skijaliste',9,'view_skijaliste'),
(37,'Can add ima opremu',10,'add_imaopremu'),
(38,'Can change ima opremu',10,'change_imaopremu'),
(39,'Can delete ima opremu',10,'delete_imaopremu'),
(40,'Can view ima opremu',10,'view_imaopremu'),
(41,'Can add rezervacija casa',11,'add_rezervacijacasa'),
(42,'Can change rezervacija casa',11,'change_rezervacijacasa'),
(43,'Can delete rezervacija casa',11,'delete_rezervacijacasa'),
(44,'Can view rezervacija casa',11,'view_rezervacijacasa'),
(45,'Can add administrator',12,'add_administrator'),
(46,'Can change administrator',12,'change_administrator'),
(47,'Can delete administrator',12,'delete_administrator'),
(48,'Can view administrator',12,'view_administrator'),
(49,'Can add instruktor',13,'add_instruktor'),
(50,'Can change instruktor',13,'change_instruktor'),
(51,'Can delete instruktor',13,'delete_instruktor'),
(52,'Can view instruktor',13,'view_instruktor'),
(53,'Can add prodavacopreme',14,'add_prodavacopreme'),
(54,'Can change prodavacopreme',14,'change_prodavacopreme'),
(55,'Can delete prodavacopreme',14,'delete_prodavacopreme'),
(56,'Can view prodavacopreme',14,'view_prodavacopreme'),
(57,'Can add skijas',15,'add_skijas'),
(58,'Can change skijas',15,'change_skijas'),
(59,'Can delete skijas',15,'delete_skijas'),
(60,'Can view skijas',15,'view_skijas'),
(61,'Can add staza',16,'add_staza'),
(62,'Can change staza',16,'change_staza'),
(63,'Can delete staza',16,'delete_staza'),
(64,'Can view staza',16,'view_staza'),
(65,'Can add ocena',17,'add_ocena'),
(66,'Can change ocena',17,'change_ocena'),
(67,'Can delete ocena',17,'delete_ocena'),
(68,'Can view ocena',17,'view_ocena'),
(69,'Can add porukaproblema',18,'add_porukaproblema'),
(70,'Can change porukaproblema',18,'change_porukaproblema'),
(71,'Can delete porukaproblema',18,'delete_porukaproblema'),
(72,'Can view porukaproblema',18,'view_porukaproblema'),
(73,'Can add oprema',19,'add_oprema'),
(74,'Can change oprema',19,'change_oprema'),
(75,'Can delete oprema',19,'delete_oprema'),
(76,'Can view oprema',19,'view_oprema'),
(77,'Can delete Korisnik',2,'delete_korisnik'),
(78,'Can delete Cas',3,'delete_cas'),
(79,'Can change Porukaproblema',4,'change_porukaproblema');
/*!40000 ALTER TABLE `auth_permission` ENABLE KEYS */;
UNLOCK TABLES;
commit;

--
-- Table structure for table `auth_user`
--

DROP TABLE IF EXISTS `auth_user`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `auth_user` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `password` varchar(128) NOT NULL,
  `last_login` datetime DEFAULT NULL,
  `is_superuser` tinyint(1) NOT NULL,
  `username` varchar(150) NOT NULL,
  `first_name` varchar(150) NOT NULL,
  `last_name` varchar(150) NOT NULL,
  `email` varchar(254) NOT NULL,
  `is_staff` tinyint(1) NOT NULL,
  `is_active` tinyint(1) NOT NULL,
  `date_joined` datetime NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `username` (`username`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `auth_user`
--

LOCK TABLES `auth_user` WRITE;
/*!40000 ALTER TABLE `auth_user` DISABLE KEYS */;
set autocommit=0;
/*!40000 ALTER TABLE `auth_user` ENABLE KEYS */;
UNLOCK TABLES;
commit;

--
-- Table structure for table `auth_user_groups`
--

DROP TABLE IF EXISTS `auth_user_groups`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `auth_user_groups` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `user_id` int(11) NOT NULL,
  `group_id` int(11) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `user_group_unique` (`user_id`,`group_id`),
  KEY `fk_user_group_group` (`group_id`),
  CONSTRAINT `fk_user_group_group` FOREIGN KEY (`group_id`) REFERENCES `auth_group` (`id`),
  CONSTRAINT `fk_user_group_user` FOREIGN KEY (`user_id`) REFERENCES `auth_user` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `auth_user_groups`
--

LOCK TABLES `auth_user_groups` WRITE;
/*!40000 ALTER TABLE `auth_user_groups` DISABLE KEYS */;
set autocommit=0;
/*!40000 ALTER TABLE `auth_user_groups` ENABLE KEYS */;
UNLOCK TABLES;
commit;

--
-- Table structure for table `auth_user_user_permissions`
--

DROP TABLE IF EXISTS `auth_user_user_permissions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `auth_user_user_permissions` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `user_id` int(11) NOT NULL,
  `permission_id` int(11) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `user_perm_unique` (`user_id`,`permission_id`),
  KEY `fk_user_perm_perm` (`permission_id`),
  CONSTRAINT `fk_user_perm_perm` FOREIGN KEY (`permission_id`) REFERENCES `auth_permission` (`id`),
  CONSTRAINT `fk_user_perm_user` FOREIGN KEY (`user_id`) REFERENCES `auth_user` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `auth_user_user_permissions`
--

LOCK TABLES `auth_user_user_permissions` WRITE;
/*!40000 ALTER TABLE `auth_user_user_permissions` DISABLE KEYS */;
set autocommit=0;
/*!40000 ALTER TABLE `auth_user_user_permissions` ENABLE KEYS */;
UNLOCK TABLES;
commit;

--
-- Table structure for table `cas`
--

DROP TABLE IF EXISTS `cas`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `cas` (
  `idCas` int(11) NOT NULL AUTO_INCREMENT,
  `Datum` varchar(45) DEFAULT NULL,
  `VremePocetka` varchar(45) DEFAULT NULL,
  `VremeKraja` varchar(45) DEFAULT NULL,
  `CenaCasa` int(11) DEFAULT NULL,
  `Opis` varchar(100) DEFAULT NULL,
  `VelicinaGrupe` int(11) DEFAULT NULL,
  `Staza_idStaza` int(11) NOT NULL,
  `Instruktor_Korisnik_idKorisnik` int(11) NOT NULL,
  PRIMARY KEY (`idCas`),
  KEY `fk_Cas_Staza1_idx` (`Staza_idStaza`),
  KEY `fk_Cas_Instruktor1_idx` (`Instruktor_Korisnik_idKorisnik`),
  CONSTRAINT `fk_Cas_Instruktor1` FOREIGN KEY (`Instruktor_Korisnik_idKorisnik`) REFERENCES `instruktor` (`Korisnik_idKorisnik`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_Cas_Staza1` FOREIGN KEY (`Staza_idStaza`) REFERENCES `staza` (`idStaza`) ON DELETE NO ACTION ON UPDATE NO ACTION
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cas`
--

LOCK TABLES `cas` WRITE;
/*!40000 ALTER TABLE `cas` DISABLE KEYS */;
set autocommit=0;
INSERT INTO `cas` VALUES
(1,'12-12-2025','11:00','12:00',1234,'jej',2,1,3),
(3,'15-12-2025','11:00','12:00',3400,'jej',3,2,3);
/*!40000 ALTER TABLE `cas` ENABLE KEYS */;
UNLOCK TABLES;
commit;

--
-- Table structure for table `django_admin_log`
--

DROP TABLE IF EXISTS `django_admin_log`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `django_admin_log` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `object_id` varchar(255) DEFAULT NULL,
  `object_repr` varchar(200) NOT NULL,
  `action_time` datetime NOT NULL,
  `action_flag` int(11) NOT NULL,
  `change_message` text NOT NULL,
  `content_type_id` int(11) DEFAULT NULL,
  `user_id` int(11) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `django_admin_log`
--

LOCK TABLES `django_admin_log` WRITE;
/*!40000 ALTER TABLE `django_admin_log` DISABLE KEYS */;
set autocommit=0;
INSERT INTO `django_admin_log` VALUES
(1,'6','kika','2025-10-04 18:36:04',3,'',2,7),
(2,'5','admin nera','2025-10-04 18:36:51',3,'',2,7),
(3,'1','Porukaproblema object (1)','2025-10-04 18:37:18',2,'[{\"changed\": {\"fields\": [\"Status\"]}}]',4,7);
/*!40000 ALTER TABLE `django_admin_log` ENABLE KEYS */;
UNLOCK TABLES;
commit;

--
-- Table structure for table `django_content_type`
--

DROP TABLE IF EXISTS `django_content_type`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `django_content_type` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `app_label` varchar(100) NOT NULL,
  `model` varchar(100) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `django_content_type_app_label_model_76bd3d3b_uniq` (`app_label`,`model`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `django_content_type`
--

LOCK TABLES `django_content_type` WRITE;
/*!40000 ALTER TABLE `django_content_type` DISABLE KEYS */;
set autocommit=0;
INSERT INTO `django_content_type` VALUES
(3,'app','cas'),
(2,'app','korisnik'),
(4,'app','porukaproblema'),
(5,'app','rezervacijacasa'),
(1,'auth','group');
/*!40000 ALTER TABLE `django_content_type` ENABLE KEYS */;
UNLOCK TABLES;
commit;

--
-- Table structure for table `django_migrations`
--

DROP TABLE IF EXISTS `django_migrations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `django_migrations` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `app` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `applied` datetime NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `django_migrations`
--

LOCK TABLES `django_migrations` WRITE;
/*!40000 ALTER TABLE `django_migrations` DISABLE KEYS */;
set autocommit=0;
/*!40000 ALTER TABLE `django_migrations` ENABLE KEYS */;
UNLOCK TABLES;
commit;

--
-- Table structure for table `django_session`
--

DROP TABLE IF EXISTS `django_session`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `django_session` (
  `session_key` varchar(40) NOT NULL,
  `session_data` longtext NOT NULL,
  `expire_date` datetime(6) NOT NULL,
  PRIMARY KEY (`session_key`),
  KEY `django_session_expire_date_a5c62663` (`expire_date`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `django_session`
--

LOCK TABLES `django_session` WRITE;
/*!40000 ALTER TABLE `django_session` DISABLE KEYS */;
set autocommit=0;
INSERT INTO `django_session` VALUES
('9t779pgpt2ns7tzod7fgitmh83fa7ccs','.eJxVjEsOwiAUAO_C2hD-D1y67xnI40GlamhS2pXx7oakC93OTObNIh57jUcvW1wyuzJgl1-WkJ6lDZEf2O4rp7Xt25L4SPhpO5_WXF63s_0bVOx1bIVRBE5KNJakLl7qbH0KOnk3K6OEoEwKZgq-oLVBOxOC9yREEgCg2ecLuj42kw:1v57AQ:rbvr1YswjfgWT6rP8tQmCB6d1E-CbjzNgN7Bul159ac','2025-10-18 18:39:38.064687');
/*!40000 ALTER TABLE `django_session` ENABLE KEYS */;
UNLOCK TABLES;
commit;

--
-- Table structure for table `ima_opremu`
--

DROP TABLE IF EXISTS `ima_opremu`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `ima_opremu` (
  `RezervacijaOpreme_idRezervacijaOpreme` int(11) NOT NULL,
  `Oprema_idOprema` int(11) NOT NULL,
  PRIMARY KEY (`RezervacijaOpreme_idRezervacijaOpreme`,`Oprema_idOprema`),
  KEY `fk_RezervacijaOpreme_has_Oprema_Oprema1_idx` (`Oprema_idOprema`),
  KEY `fk_RezervacijaOpreme_has_Oprema_RezervacijaOpreme1_idx` (`RezervacijaOpreme_idRezervacijaOpreme`),
  CONSTRAINT `fk_RezervacijaOpreme_has_Oprema_Oprema1` FOREIGN KEY (`Oprema_idOprema`) REFERENCES `oprema` (`idOprema`) ON DELETE NO ACTION ON UPDATE NO ACTION,
  CONSTRAINT `fk_RezervacijaOpreme_has_Oprema_RezervacijaOpreme1` FOREIGN KEY (`RezervacijaOpreme_idRezervacijaOpreme`) REFERENCES `rezervacijaopreme` (`idRezervacijaOpreme`) ON DELETE NO ACTION ON UPDATE NO ACTION
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `ima_opremu`
--

LOCK TABLES `ima_opremu` WRITE;
/*!40000 ALTER TABLE `ima_opremu` DISABLE KEYS */;
set autocommit=0;
/*!40000 ALTER TABLE `ima_opremu` ENABLE KEYS */;
UNLOCK TABLES;
commit;

--
-- Table structure for table `instruktor`
--

DROP TABLE IF EXISTS `instruktor`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `instruktor` (
  `Korisnik_idKorisnik` int(11) NOT NULL,
  KEY `fk_Instruktor_Korisnik1_idx` (`Korisnik_idKorisnik`),
  CONSTRAINT `fk_Instruktor_Korisnik1` FOREIGN KEY (`Korisnik_idKorisnik`) REFERENCES `korisnik` (`idKorisnik`) ON DELETE NO ACTION ON UPDATE NO ACTION
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `instruktor`
--

LOCK TABLES `instruktor` WRITE;
/*!40000 ALTER TABLE `instruktor` DISABLE KEYS */;
set autocommit=0;
INSERT INTO `instruktor` VALUES
(3);
/*!40000 ALTER TABLE `instruktor` ENABLE KEYS */;
UNLOCK TABLES;
commit;

--
-- Table structure for table `korisnik`
--

DROP TABLE IF EXISTS `korisnik`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `korisnik` (
  `idKorisnik` int(11) NOT NULL AUTO_INCREMENT,
  `Ime_Prezime` varchar(45) DEFAULT NULL,
  `Telefon` varchar(45) DEFAULT NULL,
  `email` varchar(45) NOT NULL,
  `KorisnickoIme` varchar(45) NOT NULL,
  `biografija` varchar(45) DEFAULT NULL,
  `password` varchar(128) NOT NULL,
  `last_login` datetime DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `is_staff` tinyint(1) NOT NULL DEFAULT 0,
  `is_superuser` tinyint(1) NOT NULL DEFAULT 0,
  `kategorija` tinyint(3) unsigned DEFAULT NULL,
  PRIMARY KEY (`idKorisnik`),
  UNIQUE KEY `email` (`email`),
  UNIQUE KEY `KorisnickoIme` (`KorisnickoIme`)
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `korisnik`
--

LOCK TABLES `korisnik` WRITE;
/*!40000 ALTER TABLE `korisnik` DISABLE KEYS */;
set autocommit=0;
INSERT INTO `korisnik` VALUES
(1,'s','123456789','skijas1@gmaill.com','skijas1',NULL,'pbkdf2_sha256$1000000$efytn2t0U4g4xEWVTxjNrU$eHCOSS+woKZ/o1SqhB1gQuKM82Dq+n1h2i5yu5foo7A=','2025-10-04 18:39:10',1,0,0,1),
(2,'p','123456789','prod1@gmail.com','prod1',NULL,'pbkdf2_sha256$1000000$oe17MdTZ5hTGoCyNpG2iXV$RqnWA01xcwpzKMYa+8ioDl8sOL/HdUeIc+I7LPzT0Qc=','2025-09-30 06:18:41',1,0,0,3),
(3,'i','0658595686','instr1@gmail.com','instr1',NULL,'pbkdf2_sha256$1000000$dBa2C571YLfYvVAcO9xGHT$h5gnem+mxikS+0EjPXiahbBcIbZ65ne45nEXb/OPFEI=','2025-10-04 18:38:22',1,0,0,2),
(4,'pl','123456789','promloz@gmail.com','promloz',NULL,'pbkdf2_sha256$1000000$uL40nVJihXrdVFAjH1tiFP$2utuxq7kzW4JN+R76IOrckKyaVg9edLLuLQQBAeHxVY=','2025-09-30 06:36:04',1,0,0,1),
(7,NULL,NULL,'neramihajlovic@gmail.com','admin1',NULL,'pbkdf2_sha256$1000000$8BjLpj6MpLnnsDvD0ZzXqY$dKLRChrewphnkG19b70A5Vl4buJOOrrBIa/HJsLDZhI=','2025-10-04 18:39:38',1,1,1,4),
(8,'proba','3256987845','proba@gmail.com','proba',NULL,'pbkdf2_sha256$1000000$epbrYDfyiZiBMsvvWrj6KS$1dG4lcmaPEqV63V8Idvvp94i20ab+zcG6rvmk5mqbrM=','2025-10-04 17:21:55',1,0,0,1),
(9,'skijas2','132456789','skijas2@gmail.com','skijas2',NULL,'pbkdf2_sha256$1000000$gYqmbrVy6EbKThS0SaPIKQ$m3l5lAyb8B8/UldWKy2NgxKF7Did9k/I6TpXrzxv2SE=','2025-10-04 18:05:05',1,0,0,1);
/*!40000 ALTER TABLE `korisnik` ENABLE KEYS */;
UNLOCK TABLES;
commit;

--
-- Table structure for table `korisnik_groups`
--

DROP TABLE IF EXISTS `korisnik_groups`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `korisnik_groups` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `korisnik_id` int(11) NOT NULL,
  `group_id` int(11) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `korisnik_group_unique` (`korisnik_id`,`group_id`),
  KEY `fk_korisnik_group_group` (`group_id`),
  CONSTRAINT `fk_korisnik_group_group` FOREIGN KEY (`group_id`) REFERENCES `auth_group` (`id`) ON DELETE CASCADE,
  CONSTRAINT `fk_korisnik_group_korisnik` FOREIGN KEY (`korisnik_id`) REFERENCES `korisnik` (`idKorisnik`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `korisnik_groups`
--

LOCK TABLES `korisnik_groups` WRITE;
/*!40000 ALTER TABLE `korisnik_groups` DISABLE KEYS */;
set autocommit=0;
/*!40000 ALTER TABLE `korisnik_groups` ENABLE KEYS */;
UNLOCK TABLES;
commit;

--
-- Table structure for table `korisnik_old`
--

DROP TABLE IF EXISTS `korisnik_old`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `korisnik_old` (
  `idKorisnik` int(11) NOT NULL AUTO_INCREMENT,
  `Ime_Prezime` varchar(45) DEFAULT NULL,
  `Telefon` varchar(45) DEFAULT NULL,
  `email` varchar(45) DEFAULT NULL,
  `KorisnickoIme` varchar(45) DEFAULT NULL,
  `Lozinka` varchar(45) DEFAULT NULL,
  `biografija` varchar(45) DEFAULT NULL,
  PRIMARY KEY (`idKorisnik`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `korisnik_old`
--

LOCK TABLES `korisnik_old` WRITE;
/*!40000 ALTER TABLE `korisnik_old` DISABLE KEYS */;
set autocommit=0;
/*!40000 ALTER TABLE `korisnik_old` ENABLE KEYS */;
UNLOCK TABLES;
commit;

--
-- Table structure for table `korisnik_user_permissions`
--

DROP TABLE IF EXISTS `korisnik_user_permissions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `korisnik_user_permissions` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `korisnik_id` int(11) NOT NULL,
  `permission_id` int(11) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `korisnik_perm_unique` (`korisnik_id`,`permission_id`),
  KEY `fk_korisnik_perm_permission` (`permission_id`),
  CONSTRAINT `fk_korisnik_perm_korisnik` FOREIGN KEY (`korisnik_id`) REFERENCES `korisnik` (`idKorisnik`) ON DELETE CASCADE,
  CONSTRAINT `fk_korisnik_perm_permission` FOREIGN KEY (`permission_id`) REFERENCES `auth_permission` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `korisnik_user_permissions`
--

LOCK TABLES `korisnik_user_permissions` WRITE;
/*!40000 ALTER TABLE `korisnik_user_permissions` DISABLE KEYS */;
set autocommit=0;
INSERT INTO `korisnik_user_permissions` VALUES
(1,7,77),
(2,7,78),
(3,7,79);
/*!40000 ALTER TABLE `korisnik_user_permissions` ENABLE KEYS */;
UNLOCK TABLES;
commit;

--
-- Table structure for table `ocena`
--

DROP TABLE IF EXISTS `ocena`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `ocena` (
  `broj` int(11) DEFAULT NULL,
  `komentar` varchar(45) DEFAULT NULL,
  `Rezervacija_Casa_Skijas_Korisnik_idKorisnik` int(11) NOT NULL,
  `Rezervacija_Casa_Cas_idCas` int(11) NOT NULL,
  PRIMARY KEY (`Rezervacija_Casa_Skijas_Korisnik_idKorisnik`,`Rezervacija_Casa_Cas_idCas`),
  CONSTRAINT `fk_Ocena_Rezervacija_Casa1` FOREIGN KEY (`Rezervacija_Casa_Skijas_Korisnik_idKorisnik`, `Rezervacija_Casa_Cas_idCas`) REFERENCES `rezervacija_casa` (`Skijas_Korisnik_idKorisnik`, `Cas_idCas`) ON DELETE NO ACTION ON UPDATE NO ACTION
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `ocena`
--

LOCK TABLES `ocena` WRITE;
/*!40000 ALTER TABLE `ocena` DISABLE KEYS */;
set autocommit=0;
/*!40000 ALTER TABLE `ocena` ENABLE KEYS */;
UNLOCK TABLES;
commit;

--
-- Table structure for table `oprema`
--

DROP TABLE IF EXISTS `oprema`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `oprema` (
  `idOprema` int(11) NOT NULL AUTO_INCREMENT,
  `Naziv` varchar(45) DEFAULT NULL,
  `Kolicina` int(11) DEFAULT NULL,
  `CenaPoDanu` int(11) DEFAULT NULL,
  `ProdavacOpreme_Korisnik_idKorisnik` int(11) NOT NULL,
  `slika` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`idOprema`),
  KEY `fk_Oprema_ProdavacOpreme1_idx` (`ProdavacOpreme_Korisnik_idKorisnik`),
  CONSTRAINT `fk_Oprema_ProdavacOpreme1` FOREIGN KEY (`ProdavacOpreme_Korisnik_idKorisnik`) REFERENCES `prodavacopreme` (`Korisnik_idKorisnik`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `oprema`
--

LOCK TABLES `oprema` WRITE;
/*!40000 ALTER TABLE `oprema` DISABLE KEYS */;
set autocommit=0;
INSERT INTO `oprema` VALUES
(1,'skije',3,1000,2,'11skije.png'),
(2,'kaciga',2,500,2,'11skije.png'),
(3,'naocare crne 123',23,3000,2,'naocare.jpeg');
/*!40000 ALTER TABLE `oprema` ENABLE KEYS */;
UNLOCK TABLES;
commit;

--
-- Table structure for table `porukaproblema`
--

DROP TABLE IF EXISTS `porukaproblema`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `porukaproblema` (
  `idPorukaProblema` int(11) NOT NULL AUTO_INCREMENT,
  `tipProblema` varchar(45) DEFAULT NULL,
  `status` varchar(45) DEFAULT NULL,
  `tekst` varchar(45) DEFAULT NULL,
  `Korisnik_idKorisnik` int(11) NOT NULL,
  `Administrator_Korisnik_idKorisnik` int(11) NOT NULL,
  PRIMARY KEY (`idPorukaProblema`),
  KEY `fk_PorukaProblema_Korisnik1_idx` (`Korisnik_idKorisnik`),
  KEY `fk_PorukaProblema_Administrator1_idx` (`Administrator_Korisnik_idKorisnik`),
  CONSTRAINT `fk_PorukaProblema_Administrator1` FOREIGN KEY (`Administrator_Korisnik_idKorisnik`) REFERENCES `administrator` (`Korisnik_idKorisnik`) ON DELETE NO ACTION ON UPDATE NO ACTION,
  CONSTRAINT `fk_PorukaProblema_Korisnik1` FOREIGN KEY (`Korisnik_idKorisnik`) REFERENCES `korisnik` (`idKorisnik`) ON DELETE NO ACTION ON UPDATE NO ACTION
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `porukaproblema`
--

LOCK TABLES `porukaproblema` WRITE;
/*!40000 ALTER TABLE `porukaproblema` DISABLE KEYS */;
set autocommit=0;
INSERT INTO `porukaproblema` VALUES
(1,'prijava_korisnika#Ne postovanje termina','okejreseno je','instr1#kasni',9,7);
/*!40000 ALTER TABLE `porukaproblema` ENABLE KEYS */;
UNLOCK TABLES;
commit;

--
-- Table structure for table `prodavacopreme`
--

DROP TABLE IF EXISTS `prodavacopreme`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `prodavacopreme` (
  `Korisnik_idKorisnik` int(11) NOT NULL,
  KEY `fk_ProdavacOpreme_Korisnik1_idx` (`Korisnik_idKorisnik`),
  CONSTRAINT `fk_ProdavacOpreme_Korisnik1` FOREIGN KEY (`Korisnik_idKorisnik`) REFERENCES `korisnik` (`idKorisnik`) ON DELETE NO ACTION ON UPDATE NO ACTION
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `prodavacopreme`
--

LOCK TABLES `prodavacopreme` WRITE;
/*!40000 ALTER TABLE `prodavacopreme` DISABLE KEYS */;
set autocommit=0;
INSERT INTO `prodavacopreme` VALUES
(2);
/*!40000 ALTER TABLE `prodavacopreme` ENABLE KEYS */;
UNLOCK TABLES;
commit;

--
-- Table structure for table `rezervacija_casa`
--

DROP TABLE IF EXISTS `rezervacija_casa`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `rezervacija_casa` (
  `Skijas_Korisnik_idKorisnik` int(11) NOT NULL AUTO_INCREMENT,
  `Cas_idCas` int(11) NOT NULL,
  `status` varchar(45) DEFAULT NULL,
  PRIMARY KEY (`Skijas_Korisnik_idKorisnik`,`Cas_idCas`),
  KEY `fk_Skijas_has_Cas_Cas1_idx` (`Cas_idCas`),
  KEY `fk_Skijas_has_Cas_Skijas1_idx` (`Skijas_Korisnik_idKorisnik`),
  CONSTRAINT `fk_Skijas_has_Cas_Cas1` FOREIGN KEY (`Cas_idCas`) REFERENCES `cas` (`idCas`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_Skijas_has_Cas_Skijas1` FOREIGN KEY (`Skijas_Korisnik_idKorisnik`) REFERENCES `skijas` (`Korisnik_idKorisnik`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `rezervacija_casa`
--

LOCK TABLES `rezervacija_casa` WRITE;
/*!40000 ALTER TABLE `rezervacija_casa` DISABLE KEYS */;
set autocommit=0;
INSERT INTO `rezervacija_casa` VALUES
(1,3,'ZAKAZAN');
/*!40000 ALTER TABLE `rezervacija_casa` ENABLE KEYS */;
UNLOCK TABLES;
commit;

--
-- Table structure for table `rezervacijaopreme`
--

DROP TABLE IF EXISTS `rezervacijaopreme`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `rezervacijaopreme` (
  `idRezervacijaOpreme` int(11) NOT NULL AUTO_INCREMENT,
  `DatumPocetka` varchar(45) DEFAULT NULL,
  `DatumKraja` varchar(45) DEFAULT NULL,
  `CenaUkupno` varchar(45) DEFAULT NULL,
  `Skijas_Korisnik_idKorisnik` int(11) NOT NULL,
  `status` varchar(20) NOT NULL DEFAULT 'Na čekanju',
  PRIMARY KEY (`idRezervacijaOpreme`),
  KEY `fk_RezervacijaOpreme_Skijas1_idx` (`Skijas_Korisnik_idKorisnik`),
  CONSTRAINT `fk_RezervacijaOpreme_Skijas1` FOREIGN KEY (`Skijas_Korisnik_idKorisnik`) REFERENCES `skijas` (`Korisnik_idKorisnik`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `rezervacijaopreme`
--

LOCK TABLES `rezervacijaopreme` WRITE;
/*!40000 ALTER TABLE `rezervacijaopreme` DISABLE KEYS */;
set autocommit=0;
/*!40000 ALTER TABLE `rezervacijaopreme` ENABLE KEYS */;
UNLOCK TABLES;
commit;

--
-- Table structure for table `skijaliste`
--

DROP TABLE IF EXISTS `skijaliste`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `skijaliste` (
  `idSkijaliste` int(11) NOT NULL AUTO_INCREMENT,
  `Naziv` varchar(45) DEFAULT NULL,
  `Mesto` varchar(45) DEFAULT NULL,
  `brojStaza` int(11) DEFAULT NULL,
  PRIMARY KEY (`idSkijaliste`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `skijaliste`
--

LOCK TABLES `skijaliste` WRITE;
/*!40000 ALTER TABLE `skijaliste` DISABLE KEYS */;
set autocommit=0;
INSERT INTO `skijaliste` VALUES
(1,'Zlatibor','Zlatibor',3),
(2,'Kopaonik','Kopaonik',3),
(3,'Divcibare','Divcibare',3),
(4,'Brezovica','Brezovica',3);
/*!40000 ALTER TABLE `skijaliste` ENABLE KEYS */;
UNLOCK TABLES;
commit;

--
-- Table structure for table `skijas`
--

DROP TABLE IF EXISTS `skijas`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `skijas` (
  `Korisnik_idKorisnik` int(11) NOT NULL,
  KEY `fk_Skijas_Korisnik_idx` (`Korisnik_idKorisnik`),
  CONSTRAINT `fk_Skijas_Korisnik` FOREIGN KEY (`Korisnik_idKorisnik`) REFERENCES `korisnik` (`idKorisnik`) ON DELETE NO ACTION ON UPDATE NO ACTION
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `skijas`
--

LOCK TABLES `skijas` WRITE;
/*!40000 ALTER TABLE `skijas` DISABLE KEYS */;
set autocommit=0;
INSERT INTO `skijas` VALUES
(1),
(4),
(8),
(9);
/*!40000 ALTER TABLE `skijas` ENABLE KEYS */;
UNLOCK TABLES;
commit;

--
-- Table structure for table `staza`
--

DROP TABLE IF EXISTS `staza`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `staza` (
  `idStaza` int(11) NOT NULL AUTO_INCREMENT,
  `Duzina` int(11) DEFAULT NULL,
  `boja` varchar(45) DEFAULT NULL,
  `radi` varchar(45) DEFAULT NULL,
  `Skijaliste_idSkijaliste` int(11) NOT NULL,
  PRIMARY KEY (`idStaza`),
  KEY `fk_Staza_Skijaliste1_idx` (`Skijaliste_idSkijaliste`),
  CONSTRAINT `fk_Staza_Skijaliste1` FOREIGN KEY (`Skijaliste_idSkijaliste`) REFERENCES `skijaliste` (`idSkijaliste`) ON DELETE NO ACTION ON UPDATE NO ACTION
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `staza`
--

LOCK TABLES `staza` WRITE;
/*!40000 ALTER TABLE `staza` DISABLE KEYS */;
set autocommit=0;
INSERT INTO `staza` VALUES
(1,1000,'zelena','DA',1),
(2,800,'crvena','DA',1),
(3,600,'zelena','NE',1),
(4,2000,'crvena','DA',2),
(5,1500,'plava','DA',2),
(6,900,'crna','NE',2),
(7,1100,'plava','DA',3),
(8,700,'crvena','NE',3),
(9,500,'zelena','DA',3),
(10,2500,'crna','DA',4),
(11,1800,'crvena','DA',4),
(12,1000,'plava','NE',4);
/*!40000 ALTER TABLE `staza` ENABLE KEYS */;
UNLOCK TABLES;
commit;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*M!100616 SET NOTE_VERBOSITY=@OLD_NOTE_VERBOSITY */;

-- Dump completed on 2025-10-04 20:43:49
