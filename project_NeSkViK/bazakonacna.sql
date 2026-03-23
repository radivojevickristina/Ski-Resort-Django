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
) ENGINE=InnoDB AUTO_INCREMENT=77 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_uca1400_ai_ci;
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
(76,'Can view oprema',19,'view_oprema');
/*!40000 ALTER TABLE `auth_permission` ENABLE KEYS */;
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
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cas`
--

LOCK TABLES `cas` WRITE;
/*!40000 ALTER TABLE `cas` DISABLE KEYS */;
set autocommit=0;
INSERT INTO `cas` VALUES
(1,'12-12-2025','11:00','12:00',1234,'jej',2,1,3);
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
  `action_time` datetime(6) NOT NULL,
  `object_id` longtext DEFAULT NULL,
  `object_repr` varchar(200) NOT NULL,
  `action_flag` smallint(5) unsigned NOT NULL CHECK (`action_flag` >= 0),
  `change_message` longtext NOT NULL,
  `content_type_id` int(11) DEFAULT NULL,
  `user_id` int(11) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `django_admin_log_content_type_id_c4bce8eb_fk_django_co` (`content_type_id`),
  KEY `django_admin_log_user_id_c564eba6_fk_Korisnik_idKorisnik` (`user_id`),
  CONSTRAINT `django_admin_log_content_type_id_c4bce8eb_fk_django_co` FOREIGN KEY (`content_type_id`) REFERENCES `django_content_type` (`id`),
  CONSTRAINT `django_admin_log_user_id_c564eba6_fk_Korisnik_idKorisnik` FOREIGN KEY (`user_id`) REFERENCES `korisnik_old` (`idKorisnik`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `django_admin_log`
--

LOCK TABLES `django_admin_log` WRITE;
/*!40000 ALTER TABLE `django_admin_log` DISABLE KEYS */;
set autocommit=0;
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
) ENGINE=InnoDB AUTO_INCREMENT=20 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `django_content_type`
--

LOCK TABLES `django_content_type` WRITE;
/*!40000 ALTER TABLE `django_content_type` DISABLE KEYS */;
set autocommit=0;
INSERT INTO `django_content_type` VALUES
(4,'admin','logentry'),
(12,'app','administrator'),
(7,'app','cas'),
(10,'app','imaopremu'),
(13,'app','instruktor'),
(8,'app','korisnik'),
(17,'app','ocena'),
(19,'app','oprema'),
(18,'app','porukaproblema'),
(14,'app','prodavacopreme'),
(11,'app','rezervacijacasa'),
(6,'app','rezervacijaopreme'),
(9,'app','skijaliste'),
(15,'app','skijas'),
(16,'app','staza'),
(2,'auth','group'),
(1,'auth','permission'),
(3,'contenttypes','contenttype'),
(5,'sessions','session');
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
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `app` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `applied` datetime(6) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=23 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `django_migrations`
--

LOCK TABLES `django_migrations` WRITE;
/*!40000 ALTER TABLE `django_migrations` DISABLE KEYS */;
set autocommit=0;
INSERT INTO `django_migrations` VALUES
(1,'contenttypes','0001_initial','2025-09-27 10:06:51.584827'),
(2,'contenttypes','0002_remove_content_type_name','2025-09-27 10:06:51.616654'),
(3,'auth','0001_initial','2025-09-27 10:06:51.718146'),
(4,'auth','0002_alter_permission_name_max_length','2025-09-27 10:06:51.738397'),
(5,'auth','0003_alter_user_email_max_length','2025-09-27 10:06:51.742505'),
(6,'auth','0004_alter_user_username_opts','2025-09-27 10:06:51.745845'),
(7,'auth','0005_alter_user_last_login_null','2025-09-27 10:06:51.749356'),
(8,'auth','0006_require_contenttypes_0002','2025-09-27 10:06:51.750479'),
(9,'auth','0007_alter_validators_add_error_messages','2025-09-27 10:06:51.754059'),
(10,'auth','0008_alter_user_username_max_length','2025-09-27 10:06:51.757654'),
(11,'auth','0009_alter_user_last_name_max_length','2025-09-27 10:06:51.762723'),
(12,'auth','0010_alter_group_name_max_length','2025-09-27 10:06:51.785672'),
(13,'auth','0011_update_proxy_permissions','2025-09-27 10:06:51.789452'),
(14,'auth','0012_alter_user_first_name_max_length','2025-09-27 10:06:51.792598'),
(15,'app','0001_initial','2025-09-27 10:12:52.720786'),
(16,'admin','0001_initial','2025-09-27 10:13:28.076355'),
(17,'admin','0002_logentry_remove_auto_add','2025-09-27 10:13:28.082149'),
(18,'admin','0003_logentry_add_action_flag_choices','2025-09-27 10:13:28.087578'),
(19,'sessions','0001_initial','2025-09-27 10:13:28.110968'),
(20,'app','0002_alter_korisnik_password','2025-09-27 13:17:44.001497'),
(21,'app','0003_alter_korisnik_last_login','2025-09-27 13:21:26.610903'),
(22,'app','0004_alter_korisnik_is_superuser','2025-09-27 13:25:40.830609');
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
('rvb7hl5lbjth1mypp0e8xs9uhrt1usq7','.eJxVjMsOwiAUBf-FtSGFUm7r0n2_gXAfSNVA0sfK-O-2SRe6nZlz3irEbc1hW2QOE6urcuryyzDSU8oh-BHLvWqqZZ0n1EeiT7vosbK8bmf7d5Djkve1lT611rLphKBP5JE8E4In2JED6ToTHQ9NJGbiAYF8EkBkwdY0oD5fDTA5WQ:1v39Vn:uVRcJp73lxb8fHieOZpKuDL40rE-OX39uNA1UqJmOtQ','2025-10-13 08:45:35.834225'),
('z92uzx7jg5crm1dr8kwrpl6semt3xgum','.eJxVjEEOgjAQRe_StWlsywzFpXvOQGY6g6CmTSisjHdXEha6_e-9_zIDbes0bFWXYRZzMWhOvxtTemjegdwp34pNJa_LzHZX7EGr7Yvo83q4fwcT1elbM3gEHxM0zKDpLF3XOWgUm-AlytiiBib0zimodwgu0IjCsdUQY1Lz_gDWiTe1:1v3Vhn:XQCXQjc8ZN2rZ-KmMdvYuU35vgsEahA6fPBatUJ-AUM','2025-10-14 08:27:27.520870');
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
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `korisnik`
--

LOCK TABLES `korisnik` WRITE;
/*!40000 ALTER TABLE `korisnik` DISABLE KEYS */;
set autocommit=0;
INSERT INTO `korisnik` VALUES
(1,'s','123456789','skijas1@gmaill.com','skijas1',NULL,'pbkdf2_sha256$1000000$efytn2t0U4g4xEWVTxjNrU$eHCOSS+woKZ/o1SqhB1gQuKM82Dq+n1h2i5yu5foo7A=','2025-09-30 06:45:30',1,0,0,1),
(2,'p','123456789','prod1@gmail.com','prod1',NULL,'pbkdf2_sha256$1000000$oe17MdTZ5hTGoCyNpG2iXV$RqnWA01xcwpzKMYa+8ioDl8sOL/HdUeIc+I7LPzT0Qc=','2025-09-30 06:18:41',1,0,0,3),
(3,'i','0658595686','instr1@gmail.com','instr1',NULL,'pbkdf2_sha256$1000000$dBa2C571YLfYvVAcO9xGHT$h5gnem+mxikS+0EjPXiahbBcIbZ65ne45nEXb/OPFEI=','2025-09-30 06:36:43',1,0,0,2),
(4,'pl','123456789','promloz@gmail.com','promloz',NULL,'pbkdf2_sha256$1000000$uL40nVJihXrdVFAjH1tiFP$2utuxq7kzW4JN+R76IOrckKyaVg9edLLuLQQBAeHxVY=','2025-09-30 06:36:04',1,0,0,1),
(5,NULL,NULL,'nera@gmail.com','admin nera',NULL,'!2yCNAPTaw4PCiENswyUCIrelSJKCqXLFUvH6Ribc',NULL,1,1,1,NULL),
(6,'nera','123456789','kika@gmail.com','kika',NULL,'pbkdf2_sha256$1000000$pvyXTHH2P0TMgIZdIWBbSR$UPMJ3+GveGi2JaT6EQEUkqNAiHlv0xKWHgY7CWLRnN8=','2025-09-30 08:27:27',1,0,0,1);
/*!40000 ALTER TABLE `korisnik` ENABLE KEYS */;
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
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `porukaproblema`
--

LOCK TABLES `porukaproblema` WRITE;
/*!40000 ALTER TABLE `porukaproblema` DISABLE KEYS */;
set autocommit=0;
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
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `rezervacija_casa`
--

LOCK TABLES `rezervacija_casa` WRITE;
/*!40000 ALTER TABLE `rezervacija_casa` DISABLE KEYS */;
set autocommit=0;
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
(6);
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

-- Dump completed on 2025-09-30 10:37:56
