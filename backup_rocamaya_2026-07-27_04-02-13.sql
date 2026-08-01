-- MySQL dump 10.13  Distrib 8.0.46, for Win64 (x86_64)
--
-- Host: localhost    Database: Roca_Maya
-- ------------------------------------------------------
-- Server version	8.0.46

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
-- Table structure for table `tbl_citas`
--

DROP TABLE IF EXISTS `tbl_citas`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tbl_citas` (
  `ID_CITA` int NOT NULL AUTO_INCREMENT,
  `ID_PACIENTE` int NOT NULL,
  `ID_DOCTOR` int NOT NULL,
  `FECHA_CITA` datetime NOT NULL,
  `FECHA_FIN_ESTIMADA` datetime DEFAULT NULL,
  `DURACION_ESTIMADA_MIN` int DEFAULT '30',
  `ESTADO` enum('PROGRAMADA','CONFIRMADA','PRECLINICA','CONSULTA_MEDICA','FINALIZADA','CANCELADA','NO_ASISTIO') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT 'PROGRAMADA',
  `MOTIVO_CONSULTA` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `ID_USUARIOCREADOR` int NOT NULL,
  `FECHA_CREACION` datetime DEFAULT CURRENT_TIMESTAMP,
  `USUARIO_CREACION` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `FECHA_MODIFICACION` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `USUARIO_MODIFICACION` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `OBSERVACIONES` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `PRIORIDAD` enum('NORMAL','URGENTE','ALTA') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT 'NORMAL',
  `TIPO_CITA` enum('PRIMERA_VEZ','CONTROL','EMERGENCIA','PROCEDIMIENTO') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT 'PRIMERA_VEZ',
  `CANAL_REGISTRO` enum('PRESENCIAL','TELEFONO','WEB','MOVIL','API') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT 'PRESENCIAL',
  PRIMARY KEY (`ID_CITA`),
  KEY `ID_USUARIOCREADOR` (`ID_USUARIOCREADOR`),
  KEY `idx_citas_paciente` (`ID_PACIENTE`),
  KEY `idx_citas_doctor` (`ID_DOCTOR`),
  KEY `idx_citas_estado` (`ESTADO`),
  KEY `idx_citas_fecha` (`FECHA_CITA`),
  KEY `idx_citas_creacion` (`FECHA_CREACION`),
  KEY `idx_citas_modificacion` (`FECHA_MODIFICACION`),
  CONSTRAINT `tbl_citas_ibfk_1` FOREIGN KEY (`ID_PACIENTE`) REFERENCES `tbl_paciente` (`ID_PACIENTE`),
  CONSTRAINT `tbl_citas_ibfk_2` FOREIGN KEY (`ID_DOCTOR`) REFERENCES `tbl_ms_usuario` (`ID_USUARIO`),
  CONSTRAINT `tbl_citas_ibfk_3` FOREIGN KEY (`ID_USUARIOCREADOR`) REFERENCES `tbl_ms_usuario` (`ID_USUARIO`)
) ENGINE=InnoDB AUTO_INCREMENT=40 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tbl_citas`
--

LOCK TABLES `tbl_citas` WRITE;
/*!40000 ALTER TABLE `tbl_citas` DISABLE KEYS */;
INSERT INTO `tbl_citas` VALUES (1,1,2,'2024-01-15 09:00:00','2024-01-15 09:30:00',30,'FINALIZADA','CONTROL DE HIPERTENSIÓN Y REVISIÓN DE MEDICACIÓN ACTUAL. PACIENTE REFIERE CEFALEA OCASIONAL.',4,'2025-11-26 23:37:20','RECEP.ANA','2025-11-26 23:37:20','DR.GARCIA','PACIENTE PUNTUAL, TRAE EXAMENES ANTERIORES','NORMAL','CONTROL','PRESENCIAL'),(2,2,2,'2025-11-28 03:51:00','2025-11-28 04:06:00',15,'FINALIZADA',NULL,1,'2025-11-27 00:51:38','SISTEMA','2025-11-27 00:52:35','SISTEMA',NULL,'NORMAL','PRIMERA_VEZ','PRESENCIAL'),(3,2,2,'2025-11-28 02:58:00','2025-11-28 03:13:00',15,'FINALIZADA',NULL,1,'2025-11-27 00:54:12','SISTEMA','2025-11-27 00:55:16','SISTEMA',NULL,'NORMAL','PRIMERA_VEZ','PRESENCIAL'),(4,1,2,'2025-11-27 01:14:00','2025-11-27 01:29:00',15,'FINALIZADA',NULL,1,'2025-11-27 01:10:20','SISTEMA','2025-11-27 01:11:32','SISTEMA',NULL,'NORMAL','PRIMERA_VEZ','PRESENCIAL'),(5,2,2,'2025-11-28 04:18:00','2025-11-28 04:33:00',15,'FINALIZADA',NULL,1,'2025-11-27 01:18:55','SISTEMA','2025-11-27 01:20:04','SISTEMA',NULL,'NORMAL','PRIMERA_VEZ','PRESENCIAL'),(6,2,2,'2025-11-28 05:25:00','2025-11-28 05:40:00',15,'FINALIZADA',NULL,1,'2025-11-27 01:21:47','SISTEMA','2025-11-27 01:23:14','SISTEMA',NULL,'NORMAL','PRIMERA_VEZ','PRESENCIAL'),(7,2,2,'2025-11-28 05:24:00','2025-11-28 05:39:00',15,'FINALIZADA',NULL,1,'2025-11-27 01:24:38','SISTEMA','2025-11-27 01:25:51','SISTEMA',NULL,'NORMAL','PRIMERA_VEZ','PRESENCIAL'),(8,2,2,'2025-11-28 04:28:00','2025-11-28 04:43:00',15,'FINALIZADA',NULL,1,'2025-11-27 01:28:32','SISTEMA','2025-11-27 01:29:30','SISTEMA',NULL,'NORMAL','PRIMERA_VEZ','PRESENCIAL'),(9,1,2,'2025-11-28 05:43:00','2025-11-28 05:58:00',15,'FINALIZADA',NULL,1,'2025-11-27 01:44:10','SISTEMA','2025-11-27 01:46:00','SISTEMA',NULL,'NORMAL','CONTROL','PRESENCIAL'),(10,1,2,'2025-11-28 05:59:00','2025-11-28 06:14:00',15,'FINALIZADA',NULL,1,'2025-11-27 01:59:39','SISTEMA','2025-11-27 02:05:59','SISTEMA',NULL,'NORMAL','PRIMERA_VEZ','PRESENCIAL'),(11,2,2,'2025-11-28 06:03:00','2025-11-28 06:18:00',15,'FINALIZADA',NULL,1,'2025-11-27 02:03:27','SISTEMA','2025-11-27 02:47:24','SISTEMA',NULL,'NORMAL','PRIMERA_VEZ','PRESENCIAL'),(12,1,2,'2025-11-28 16:33:00','2025-11-28 16:48:00',15,'FINALIZADA',NULL,1,'2025-11-27 12:33:55','SISTEMA','2025-11-27 12:35:31','SISTEMA',NULL,'NORMAL','PRIMERA_VEZ','PRESENCIAL'),(13,1,2,'2025-11-28 14:15:00','2025-11-28 14:30:00',15,'FINALIZADA',NULL,1,'2025-11-27 14:10:26','SISTEMA','2025-11-27 14:13:04','SISTEMA',NULL,'NORMAL','CONTROL','PRESENCIAL'),(14,1,2,'2025-11-28 18:17:00','2025-11-28 18:32:00',15,'FINALIZADA',NULL,1,'2025-11-27 14:17:09','SISTEMA','2025-11-27 14:18:15','SISTEMA',NULL,'NORMAL','PRIMERA_VEZ','PRESENCIAL'),(15,1,2,'2025-11-27 18:20:00','2025-11-27 18:35:00',15,'FINALIZADA',NULL,1,'2025-11-27 14:20:59','SISTEMA','2025-11-27 14:23:13','SISTEMA',NULL,'NORMAL','PRIMERA_VEZ','PRESENCIAL'),(16,1,2,'2025-11-28 17:28:00','2025-11-28 17:43:00',15,'FINALIZADA',NULL,1,'2025-11-27 14:28:09','SISTEMA','2025-11-27 14:29:13','SISTEMA',NULL,'NORMAL','PRIMERA_VEZ','PRESENCIAL'),(17,2,2,'2025-11-29 17:36:00','2025-11-29 17:51:00',15,'FINALIZADA',NULL,1,'2025-11-27 14:36:05','SISTEMA','2025-11-27 14:37:25','SISTEMA',NULL,'NORMAL','PRIMERA_VEZ','PRESENCIAL'),(18,2,2,'2025-11-30 19:40:00','2025-11-30 19:55:00',15,'FINALIZADA',NULL,1,'2025-11-27 15:40:48','SISTEMA','2025-11-27 15:41:59','SISTEMA',NULL,'NORMAL','PRIMERA_VEZ','PRESENCIAL'),(19,1,2,'2025-12-01 20:05:00','2025-12-01 20:20:00',15,'FINALIZADA',NULL,1,'2025-11-27 16:05:15','SISTEMA','2025-11-27 16:07:02','SISTEMA',NULL,'NORMAL','PRIMERA_VEZ','PRESENCIAL'),(20,1,2,'2025-12-01 17:24:00','2025-12-01 17:39:00',15,'FINALIZADA',NULL,1,'2025-11-27 16:24:04','SISTEMA','2025-11-27 16:25:11','SISTEMA',NULL,'NORMAL','PRIMERA_VEZ','PRESENCIAL'),(21,1,2,'2025-12-01 18:26:00','2025-12-01 18:41:00',15,'FINALIZADA',NULL,1,'2025-11-27 16:26:07','SISTEMA','2025-11-27 16:27:10','SISTEMA',NULL,'NORMAL','PRIMERA_VEZ','PRESENCIAL'),(22,2,2,'2025-11-30 20:19:00','2025-11-30 20:34:00',15,'FINALIZADA',NULL,1,'2025-11-27 17:19:11','SISTEMA','2025-11-27 17:20:35','SISTEMA',NULL,'NORMAL','PRIMERA_VEZ','PRESENCIAL'),(23,1,2,'2025-11-29 21:33:00','2025-11-29 21:48:00',15,'FINALIZADA',NULL,1,'2025-11-27 19:31:11','SISTEMA','2025-11-27 19:32:15','SISTEMA',NULL,'NORMAL','PRIMERA_VEZ','PRESENCIAL'),(24,1,2,'2025-11-29 18:31:00','2025-11-29 18:46:00',15,'FINALIZADA',NULL,1,'2025-11-28 14:31:44','SISTEMA','2025-11-28 14:32:52','SISTEMA',NULL,'NORMAL','PRIMERA_VEZ','PRESENCIAL'),(25,3,7,'2026-07-13 13:50:00','2026-07-13 14:05:00',15,'FINALIZADA',NULL,1,'2026-07-11 11:50:25','SISTEMA','2026-07-11 11:58:01','SISTEMA',NULL,'NORMAL','PRIMERA_VEZ','PRESENCIAL'),(26,3,2,'2026-07-12 15:51:00','2026-07-12 16:06:00',15,'NO_ASISTIO',NULL,1,'2026-07-11 13:51:58','SISTEMA','2026-07-12 18:44:01','ADMIN',NULL,'NORMAL','PRIMERA_VEZ','PRESENCIAL'),(27,3,6,'2026-07-23 19:01:00','2026-07-23 19:16:00',15,'CONSULTA_MEDICA',NULL,1,'2026-07-11 14:01:11','SISTEMA','2026-07-11 17:34:36','SISTEMA',NULL,'NORMAL','PRIMERA_VEZ','PRESENCIAL'),(28,3,7,'2026-07-13 16:11:00','2026-07-13 16:26:00',15,'CANCELADA',NULL,1,'2026-07-11 14:11:30','SISTEMA','2026-07-21 19:03:33','ADMIN',NULL,'NORMAL','PRIMERA_VEZ','PRESENCIAL'),(29,3,7,'2026-07-20 17:30:00','2026-07-20 17:45:00',15,'NO_ASISTIO',NULL,1,'2026-07-11 15:30:23','SISTEMA','2026-07-12 10:03:28','SISTEMA',NULL,'NORMAL','PRIMERA_VEZ','PRESENCIAL'),(30,3,10,'2026-07-13 08:00:00','2026-07-13 08:15:00',15,'CONSULTA_MEDICA',NULL,1,'2026-07-11 16:47:43','SISTEMA','2026-07-12 10:00:09','SISTEMA',NULL,'NORMAL','PRIMERA_VEZ','PRESENCIAL'),(31,3,10,'2026-07-15 05:14:00','2026-07-15 05:29:00',15,'NO_ASISTIO',NULL,1,'2026-07-12 18:14:35','ADMIN','2026-07-12 18:42:13','ADMIN',NULL,'NORMAL','PRIMERA_VEZ','PRESENCIAL'),(32,3,7,'2026-07-16 20:39:00','2026-07-16 20:54:00',15,'CANCELADA',NULL,1,'2026-07-12 18:39:10','ADMIN','2026-07-18 20:59:34','ADMIN',NULL,'NORMAL','EMERGENCIA','PRESENCIAL'),(33,3,10,'2026-07-14 20:40:00','2026-07-14 20:55:00',15,'PROGRAMADA',NULL,1,'2026-07-12 18:40:21','ADMIN','2026-07-12 18:40:21',NULL,NULL,'NORMAL','PRIMERA_VEZ','PRESENCIAL'),(34,3,8,'2026-07-19 04:30:00','2026-07-19 04:45:00',15,'PROGRAMADA','    SE NOS MUERE',1,'2026-07-18 20:24:36','ADMIN','2026-07-18 20:24:36',NULL,NULL,'NORMAL','PRIMERA_VEZ','PRESENCIAL'),(35,3,31,'2026-07-20 11:08:00','2026-07-20 11:23:00',15,'PRECLINICA','    nwbfwge',1,'2026-07-18 21:09:00','ADMIN','2026-07-19 17:47:53','ADMIN',NULL,'NORMAL','PRIMERA_VEZ','PRESENCIAL'),(36,5,7,'2026-07-21 11:00:00','2026-07-21 11:15:00',15,'NO_ASISTIO','    xcxvbdnghrwedvs',1,'2026-07-19 17:47:44','ADMIN','2026-07-21 19:03:27','ADMIN',NULL,'NORMAL','PRIMERA_VEZ','PRESENCIAL'),(37,5,6,'2026-07-21 06:13:00','2026-07-21 06:28:00',15,'CONSULTA_MEDICA','    ',1,'2026-07-19 19:11:18','ADMIN','2026-07-19 21:11:01','ADMIN',NULL,'NORMAL','PRIMERA_VEZ','PRESENCIAL'),(38,5,7,'2026-07-20 04:40:00','2026-07-20 04:55:00',15,'PRECLINICA','    xccvnfhtr',1,'2026-07-19 23:36:04','ADMIN','2026-07-19 23:36:58','ADMIN',NULL,'URGENTE','PRIMERA_VEZ','PRESENCIAL'),(39,5,31,'2026-07-22 10:00:00','2026-07-22 10:15:00',15,'CONSULTA_MEDICA','    ',1,'2026-07-21 19:20:48','ADMIN','2026-07-21 19:25:49','ADMIN',NULL,'NORMAL','PROCEDIMIENTO','PRESENCIAL');
/*!40000 ALTER TABLE `tbl_citas` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_AUTO_VALUE_ON_ZERO' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `TR_AUDITORIA_CITAS_INSERT` AFTER INSERT ON `tbl_citas` FOR EACH ROW BEGIN
    CALL SP_REGISTRAR_BITACORA(
        COALESCE(NEW.ID_USUARIOCREADOR, 1),
        'CREACION_CITA',
        CONCAT('Cita creada para paciente ID: ', NEW.ID_PACIENTE, ' con doctor ID: ', NEW.ID_DOCTOR, ' - ', NEW.ESTADO),
        'CITAS',
        NEW.ID_CITA,
        'TBL_CITAS',
        NULL, NULL, 'EXITO', NULL,
        'TRIGGER'
    );
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_AUTO_VALUE_ON_ZERO' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `TR_AUDITORIA_CITAS_UPDATE` AFTER UPDATE ON `tbl_citas` FOR EACH ROW BEGIN
    IF OLD.ESTADO != NEW.ESTADO THEN
        CALL SP_REGISTRAR_BITACORA(
            COALESCE((SELECT ID_USUARIO FROM TBL_MS_USUARIO WHERE USUARIO = COALESCE(NEW.USUARIO_MODIFICACION, 'SISTEMA')), 1),
            'CAMBIO_ESTADO_CITA',
            CONCAT('Cita ID ', NEW.ID_CITA, ' cambió de ', OLD.ESTADO, ' a ', NEW.ESTADO),
            'CITAS',
            NEW.ID_CITA,
            'TBL_CITAS',
            NULL, NULL, 'EXITO', NULL,
            'TRIGGER'
        );
    END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `tbl_consulta_medica`
--

DROP TABLE IF EXISTS `tbl_consulta_medica`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tbl_consulta_medica` (
  `ID_CONSULTA` int NOT NULL AUTO_INCREMENT,
  `ID_CITA` int NOT NULL,
  `ID_PACIENTE` int NOT NULL,
  `ID_DOCTOR` int NOT NULL,
  `MOTIVO_CONSULTA` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `SINTOMAS` json DEFAULT NULL,
  `EXAMEN_FISICO` json DEFAULT NULL,
  `DIAGNOSTICO_PRINCIPAL` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `CODIGO_CIE10_PRINCIPAL` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `DIAGNOSTICO_SECUNDARIO` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `CODIGO_CIE10_SECUNDARIO` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `TRATAMIENTO` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `RECOMENDACIONES` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `OBSERVACIONES` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `FECHA_CONSULTA` datetime DEFAULT CURRENT_TIMESTAMP,
  `PROXIMA_CITA_RECOMENDADA` date DEFAULT NULL,
  `TIPO_CONSULTA` enum('GENERAL','ESPECIALIDAD','CONTROL','EMERGENCIA') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT 'GENERAL',
  `USUARIO_CREACION` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `USUARIO_MODIFICACION` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`ID_CONSULTA`),
  UNIQUE KEY `ID_CITA` (`ID_CITA`),
  KEY `ID_DOCTOR` (`ID_DOCTOR`),
  KEY `idx_consulta_cita` (`ID_CITA`),
  KEY `idx_consulta_paciente` (`ID_PACIENTE`),
  KEY `idx_consulta_fecha` (`FECHA_CONSULTA`),
  CONSTRAINT `tbl_consulta_medica_ibfk_1` FOREIGN KEY (`ID_CITA`) REFERENCES `tbl_citas` (`ID_CITA`) ON DELETE CASCADE,
  CONSTRAINT `tbl_consulta_medica_ibfk_2` FOREIGN KEY (`ID_PACIENTE`) REFERENCES `tbl_paciente` (`ID_PACIENTE`),
  CONSTRAINT `tbl_consulta_medica_ibfk_3` FOREIGN KEY (`ID_DOCTOR`) REFERENCES `tbl_ms_usuario` (`ID_USUARIO`)
) ENGINE=InnoDB AUTO_INCREMENT=26 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tbl_consulta_medica`
--

LOCK TABLES `tbl_consulta_medica` WRITE;
/*!40000 ALTER TABLE `tbl_consulta_medica` DISABLE KEYS */;
INSERT INTO `tbl_consulta_medica` VALUES (1,1,1,2,'CONTROL DE HIPERTENSIÓN ARTERIAL','[\"CEFALEA OCCIPITAL\", \"VISIÓN BORROSA OCASIONAL\", \"CANSANCIO\"]','{\"abdomen\": \"BLANDO, NO DOLOROSO\", \"cardiopulmonar\": \"RITMO CARDÍACO REGULAR\", \"cabeza_y_cuello\": \"NORMOCÉFALO\"}','HIPERTENSIÓN ARTERIAL ESENCIAL NO CONTROLADA','I10','CEFALEA TENSIONAL','G44.2','AJUSTAR DOSIS DE LOSARTAN A 100MG DIARIOS. AGREGAR HIDROCLOROTIAZIDA 12.5MG. CONTROL DE PRESIÓN ARTERIAL EN CASA.','DIETA BAJA EN SODIO. EJERCICIO AERÓBICO 30 MINUTOS DIARIOS. REDUCIR CONSUMO OF CAFÉ. CONTROL DE ESTRÉS.','PACIENTE CON HIPERTENSIÓN NO CONTROLADA A PESAR DE TRATAMIENTO ACTUAL. SE AJUSTA MEDICACIÓN Y SE SOLICITAN EXÁMENES.','2025-11-26 23:37:20','2024-02-15','CONTROL','DR.GARCIA','DR.GARCIA'),(2,2,2,2,'y','[\"h\"]','[\"h\"]','j',NULL,NULL,NULL,'j',NULL,NULL,'2025-11-27 00:52:35',NULL,'GENERAL','SISTEMA',NULL),(3,3,2,2,'uuu','[\"kkk\"]','[\"ooo\"]','ooo',NULL,NULL,NULL,'ooo','hui',NULL,'2025-11-27 00:55:16',NULL,'GENERAL','SISTEMA',NULL),(4,4,1,2,'ig','[\"i\"]','[\"i\"]','h',NULL,NULL,NULL,'k','u',NULL,'2025-11-27 01:11:32',NULL,'GENERAL','SISTEMA',NULL),(5,5,2,2,'u','[\"i\"]','[\"i\"]','i',NULL,NULL,NULL,'o','i',NULL,'2025-11-27 01:20:04',NULL,'GENERAL','SISTEMA',NULL),(6,6,2,2,'u','[\"i\"]','[\"o\"]','o',NULL,NULL,NULL,'o','o',NULL,'2025-11-27 01:23:14',NULL,'GENERAL','SISTEMA',NULL),(7,7,2,2,'i','[\"u\"]','[]','i',NULL,NULL,NULL,'k','k',NULL,'2025-11-27 01:25:51',NULL,'GENERAL','SISTEMA',NULL),(8,8,2,2,'j','[\"j\"]','[\"o\"]','k',NULL,NULL,NULL,'k',NULL,NULL,'2025-11-27 01:29:30',NULL,'GENERAL','SISTEMA',NULL),(9,9,1,2,'y','[\"i\"]','[\"o\"]','i',NULL,NULL,NULL,'o','i',NULL,'2025-11-27 01:46:00',NULL,'ESPECIALIDAD','SISTEMA',NULL),(10,10,1,2,'dolor de cabeza','[\"sdds\"]','[\"ijoj\"]','non',NULL,NULL,NULL,'ll','jj',NULL,'2025-11-27 02:05:59',NULL,'ESPECIALIDAD','SISTEMA',NULL),(11,11,2,2,'dolor de cabeza','[\"j0\"]','[\"ijo\"]','kp',NULL,NULL,NULL,'pk','jp',NULL,'2025-11-27 02:47:24',NULL,'EMERGENCIA','SISTEMA',NULL),(12,12,1,2,'j','[\"o\"]','[\"o\"]','o',NULL,NULL,NULL,'o','o',NULL,'2025-11-27 12:35:31',NULL,'GENERAL','SISTEMA',NULL),(13,13,1,2,'e','[\"w\"]','[\"i\"]','o',NULL,NULL,NULL,'o','o',NULL,'2025-11-27 14:13:04',NULL,'CONTROL','SISTEMA',NULL),(14,14,1,2,'rr','[\"rt\"]','[\"rt\"]','e',NULL,NULL,NULL,'e','d',NULL,'2025-11-27 14:18:15',NULL,'GENERAL','SISTEMA',NULL),(15,15,1,2,'uu','[\"oo\"]','[\"oo\"]','i',NULL,NULL,NULL,'p','o',NULL,'2025-11-27 14:23:13',NULL,'EMERGENCIA','SISTEMA',NULL),(16,16,1,2,'eer','[\"er\"]','[\"fg\"]','fg',NULL,NULL,NULL,'fg','rt',NULL,'2025-11-27 14:29:13',NULL,'GENERAL','SISTEMA',NULL),(17,17,2,2,'ii','[\"ii\"]','[\"oo\"]','jj',NULL,NULL,NULL,'uu','i',NULL,'2025-11-27 14:37:25',NULL,'EMERGENCIA','SISTEMA',NULL),(18,18,2,2,'oo','[\"o\"]','[\"k\"]','i',NULL,NULL,NULL,'4','r',NULL,'2025-11-27 15:41:59',NULL,'CONTROL','SISTEMA',NULL),(19,19,1,2,'k','[\"j\"]','[\"o\"]','o',NULL,NULL,NULL,'o','o',NULL,'2025-11-27 16:07:02',NULL,'EMERGENCIA','SISTEMA',NULL),(20,20,1,2,'jj','[\"k\"]','[\"oo\"]','kk',NULL,NULL,NULL,'pp','ll',NULL,'2025-11-27 16:25:11',NULL,'CONTROL','SISTEMA',NULL),(21,21,1,2,'kk','[\"kk\"]','[\"ll\"]','kk',NULL,NULL,NULL,'kk','ll',NULL,'2025-11-27 16:27:10',NULL,'GENERAL','SISTEMA',NULL),(22,22,2,2,'jj','[\"kk\"]','[\"l\"]','k',NULL,NULL,NULL,'l','l',NULL,'2025-11-27 17:20:35',NULL,'GENERAL','SISTEMA',NULL),(23,23,1,2,'j','[\"k\"]','[\"l\"]','j',NULL,NULL,NULL,'l','l',NULL,'2025-11-27 19:32:15',NULL,'GENERAL','SISTEMA',NULL),(24,24,1,2,'hii','[\"oo\"]','[\"ll\"]','kk',NULL,NULL,NULL,'oo','ll',NULL,'2025-11-28 14:32:52',NULL,'GENERAL','SISTEMA',NULL),(25,25,3,7,NULL,'[\"cxzvcxbvncfmhjrtyretwef\"]',NULL,'vbdngfjthreweasdsg',NULL,NULL,NULL,'grejyuo8698',NULL,NULL,'2026-07-11 11:58:01',NULL,'GENERAL','SISTEMA',NULL);
/*!40000 ALTER TABLE `tbl_consulta_medica` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_AUTO_VALUE_ON_ZERO' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `TR_AUDITORIA_CONSULTAS_INSERT` AFTER INSERT ON `tbl_consulta_medica` FOR EACH ROW BEGIN
    CALL SP_REGISTRAR_BITACORA(
        COALESCE(NEW.ID_DOCTOR, 1),
        'REGISTRO_CONSULTA',
        CONCAT('Consulta médica registrada para paciente ID: ', NEW.ID_PACIENTE, ' - Diagnóstico: ', COALESCE(LEFT(NEW.DIAGNOSTICO_PRINCIPAL, 50), 'SIN DIAGNÓSTICO')),
        'CONSULTAS',
        NEW.ID_CONSULTA,
        'TBL_CONSULTA_MEDICA',
        NULL, NULL, 'EXITO', NULL,
        'TRIGGER'
    );
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `tbl_doctor_especialidad`
--

DROP TABLE IF EXISTS `tbl_doctor_especialidad`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tbl_doctor_especialidad` (
  `ID_DOCTOR_ESPECIALIDAD` int NOT NULL AUTO_INCREMENT,
  `ID_DOCTOR` int NOT NULL,
  `ID_ESPECIALIDAD` int NOT NULL,
  `FECHA_ASIGNACION` date DEFAULT (curdate()),
  `ESTADO` enum('ACTIVA','INACTIVA') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT 'ACTIVA',
  `ES_PRIMARIA` tinyint(1) DEFAULT '0',
  `ANIOS_EXPERIENCIA` int DEFAULT '0',
  `FECHA_CREACION` datetime DEFAULT CURRENT_TIMESTAMP,
  `USUARIO_CREACION` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `FECHA_MODIFICACION` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `USUARIO_MODIFICACION` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`ID_DOCTOR_ESPECIALIDAD`),
  UNIQUE KEY `UNIQUE_TBL_DOCTOR_ESPECIALIDAD` (`ID_DOCTOR`,`ID_ESPECIALIDAD`),
  KEY `ID_ESPECIALIDAD` (`ID_ESPECIALIDAD`),
  KEY `idx_doctor_especialidad_estado` (`ESTADO`),
  CONSTRAINT `tbl_doctor_especialidad_ibfk_1` FOREIGN KEY (`ID_DOCTOR`) REFERENCES `tbl_ms_usuario` (`ID_USUARIO`) ON DELETE CASCADE,
  CONSTRAINT `tbl_doctor_especialidad_ibfk_2` FOREIGN KEY (`ID_ESPECIALIDAD`) REFERENCES `tbl_especialidades` (`ID_ESPECIALIDAD`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=17 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tbl_doctor_especialidad`
--

LOCK TABLES `tbl_doctor_especialidad` WRITE;
/*!40000 ALTER TABLE `tbl_doctor_especialidad` DISABLE KEYS */;
INSERT INTO `tbl_doctor_especialidad` VALUES (1,6,5,'2026-07-11','ACTIVA',0,0,'2026-07-11 15:26:38',NULL,'2026-07-11 15:26:38',NULL),(2,7,4,'2026-07-11','ACTIVA',0,0,'2026-07-11 15:26:48',NULL,'2026-07-11 15:26:48',NULL),(6,10,4,'2026-07-11','ACTIVA',0,0,'2026-07-11 18:44:27',NULL,'2026-07-11 18:44:27',NULL),(7,10,3,'2026-07-11','ACTIVA',0,0,'2026-07-11 18:44:27',NULL,'2026-07-11 18:44:27',NULL),(8,10,1,'2026-07-11','ACTIVA',0,0,'2026-07-11 18:44:27',NULL,'2026-07-11 18:44:27',NULL),(9,10,2,'2026-07-11','ACTIVA',0,0,'2026-07-11 18:44:27',NULL,'2026-07-11 18:44:27',NULL),(10,8,1,'2026-07-17','ACTIVA',0,0,'2026-07-17 20:29:17',NULL,'2026-07-17 20:29:17',NULL),(15,31,3,'2026-07-23','ACTIVA',0,0,'2026-07-23 18:42:07',NULL,'2026-07-23 18:42:07',NULL),(16,31,2,'2026-07-23','ACTIVA',0,0,'2026-07-23 18:42:07',NULL,'2026-07-23 18:42:07',NULL);
/*!40000 ALTER TABLE `tbl_doctor_especialidad` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tbl_especialidades`
--

DROP TABLE IF EXISTS `tbl_especialidades`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tbl_especialidades` (
  `ID_ESPECIALIDAD` int NOT NULL AUTO_INCREMENT,
  `NOMBRE_ESPECIALIDAD` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `DESCRIPCION` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `COLOR_HEXADECIMAL` varchar(7) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '#3498DB',
  `ICONO` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `ESTADO` enum('ACTIVA','INACTIVA') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT 'ACTIVA',
  `FECHA_CREACION` datetime DEFAULT CURRENT_TIMESTAMP,
  `USUARIO_CREACION` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `USUARIO_MODIFICACION` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`ID_ESPECIALIDAD`),
  UNIQUE KEY `NOMBRE_ESPECIALIDAD` (`NOMBRE_ESPECIALIDAD`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tbl_especialidades`
--

LOCK TABLES `tbl_especialidades` WRITE;
/*!40000 ALTER TABLE `tbl_especialidades` DISABLE KEYS */;
INSERT INTO `tbl_especialidades` VALUES (1,'MEDICINA GENERAL','ATENCIÓN PRIMARIA Y GENERAL','#3498DB',NULL,'ACTIVA','2025-11-26 23:37:20','SISTEMA',NULL),(2,'PEDIATRÍA','ESPECIALIDAD EN NIÑOS','#3498DB',NULL,'ACTIVA','2025-11-26 23:37:20','SISTEMA',NULL),(3,'GINECOLOGÍA','SALUD FEMENINA','#3498DB',NULL,'ACTIVA','2025-11-26 23:37:20','SISTEMA',NULL),(4,'CARDIOLOGÍA','ESPECIALIDAD DEL CORAZÓN','#3498db','fas fa-heartbeat','ACTIVA','2025-11-26 23:37:20','SISTEMA','ADMIN'),(5,'DERMATOLOGÍA','ESPECIALIDAD DE LA PIEL','#3498db','fas fa-syringe','ACTIVA','2025-11-26 23:37:20','SISTEMA','ADMIN');
/*!40000 ALTER TABLE `tbl_especialidades` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tbl_historial_medico`
--

DROP TABLE IF EXISTS `tbl_historial_medico`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tbl_historial_medico` (
  `ID_HISTORIAL` int NOT NULL AUTO_INCREMENT,
  `ID_PACIENTE` int NOT NULL,
  `ALERGIAS` json DEFAULT NULL,
  `ENFERMEDADES_CRONICAS` json DEFAULT NULL,
  `CIRUGIAS_PREVIAS` json DEFAULT NULL,
  `MEDICAMENTOS_ACTUALES` json DEFAULT NULL,
  `ANTECEDENTES_FAMILIARES` json DEFAULT NULL,
  `HABITOS` json DEFAULT NULL COMMENT 'TABACO, ALCOHOL, EJERCICIO, ETC.',
  `VACUNAS` json DEFAULT NULL,
  `NOTAS_IMPORTANTES` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `FECHA_ACTUALIZACION` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `ID_USUARIO_ACTUALIZO` int DEFAULT NULL,
  `USUARIO_CREACION` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `USUARIO_MODIFICACION` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`ID_HISTORIAL`),
  UNIQUE KEY `ID_PACIENTE` (`ID_PACIENTE`),
  KEY `ID_USUARIO_ACTUALIZO` (`ID_USUARIO_ACTUALIZO`),
  CONSTRAINT `tbl_historial_medico_ibfk_1` FOREIGN KEY (`ID_PACIENTE`) REFERENCES `tbl_paciente` (`ID_PACIENTE`) ON DELETE CASCADE,
  CONSTRAINT `tbl_historial_medico_ibfk_2` FOREIGN KEY (`ID_USUARIO_ACTUALIZO`) REFERENCES `tbl_ms_usuario` (`ID_USUARIO`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tbl_historial_medico`
--

LOCK TABLES `tbl_historial_medico` WRITE;
/*!40000 ALTER TABLE `tbl_historial_medico` DISABLE KEYS */;
INSERT INTO `tbl_historial_medico` VALUES (1,1,'[\"PENICILINA\", \"MARISCOS\"]','[\"HIPERTENSIÓN ARTERIAL\"]','[\"APENDICECTOMÍA (2010)\"]','[\"LOSARTAN 100MG\", \"HIDROCLOROTIAZIDA 12.5MG\", \"ASPIRINA 100MG\"]','{\"MADRE\": \"HIPERTENSIÓN\", \"PADRE\": \"DIABETES\"}','{\"TABACO\": \"NO\", \"ALCOHOL\": \"OCASIONAL\", \"EJERCICIO\": \"3_VECES_POR_SEMANA\"}','[\"INFLUENZA_2023\", \"TÉTANOS_2018\"]','PACIENTE CON HIPERTENSIÓN CONTROLADA. REVISIONES CADA 6 MESES.','2025-11-26 23:37:20',2,'ADMIN','DR.GARCIA'),(2,2,'[]','[\"DIABETES TIPO 2\"]','[\"COLECISTECTOMÍA (2015)\"]','[\"METFORMINA 850MG\", \"GLIBENCLAMIDA 5MG\"]','{\"PADRE\": \"DIABETES\", \"HERMANO\": \"HIPERTENSIÓN\"}','{\"TABACO\": \"NO\", \"ALCOHOL\": \"MODERADO\", \"EJERCICIO\": \"CAMINATAS_DIARIAS\"}','[\"INFLUENZA_2023\", \"COVID-19_COMPLETA\"]','DIABÉTICO CONTROLADO. USO DE GLUCÓMETRO DIARIO.','2025-11-26 23:37:20',1,'ADMIN',NULL),(3,3,'[\"FDBGNRTHREFWDV\"]','[\"VFBGFNYJRYETWERG\"]','[\"YU5T4332FGBD\"]','[\"FDGNRYJT5YTWERG\"]','[]','[]','[\"FBGFNYRJEYTWRGH\"]','','2026-07-17 17:16:51',NULL,'ADMIN','ADMIN'),(4,5,'[\"rgbthntmyjhtnyj5\"]','[\"brrebefbeb\"]','[\"nhnbbbbbbb\"]','[\"um6m6u6mu\"]',NULL,NULL,'[\"bbrbbrbrb\"]',NULL,'2026-07-19 17:45:54',NULL,'ADMIN',NULL),(5,6,'[\"HGJ\", \"GJRT\"]','[\"MFGFMH\"]','[\"BVN BGHFJHDGF\"]','[\"GHMGDNGFMH\"]',NULL,NULL,'[\"BVMHFDHGF\"]',NULL,'2026-07-26 18:42:47',NULL,'ADMIN','ADMIN');
/*!40000 ALTER TABLE `tbl_historial_medico` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tbl_inventario_medicamentos`
--

DROP TABLE IF EXISTS `tbl_inventario_medicamentos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tbl_inventario_medicamentos` (
  `ID_MEDICAMENTO` int NOT NULL AUTO_INCREMENT,
  `NOMBRE_MEDICAMENTO` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `NOMBRE_GENERICO` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `DESCRIPCION` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `PRESENTACION` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `CONCENTRACION` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `VIA_ADMINISTRACION` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `STOCK_ACTUAL` int DEFAULT '0',
  `STOCK_MINIMO` int DEFAULT '10',
  `STOCK_MAXIMO` int DEFAULT '100',
  `PRECIO_COMPRA` decimal(10,2) DEFAULT NULL,
  `PRECIO_VENTA` decimal(10,2) DEFAULT NULL,
  `LOTE` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `FECHA_VENCIMIENTO` date DEFAULT NULL,
  `PROVEEDOR` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `REQUIERE_RECETA` tinyint(1) DEFAULT '1',
  `ESTADO` enum('ACTIVO','INACTIVO','VENCIDO') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT 'ACTIVO',
  `FECHA_REGISTRO` datetime DEFAULT CURRENT_TIMESTAMP,
  `ID_USUARIO_REGISTRO` int DEFAULT NULL,
  `USUARIO_CREACION` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `USUARIO_MODIFICACION` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`ID_MEDICAMENTO`),
  KEY `ID_USUARIO_REGISTRO` (`ID_USUARIO_REGISTRO`),
  KEY `idx_medicamento_nombre` (`NOMBRE_MEDICAMENTO`),
  KEY `idx_medicamento_vencimiento` (`FECHA_VENCIMIENTO`),
  KEY `idx_medicamento_stock` (`STOCK_ACTUAL`),
  CONSTRAINT `tbl_inventario_medicamentos_ibfk_1` FOREIGN KEY (`ID_USUARIO_REGISTRO`) REFERENCES `tbl_ms_usuario` (`ID_USUARIO`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tbl_inventario_medicamentos`
--

LOCK TABLES `tbl_inventario_medicamentos` WRITE;
/*!40000 ALTER TABLE `tbl_inventario_medicamentos` DISABLE KEYS */;
INSERT INTO `tbl_inventario_medicamentos` VALUES (1,'LOSARTAN','LOSARTAN POTÁSICO','ANTAGONISTA DE RECEPTORES DE ANGIOTENSINA II','TABLETAS','100MG','ORAL',102,20,200,3.50,5.50,'LOT-202401-001','2025-12-31','LABORATORIOS FARMACÉUTICOS S.A.',1,'ACTIVO','2025-11-26 23:37:20',1,'ADMIN','ADMIN'),(2,'HIDROCLOROTIAZIDA','HIDROCLOROTIAZIDA','DIURÉTICO TIAZÍDICO','TABLETAS','12.5MG','ORAL',150,30,300,1.80,3.20,'LOT-202401-002','2025-10-31','LABORATORIOS MÉDICOS HONDUREÑOS',1,'ACTIVO','2025-11-26 23:37:20',1,'ADMIN','ADMIN'),(3,'Antibióticos','Antibióticos',NULL,'tabletas',NULL,NULL,40,10,100,0.00,23.00,NULL,'2025-10-27',NULL,1,'ACTIVO','2025-11-27 12:28:45',1,'ADMIN_SISTEMA','ADMIN_TEMPORAL');
/*!40000 ALTER TABLE `tbl_inventario_medicamentos` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_AUTO_VALUE_ON_ZERO' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `TR_AUDITORIA_MEDICAMENTOS_INSERT` AFTER INSERT ON `tbl_inventario_medicamentos` FOR EACH ROW BEGIN
    CALL SP_REGISTRAR_BITACORA(
        COALESCE(NEW.ID_USUARIO_REGISTRO, 1),
        'CREACION_MEDICAMENTO',
        CONCAT('Medicamento agregado: ', NEW.NOMBRE_MEDICAMENTO, ' - Stock: ', NEW.STOCK_ACTUAL),
        'FARMACIA',
        NEW.ID_MEDICAMENTO,
        'TBL_INVENTARIO_MEDICAMENTO',
        NULL, NULL, 'EXITO', NULL,
        'TRIGGER'
    );
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_AUTO_VALUE_ON_ZERO' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `TR_AUDITORIA_MEDICAMENTOS_UPDATE` AFTER UPDATE ON `tbl_inventario_medicamentos` FOR EACH ROW BEGIN
    DECLARE v_cambios TEXT DEFAULT '';
    DECLARE v_id_usuario_modificador INT;
    
    IF OLD.STOCK_ACTUAL != NEW.STOCK_ACTUAL THEN
        SET v_cambios = CONCAT(v_cambios, 'Stock: ', OLD.STOCK_ACTUAL, ' → ', NEW.STOCK_ACTUAL, '; ');
    END IF;
    
    IF OLD.PRECIO_VENTA != NEW.PRECIO_VENTA THEN
        SET v_cambios = CONCAT(v_cambios, 'Precio: ', OLD.PRECIO_VENTA, ' → ', NEW.PRECIO_VENTA, '; ');
    END IF;
    
    IF OLD.ESTADO != NEW.ESTADO THEN
        SET v_cambios = CONCAT(v_cambios, 'Estado: ', OLD.ESTADO, ' → ', NEW.ESTADO, '; ');
    END IF;
    
    IF v_cambios != '' THEN
        -- Buscar ID del usuario modificador
        SELECT COALESCE(ID_USUARIO, 1) INTO v_id_usuario_modificador 
        FROM TBL_MS_USUARIO 
        WHERE USUARIO = COALESCE(NEW.USUARIO_MODIFICACION, 'SISTEMA')
        LIMIT 1;
        
        CALL SP_REGISTRAR_BITACORA(
            v_id_usuario_modificador,
            'ACTUALIZACION_MEDICAMENTO',
            CONCAT('Medicamento actualizado: ', NEW.NOMBRE_MEDICAMENTO, ' - Cambios: ', v_cambios),
            'FARMACIA',
            NEW.ID_MEDICAMENTO,
            'TBL_INVENTARIO_MEDICAMENTO',
            NULL, NULL, 'EXITO', NULL,
            'TRIGGER'
        );
    END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `tbl_ms_bitacora`
--

DROP TABLE IF EXISTS `tbl_ms_bitacora`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tbl_ms_bitacora` (
  `ID_BITACORA` int NOT NULL AUTO_INCREMENT,
  `ID_USUARIO` int DEFAULT NULL,
  `FECHA_HORA` datetime DEFAULT CURRENT_TIMESTAMP,
  `ACCION` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `DESCRIPCION` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `MODULO` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `ID_REGISTRO_AFECTADO` int DEFAULT NULL,
  `TABLA_AFECTADA` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `IP_CLIENTE` varchar(45) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `USER_AGENT` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `ESTADO_OPERACION` enum('EXITO','ERROR','ADVERTENCIA') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT 'EXITO',
  `DETALLE_ERROR` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `USUARIO_CREACION` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `FECHA_CREACION` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`ID_BITACORA`),
  KEY `idx_bitacora_usuario` (`ID_USUARIO`),
  KEY `idx_bitacora_fecha` (`FECHA_HORA`),
  KEY `idx_bitacora_modulo` (`MODULO`),
  KEY `idx_bitacora_accion` (`ACCION`),
  CONSTRAINT `tbl_ms_bitacora_ibfk_1` FOREIGN KEY (`ID_USUARIO`) REFERENCES `tbl_ms_usuario` (`ID_USUARIO`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=1490 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tbl_ms_bitacora`
--

LOCK TABLES `tbl_ms_bitacora` WRITE;
/*!40000 ALTER TABLE `tbl_ms_bitacora` DISABLE KEYS */;
INSERT INTO `tbl_ms_bitacora` VALUES (953,NULL,'2026-07-16 21:17:46','ACTUALIZACION_USUARIO','Usuario actualizado: ADMIN - Cambios: Actualización general del usuario','USUARIOS',1,'TBL_MS_USUARIO',NULL,NULL,'EXITO',NULL,'TRIGGER','2026-07-16 21:17:46'),(954,1,'2026-07-16 21:17:46','LOGIN','Inicio de sesión exitoso','AUTENTICACIÓN',NULL,NULL,'127.0.0.1','Sistema','EXITO',NULL,'SISTEMA_WEB','2026-07-16 21:17:46'),(955,1,'2026-07-16 21:18:18','CREACION_ROL','Nuevo rol creado: COSINERO','ROLES',28,'TBL_MS_ROLES',NULL,NULL,'EXITO',NULL,'TRIGGER','2026-07-16 21:18:18'),(956,NULL,'2026-07-17 06:50:44','CREACION_ROL','Nuevo rol creado: LOCA','ROLES',29,'TBL_MS_ROLES',NULL,NULL,'EXITO',NULL,'TRIGGER','2026-07-17 06:50:44'),(957,NULL,'2026-07-17 06:54:07','CREACION_ROL','Nuevo rol creado: LOCA','ROLES',30,'TBL_MS_ROLES',NULL,NULL,'EXITO',NULL,'TRIGGER','2026-07-17 06:54:07'),(958,NULL,'2026-07-17 17:01:03','ACTUALIZACION_USUARIO','Usuario actualizado: ADMIN - Cambios: Actualización general del usuario','USUARIOS',1,'TBL_MS_USUARIO',NULL,NULL,'EXITO',NULL,'TRIGGER','2026-07-17 17:01:03'),(959,1,'2026-07-17 17:01:03','LOGIN','Inicio de sesión exitoso','AUTENTICACIÓN',NULL,NULL,'127.0.0.1','Sistema','EXITO',NULL,'SISTEMA_WEB','2026-07-17 17:01:03'),(960,1,'2026-07-17 17:02:23','CREACION_ROL','Nuevo rol creado: COLERICOS','ROLES',31,'TBL_MS_ROLES',NULL,NULL,'EXITO',NULL,'TRIGGER','2026-07-17 17:02:23'),(961,1,'2026-07-17 17:16:51','ACTUALIZACION_PACIENTE','Paciente actualizado: Marlon Enrique Martinez Ponce','PACIENTES',3,'TBL_PACIENTE',NULL,NULL,'EXITO',NULL,'TRIGGER','2026-07-17 17:16:51'),(962,1,'2026-07-17 17:16:51','ACTUALIZACION_PACIENTE','Paciente actualizado: Marlon Enrique Martinez Ponce','PACIENTES',3,'TBL_PACIENTE',NULL,NULL,'EXITO',NULL,'TRIGGER','2026-07-17 17:16:51'),(963,1,'2026-07-17 17:18:43','CREACION_ROL','Nuevo rol creado: COLERICOSV','ROLES',32,'TBL_MS_ROLES',NULL,NULL,'EXITO',NULL,'TRIGGER','2026-07-17 17:18:43'),(964,NULL,'2026-07-17 17:27:42','ACTUALIZACION_USUARIO','Usuario actualizado: Marpon - Cambios: Actualización general del usuario','USUARIOS',21,'TBL_MS_USUARIO',NULL,NULL,'EXITO',NULL,'TRIGGER','2026-07-17 17:27:42'),(965,NULL,'2026-07-17 17:27:42','LOGIN','Inicio de sesión exitoso','AUTENTICACIÓN',NULL,NULL,'127.0.0.1','Sistema','EXITO',NULL,'SISTEMA_WEB','2026-07-17 17:27:42'),(966,NULL,'2026-07-17 17:28:37','ACTUALIZACION_USUARIO','Usuario actualizado: ADMIN - Cambios: Actualización general del usuario','USUARIOS',1,'TBL_MS_USUARIO',NULL,NULL,'EXITO',NULL,'TRIGGER','2026-07-17 17:28:37'),(967,1,'2026-07-17 17:28:37','LOGIN','Inicio de sesión exitoso','AUTENTICACIÓN',NULL,NULL,'127.0.0.1','Sistema','EXITO',NULL,'SISTEMA_WEB','2026-07-17 17:28:37'),(968,1,'2026-07-17 17:30:40','ACTUALIZACION_USUARIO','Usuario actualizado: Marpon - Cambios: Actualización general del usuario','USUARIOS',21,'TBL_MS_USUARIO',NULL,NULL,'EXITO',NULL,'TRIGGER','2026-07-17 17:30:40'),(969,1,'2026-07-17 17:30:40','ACTUALIZACION_USUARIO','Usuario Marpon actualizado. Rol: 27. Especialidades: ','USUARIOS',21,'TBL_MS_USUARIO','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','EXITO',NULL,'SISTEMA_WEB','2026-07-17 17:30:40'),(970,1,'2026-07-17 18:06:00','ACCESO_CITAS','Acceso a la vista de citas','CITAS',NULL,'TBL_CITAS','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','EXITO',NULL,'SISTEMA_WEB','2026-07-17 18:06:00'),(971,NULL,'2026-07-17 18:48:38','ACTUALIZACION_USUARIO','Usuario actualizado: ADMIN - Cambios: Actualización general del usuario','USUARIOS',1,'TBL_MS_USUARIO',NULL,NULL,'EXITO',NULL,'TRIGGER','2026-07-17 18:48:38'),(972,1,'2026-07-17 18:48:38','LOGIN','Inicio de sesión exitoso','AUTENTICACIÓN',NULL,NULL,'127.0.0.1','Sistema','EXITO',NULL,'SISTEMA_WEB','2026-07-17 18:48:38'),(973,1,'2026-07-17 18:48:46','ACCESO_CITAS','Acceso a la vista de citas','CITAS',NULL,'TBL_CITAS','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','EXITO',NULL,'SISTEMA_WEB','2026-07-17 18:48:46'),(974,1,'2026-07-17 18:49:08','ACCESO_CITAS','Acceso a la vista de citas','CITAS',NULL,'TBL_CITAS','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','EXITO',NULL,'SISTEMA_WEB','2026-07-17 18:49:08'),(975,NULL,'2026-07-17 19:00:19','ACTUALIZACION_USUARIO','Usuario actualizado: ADMIN - Cambios: Actualización general del usuario','USUARIOS',1,'TBL_MS_USUARIO',NULL,NULL,'EXITO',NULL,'TRIGGER','2026-07-17 19:00:19'),(976,1,'2026-07-17 19:00:20','LOGIN','Inicio de sesión exitoso','AUTENTICACIÓN',NULL,NULL,'127.0.0.1','Sistema','EXITO',NULL,'SISTEMA_WEB','2026-07-17 19:00:20'),(977,NULL,'2026-07-17 19:02:07','ACTUALIZACION_USUARIO','Usuario actualizado: ADMIN - Cambios: Actualización general del usuario','USUARIOS',1,'TBL_MS_USUARIO',NULL,NULL,'EXITO',NULL,'TRIGGER','2026-07-17 19:02:07'),(978,1,'2026-07-17 19:02:07','LOGIN','Inicio de sesión exitoso','AUTENTICACIÓN',NULL,NULL,'127.0.0.1','Sistema','EXITO',NULL,'SISTEMA_WEB','2026-07-17 19:02:07'),(979,NULL,'2026-07-17 19:10:22','ACTUALIZACION_USUARIO','Usuario actualizado: ADMIN - Cambios: Actualización general del usuario','USUARIOS',1,'TBL_MS_USUARIO',NULL,NULL,'EXITO',NULL,'TRIGGER','2026-07-17 19:10:22'),(980,1,'2026-07-17 19:10:22','LOGIN','Inicio de sesión exitoso','AUTENTICACIÓN',NULL,NULL,'127.0.0.1','Sistema','EXITO',NULL,'SISTEMA_WEB','2026-07-17 19:10:22'),(981,NULL,'2026-07-17 19:11:07','ACTUALIZACION_USUARIO','Usuario actualizado: ADMIN - Cambios: Actualización general del usuario','USUARIOS',1,'TBL_MS_USUARIO',NULL,NULL,'EXITO',NULL,'TRIGGER','2026-07-17 19:11:07'),(982,1,'2026-07-17 19:11:07','LOGIN','Inicio de sesión exitoso','AUTENTICACIÓN',NULL,NULL,'127.0.0.1','Sistema','EXITO',NULL,'SISTEMA_WEB','2026-07-17 19:11:07'),(983,NULL,'2026-07-17 19:18:53','ACTUALIZACION_USUARIO','Usuario actualizado: ADMIN - Cambios: Actualización general del usuario','USUARIOS',1,'TBL_MS_USUARIO',NULL,NULL,'EXITO',NULL,'TRIGGER','2026-07-17 19:18:53'),(984,1,'2026-07-17 19:18:53','LOGIN','Inicio de sesión exitoso','AUTENTICACIÓN',NULL,NULL,'127.0.0.1','Sistema','EXITO',NULL,'SISTEMA_WEB','2026-07-17 19:18:53'),(985,1,'2026-07-17 19:30:54','ELIMINACION_USUARIO','Usuario Marpon (ID 21) eliminado permanentemente','USUARIOS',21,'TBL_MS_USUARIO','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','EXITO',NULL,'SISTEMA_WEB','2026-07-17 19:30:54'),(986,1,'2026-07-17 19:31:16','CREACION_ROL','Nuevo rol creado: MANTENIMIENTO','ROLES',33,'TBL_MS_ROLES',NULL,NULL,'EXITO',NULL,'TRIGGER','2026-07-17 19:31:16'),(987,1,'2026-07-17 19:34:24','CREACION_ROL','Nuevo rol creado: lOCAS','ROLES',34,'TBL_MS_ROLES',NULL,NULL,'EXITO',NULL,'TRIGGER','2026-07-17 19:34:24'),(988,1,'2026-07-17 19:59:00','CREACION_ROL','Nuevo rol creado: loca','ROLES',35,'TBL_MS_ROLES',NULL,NULL,'EXITO',NULL,'TRIGGER','2026-07-17 19:59:00'),(989,1,'2026-07-17 20:01:12','CREACION_ROL','Nuevo rol creado: LOCO','ROLES',36,'TBL_MS_ROLES',NULL,NULL,'EXITO',NULL,'TRIGGER','2026-07-17 20:01:12'),(990,NULL,'2026-07-17 20:01:16','CREACION_USUARIO','Nuevo usuario creado: Marpon - Marlon Enrique Martinez Ponce','USUARIOS',22,'TBL_MS_USUARIO',NULL,NULL,'EXITO',NULL,'TRIGGER','2026-07-17 20:01:16'),(991,NULL,'2026-07-17 20:01:16','REGISTRO_MODAL','Nuevo usuario registrado desde modal: Marpon con rol 5','AUTENTICACION',22,'TBL_MS_USUARIO','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','EXITO',NULL,'SISTEMA_WEB','2026-07-17 20:01:16'),(992,1,'2026-07-17 20:12:52','ELIMINACION_USUARIO','Usuario Marpon (ID 22) eliminado permanentemente','USUARIOS',22,'TBL_MS_USUARIO','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','EXITO',NULL,'SISTEMA_WEB','2026-07-17 20:12:52'),(993,1,'2026-07-17 20:13:46','CREACION_ROL','Nuevo rol creado: MANTENIMIENTO','ROLES',37,'TBL_MS_ROLES',NULL,NULL,'EXITO',NULL,'TRIGGER','2026-07-17 20:13:46'),(994,NULL,'2026-07-17 20:13:48','CREACION_USUARIO','Nuevo usuario creado: Marpon - Marlon Enrique Martinez Ponce','USUARIOS',23,'TBL_MS_USUARIO',NULL,NULL,'EXITO',NULL,'TRIGGER','2026-07-17 20:13:48'),(995,NULL,'2026-07-17 20:13:48','REGISTRO_MODAL','Nuevo usuario registrado desde modal: Marpon con rol 5','AUTENTICACION',23,'TBL_MS_USUARIO','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','EXITO',NULL,'SISTEMA_WEB','2026-07-17 20:13:48'),(996,1,'2026-07-17 20:13:58','ACTUALIZACION_USUARIO','Usuario actualizado: Marpon - Cambios: Actualización general del usuario','USUARIOS',23,'TBL_MS_USUARIO',NULL,NULL,'EXITO',NULL,'TRIGGER','2026-07-17 20:13:58'),(997,1,'2026-07-17 20:13:58','ACTUALIZACION_USUARIO','Usuario Marpon actualizado. Rol: 37. Especialidades: ','USUARIOS',23,'TBL_MS_USUARIO','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','EXITO',NULL,'SISTEMA_WEB','2026-07-17 20:13:58'),(998,1,'2026-07-17 20:15:04','ELIMINACION_USUARIO','Usuario Marpon (ID 23) eliminado permanentemente','USUARIOS',23,'TBL_MS_USUARIO','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','EXITO',NULL,'SISTEMA_WEB','2026-07-17 20:15:04'),(999,NULL,'2026-07-17 20:16:12','CREACION_USUARIO','Nuevo usuario creado: Marpon - Marlon Enrique Martinez Ponce','USUARIOS',24,'TBL_MS_USUARIO',NULL,NULL,'EXITO',NULL,'TRIGGER','2026-07-17 20:16:12'),(1000,NULL,'2026-07-17 20:16:12','REGISTRO_MODAL','Nuevo usuario registrado desde modal: Marpon con rol 5','AUTENTICACION',24,'TBL_MS_USUARIO','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','EXITO',NULL,'SISTEMA_WEB','2026-07-17 20:16:12'),(1001,NULL,'2026-07-17 20:29:17','ACTUALIZACION_USUARIO','Usuario actualizado: DRMoisésHenriquez - Cambios: Actualización general del usuario','USUARIOS',8,'TBL_MS_USUARIO',NULL,NULL,'EXITO',NULL,'TRIGGER','2026-07-17 20:29:17'),(1002,1,'2026-07-17 20:29:17','ACTUALIZACION_USUARIO','Usuario DRMoisésHenriquez actualizado. Rol: 2. Especialidades: 1','USUARIOS',8,'TBL_MS_USUARIO','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','EXITO',NULL,'SISTEMA_WEB','2026-07-17 20:29:17'),(1003,NULL,'2026-07-17 20:29:27','ACTUALIZACION_USUARIO','Usuario actualizado: Marpon - Cambios: Actualización general del usuario','USUARIOS',24,'TBL_MS_USUARIO',NULL,NULL,'EXITO',NULL,'TRIGGER','2026-07-17 20:29:27'),(1004,1,'2026-07-17 20:29:27','ACTUALIZACION_USUARIO','Usuario Marpon actualizado. Rol: 2. Especialidades: 3, 2','USUARIOS',24,'TBL_MS_USUARIO','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','EXITO',NULL,'SISTEMA_WEB','2026-07-17 20:29:27'),(1005,NULL,'2026-07-17 20:30:39','CREACION_USUARIO','Nuevo usuario creado: Maeor0 - nghrgfasdbsfga','USUARIOS',25,'TBL_MS_USUARIO',NULL,NULL,'EXITO',NULL,'TRIGGER','2026-07-17 20:30:39'),(1006,NULL,'2026-07-17 20:30:39','REGISTRO_MODAL','Nuevo usuario registrado desde modal: Maeor0 con rol 1','AUTENTICACION',25,'TBL_MS_USUARIO','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','EXITO',NULL,'SISTEMA_WEB','2026-07-17 20:30:39'),(1007,NULL,'2026-07-17 20:31:07','CREACION_ROL','Nuevo rol creado: MANTENIMIENTO','ROLES',38,'TBL_MS_ROLES',NULL,NULL,'EXITO',NULL,'TRIGGER','2026-07-17 20:31:07'),(1008,1,'2026-07-17 20:31:29','ELIMINACION_USUARIO','Usuario Maeor0 (ID 25) eliminado permanentemente','USUARIOS',25,'TBL_MS_USUARIO','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','EXITO',NULL,'SISTEMA_WEB','2026-07-17 20:31:29'),(1009,NULL,'2026-07-17 20:32:14','CREACION_ROL','Nuevo rol creado: DISEÑADOR','ROLES',39,'TBL_MS_ROLES',NULL,NULL,'EXITO',NULL,'TRIGGER','2026-07-17 20:32:14'),(1010,NULL,'2026-07-17 20:33:06','CREACION_USUARIO','Nuevo usuario creado: dsgh55 - fdgjrtewgshf','USUARIOS',26,'TBL_MS_USUARIO',NULL,NULL,'EXITO',NULL,'TRIGGER','2026-07-17 20:33:06'),(1011,NULL,'2026-07-17 20:33:06','REGISTRO_MODAL','Nuevo usuario registrado desde modal: dsgh55 con rol 39','AUTENTICACION',26,'TBL_MS_USUARIO','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','EXITO',NULL,'SISTEMA_WEB','2026-07-17 20:33:06'),(1012,1,'2026-07-17 20:33:36','ELIMINACION_USUARIO','Usuario dsgh55 (ID 26) eliminado permanentemente','USUARIOS',26,'TBL_MS_USUARIO','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','EXITO',NULL,'SISTEMA_WEB','2026-07-17 20:33:36'),(1013,NULL,'2026-07-17 20:34:04','CREACION_ROL','Nuevo rol creado: DISEÑADOR','ROLES',40,'TBL_MS_ROLES',NULL,NULL,'EXITO',NULL,'TRIGGER','2026-07-17 20:34:04'),(1014,NULL,'2026-07-17 20:34:07','CREACION_USUARIO','Nuevo usuario creado: VDSDFAD33 - SADVFBGWEF','USUARIOS',27,'TBL_MS_USUARIO',NULL,NULL,'EXITO',NULL,'TRIGGER','2026-07-17 20:34:07'),(1015,NULL,'2026-07-17 20:34:07','REGISTRO_MODAL','Nuevo usuario registrado desde modal: VDSDFAD33 con rol 40','AUTENTICACION',27,'TBL_MS_USUARIO','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','EXITO',NULL,'SISTEMA_WEB','2026-07-17 20:34:07'),(1016,NULL,'2026-07-17 20:35:46','ACTUALIZACION_USUARIO','Usuario actualizado: DRACelestePinto - Cambios: Actualización general del usuario','USUARIOS',9,'TBL_MS_USUARIO',NULL,NULL,'EXITO',NULL,'TRIGGER','2026-07-17 20:35:46'),(1017,1,'2026-07-17 20:35:46','ACTUALIZACION_USUARIO','Usuario DRACelestePinto actualizado. Rol: 3. Especialidades: ','USUARIOS',9,'TBL_MS_USUARIO','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','EXITO',NULL,'SISTEMA_WEB','2026-07-17 20:35:46'),(1018,NULL,'2026-07-17 20:38:22','CREACION_ROL','Nuevo rol creado: UNIFICADOR','ROLES',41,'TBL_MS_ROLES',NULL,NULL,'EXITO',NULL,'TRIGGER','2026-07-17 20:38:22'),(1019,1,'2026-07-17 20:47:03','ELIMINACION_USUARIO','Usuario VDSDFAD33 (ID 27) eliminado permanentemente','USUARIOS',27,'TBL_MS_USUARIO','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','EXITO',NULL,'SISTEMA_WEB','2026-07-17 20:47:03'),(1020,NULL,'2026-07-17 20:47:44','CREACION_ROL','Nuevo rol creado: DISEÑADOR','ROLES',42,'TBL_MS_ROLES',NULL,NULL,'EXITO',NULL,'TRIGGER','2026-07-17 20:47:44'),(1021,1,'2026-07-17 20:51:24','ELIMINACION_USUARIO','Usuario Marpon (ID 24) eliminado permanentemente','USUARIOS',24,'TBL_MS_USUARIO','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','EXITO',NULL,'SISTEMA_WEB','2026-07-17 20:51:24'),(1022,1,'2026-07-17 20:51:36','ELIMINACION_USUARIO','Usuario Morales22 (ID 20) eliminado permanentemente','USUARIOS',20,'TBL_MS_USUARIO','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','EXITO',NULL,'SISTEMA_WEB','2026-07-17 20:51:36'),(1023,NULL,'2026-07-17 20:52:51','CREACION_ROL','Nuevo rol creado: MANTENIMIENTO','ROLES',43,'TBL_MS_ROLES',NULL,NULL,'EXITO',NULL,'TRIGGER','2026-07-17 20:52:51'),(1024,NULL,'2026-07-17 20:52:53','CREACION_USUARIO','Nuevo usuario creado: Marpon - Marlon Enrique Martinez Ponce','USUARIOS',28,'TBL_MS_USUARIO',NULL,NULL,'EXITO',NULL,'TRIGGER','2026-07-17 20:52:53'),(1025,NULL,'2026-07-17 20:52:53','REGISTRO_MODAL','Nuevo usuario registrado desde modal: Marpon con rol 43','AUTENTICACION',28,'TBL_MS_USUARIO','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','EXITO',NULL,'SISTEMA_WEB','2026-07-17 20:52:53'),(1026,NULL,'2026-07-17 21:13:25','CREACION_ROL','Nuevo rol creado: DISEÑADOR','ROLES',44,'TBL_MS_ROLES',NULL,NULL,'EXITO',NULL,'TRIGGER','2026-07-17 21:13:25'),(1027,NULL,'2026-07-17 21:13:39','CREACION_USUARIO','Nuevo usuario creado: Mapon22 - gsfdjtehweteghf','USUARIOS',29,'TBL_MS_USUARIO',NULL,NULL,'EXITO',NULL,'TRIGGER','2026-07-17 21:13:39'),(1028,NULL,'2026-07-17 21:13:39','REGISTRO_MODAL','Nuevo usuario registrado desde modal: Mapon22 con rol 44','AUTENTICACION',29,'TBL_MS_USUARIO','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','EXITO',NULL,'SISTEMA_WEB','2026-07-17 21:13:39'),(1029,NULL,'2026-07-17 21:15:05','ACTUALIZACION_USUARIO','Usuario actualizado: ADMIN - Cambios: Actualización general del usuario','USUARIOS',1,'TBL_MS_USUARIO',NULL,NULL,'EXITO',NULL,'TRIGGER','2026-07-17 21:15:05'),(1030,1,'2026-07-17 21:15:05','LOGIN','Inicio de sesión exitoso','AUTENTICACIÓN',NULL,NULL,'127.0.0.1','Sistema','EXITO',NULL,'SISTEMA_WEB','2026-07-17 21:15:05'),(1031,NULL,'2026-07-18 18:38:48','ACTUALIZACION_USUARIO','Usuario actualizado: ADMIN - Cambios: Actualización general del usuario','USUARIOS',1,'TBL_MS_USUARIO',NULL,NULL,'EXITO',NULL,'TRIGGER','2026-07-18 18:38:48'),(1032,1,'2026-07-18 18:38:48','LOGIN','Inicio de sesión exitoso','AUTENTICACIÓN',NULL,NULL,'127.0.0.1','Sistema','EXITO',NULL,'SISTEMA_WEB','2026-07-18 18:38:48'),(1033,NULL,'2026-07-18 20:09:19','ACTUALIZACION_USUARIO','Usuario actualizado: ADMIN - Cambios: Actualización general del usuario','USUARIOS',1,'TBL_MS_USUARIO',NULL,NULL,'EXITO',NULL,'TRIGGER','2026-07-18 20:09:19'),(1034,1,'2026-07-18 20:09:19','LOGIN','Inicio de sesión exitoso','AUTENTICACIÓN',NULL,NULL,'127.0.0.1','Sistema','EXITO',NULL,'SISTEMA_WEB','2026-07-18 20:09:19'),(1035,1,'2026-07-18 20:12:10','ELIMINACION_USUARIO','Usuario Marpon (ID 28) eliminado permanentemente','USUARIOS',28,'TBL_MS_USUARIO','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','EXITO',NULL,'SISTEMA_WEB','2026-07-18 20:12:10'),(1036,1,'2026-07-18 20:14:43','CREACION_ROL','Nuevo rol creado: MANTENIMIENTO','ROLES',45,'TBL_MS_ROLES',NULL,NULL,'EXITO',NULL,'TRIGGER','2026-07-18 20:14:43'),(1037,NULL,'2026-07-18 20:14:45','CREACION_USUARIO','Nuevo usuario creado: Mapon - Marlon Enrique Martinez Ponce','USUARIOS',30,'TBL_MS_USUARIO',NULL,NULL,'EXITO',NULL,'TRIGGER','2026-07-18 20:14:45'),(1038,NULL,'2026-07-18 20:14:45','REGISTRO_MODAL','Nuevo usuario registrado desde modal: Mapon con rol 45','AUTENTICACION',30,'TBL_MS_USUARIO','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','EXITO',NULL,'SISTEMA_WEB','2026-07-18 20:14:45'),(1039,1,'2026-07-18 20:22:49','ACCESO_CITAS','Acceso a la vista de citas','CITAS',NULL,'TBL_CITAS','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','EXITO',NULL,'SISTEMA_WEB','2026-07-18 20:22:49'),(1040,1,'2026-07-18 20:24:36','CREACION_CITA','Cita creada para paciente ID: 3 con doctor ID: 8 - PROGRAMADA','CITAS',34,'TBL_CITAS',NULL,NULL,'EXITO',NULL,'TRIGGER','2026-07-18 20:24:36'),(1041,1,'2026-07-18 20:24:36','CREACION_CITA','Creada cita ID 34 paciente 3 doctor 8','CITAS',34,'TBL_CITAS','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','EXITO',NULL,'SISTEMA_WEB','2026-07-18 20:24:36'),(1042,1,'2026-07-18 20:24:38','ENVIO_EMAIL_CITA_PACIENTE','Email de confirmación enviado a marlonmponce2002@gmail.com para cita ID 34','CITAS',34,'TBL_PACIENTE','127.0.0.1','Sistema','EXITO',NULL,'SISTEMA_WEB','2026-07-18 20:24:38'),(1043,1,'2026-07-18 20:24:39','ENVIO_EMAIL_CITA_DOCTOR','Email de confirmación enviado al doctor dr.moises.henriquez@gmail.com para cita ID 34','CITAS',34,'TBL_MS_USUARIO','127.0.0.1','Sistema','EXITO',NULL,'SISTEMA_WEB','2026-07-18 20:24:39'),(1044,1,'2026-07-18 20:32:25','ACCESO_CITAS','Acceso a la vista de citas','CITAS',NULL,'TBL_CITAS','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','EXITO',NULL,'SISTEMA_WEB','2026-07-18 20:32:25'),(1045,1,'2026-07-18 20:33:45','ACCESO_CITAS','Acceso a la vista de citas','CITAS',NULL,'TBL_CITAS','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','EXITO',NULL,'SISTEMA_WEB','2026-07-18 20:33:45'),(1046,1,'2026-07-18 20:34:26','ACCESO_CITAS','Acceso a la vista de citas','CITAS',NULL,'TBL_CITAS','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','EXITO',NULL,'SISTEMA_WEB','2026-07-18 20:34:26'),(1047,1,'2026-07-18 20:54:42','ACCESO_CITAS','Acceso a la vista de citas','CITAS',NULL,'TBL_CITAS','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','EXITO',NULL,'SISTEMA_WEB','2026-07-18 20:54:42'),(1048,1,'2026-07-18 20:59:17','ACCESO_CITAS','Acceso a la vista de citas','CITAS',NULL,'TBL_CITAS','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','EXITO',NULL,'SISTEMA_WEB','2026-07-18 20:59:17'),(1049,1,'2026-07-18 20:59:34','CAMBIO_ESTADO_CITA','Cita ID 32 cambió de PROGRAMADA a CANCELADA','CITAS',32,'TBL_CITAS',NULL,NULL,'EXITO',NULL,'TRIGGER','2026-07-18 20:59:34'),(1050,1,'2026-07-18 20:59:34','CAMBIO_ESTADO_CITA','Cita 32 -> CANCELADA','CITAS',32,'TBL_CITAS','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','EXITO',NULL,'SISTEMA_WEB','2026-07-18 20:59:34'),(1051,1,'2026-07-18 21:05:16','ACTUALIZACION_USUARIO','Usuario actualizado: Mapon - Cambios: Actualización general del usuario','USUARIOS',30,'TBL_MS_USUARIO',NULL,NULL,'EXITO',NULL,'TRIGGER','2026-07-18 21:05:16'),(1052,1,'2026-07-18 21:05:16','ACTUALIZACION_USUARIO','Usuario Mapon actualizado. Rol: 2. Especialidades: 5, 1','USUARIOS',30,'TBL_MS_USUARIO','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','EXITO',NULL,'SISTEMA_WEB','2026-07-18 21:05:16'),(1053,1,'2026-07-18 21:05:33','ELIMINACION_USUARIO','Usuario Mapon22 (ID 29) eliminado permanentemente','USUARIOS',29,'TBL_MS_USUARIO','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','EXITO',NULL,'SISTEMA_WEB','2026-07-18 21:05:33'),(1054,1,'2026-07-18 21:05:37','ELIMINACION_USUARIO','Usuario Mapon (ID 30) eliminado permanentemente','USUARIOS',30,'TBL_MS_USUARIO','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','EXITO',NULL,'SISTEMA_WEB','2026-07-18 21:05:37'),(1055,NULL,'2026-07-18 21:06:46','CREACION_USUARIO','Nuevo usuario creado: Marpon - Marlon Enrique Martinez Ponce','USUARIOS',31,'TBL_MS_USUARIO',NULL,NULL,'EXITO',NULL,'TRIGGER','2026-07-18 21:06:46'),(1056,31,'2026-07-18 21:06:46','REGISTRO_MODAL','Nuevo usuario registrado desde modal: Marpon con rol 2','AUTENTICACION',31,'TBL_MS_USUARIO','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','EXITO',NULL,'SISTEMA_WEB','2026-07-18 21:06:46'),(1057,NULL,'2026-07-18 21:08:30','ACTUALIZACION_USUARIO','Usuario actualizado: Marpon - Cambios: Actualización general del usuario','USUARIOS',31,'TBL_MS_USUARIO',NULL,NULL,'EXITO',NULL,'TRIGGER','2026-07-18 21:08:30'),(1058,31,'2026-07-18 21:08:30','LOGIN','Inicio de sesión exitoso','AUTENTICACIÓN',NULL,NULL,'127.0.0.1','Sistema','EXITO',NULL,'SISTEMA_WEB','2026-07-18 21:08:30'),(1059,NULL,'2026-07-18 21:08:39','ACTUALIZACION_USUARIO','Usuario actualizado: ADMIN - Cambios: Actualización general del usuario','USUARIOS',1,'TBL_MS_USUARIO',NULL,NULL,'EXITO',NULL,'TRIGGER','2026-07-18 21:08:39'),(1060,1,'2026-07-18 21:08:39','LOGIN','Inicio de sesión exitoso','AUTENTICACIÓN',NULL,NULL,'127.0.0.1','Sistema','EXITO',NULL,'SISTEMA_WEB','2026-07-18 21:08:39'),(1061,1,'2026-07-18 21:08:43','ACCESO_CITAS','Acceso a la vista de citas','CITAS',NULL,'TBL_CITAS','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','EXITO',NULL,'SISTEMA_WEB','2026-07-18 21:08:43'),(1062,1,'2026-07-18 21:09:00','CREACION_CITA','Cita creada para paciente ID: 3 con doctor ID: 31 - PROGRAMADA','CITAS',35,'TBL_CITAS',NULL,NULL,'EXITO',NULL,'TRIGGER','2026-07-18 21:09:00'),(1063,1,'2026-07-18 21:09:00','CREACION_CITA','Creada cita ID 35 paciente 3 doctor 31','CITAS',35,'TBL_CITAS','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','EXITO',NULL,'SISTEMA_WEB','2026-07-18 21:09:00'),(1064,1,'2026-07-18 21:09:03','ENVIO_EMAIL_CITA_PACIENTE','Email de confirmación enviado a marlonmponce2002@gmail.com para cita ID 35','CITAS',35,'TBL_PACIENTE','127.0.0.1','Sistema','EXITO',NULL,'SISTEMA_WEB','2026-07-18 21:09:03'),(1065,1,'2026-07-18 21:09:04','CAMBIO_ESTADO_CITA','Cita ID 35 cambió de PROGRAMADA a CONFIRMADA','CITAS',35,'TBL_CITAS',NULL,NULL,'EXITO',NULL,'TRIGGER','2026-07-18 21:09:04'),(1066,1,'2026-07-18 21:09:04','CAMBIO_ESTADO_CITA','Cita 35 -> CONFIRMADA','CITAS',35,'TBL_CITAS','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','EXITO',NULL,'SISTEMA_WEB','2026-07-18 21:09:04'),(1067,1,'2026-07-18 21:09:05','ENVIO_EMAIL_CITA_DOCTOR','Email de confirmación enviado al doctor marlonmponce2002@gmail.com para cita ID 35','CITAS',35,'TBL_MS_USUARIO','127.0.0.1','Sistema','EXITO',NULL,'SISTEMA_WEB','2026-07-18 21:09:05'),(1068,NULL,'2026-07-18 21:09:18','ACTUALIZACION_USUARIO','Usuario actualizado: Marpon - Cambios: Actualización general del usuario','USUARIOS',31,'TBL_MS_USUARIO',NULL,NULL,'EXITO',NULL,'TRIGGER','2026-07-18 21:09:18'),(1069,31,'2026-07-18 21:09:18','LOGIN','Inicio de sesión exitoso','AUTENTICACIÓN',NULL,NULL,'127.0.0.1','Sistema','EXITO',NULL,'SISTEMA_WEB','2026-07-18 21:09:18'),(1070,NULL,'2026-07-18 21:10:46','ACTUALIZACION_USUARIO','Usuario actualizado: Marpon - Cambios: Intentos: 0 → 1; ','USUARIOS',31,'TBL_MS_USUARIO',NULL,NULL,'EXITO',NULL,'TRIGGER','2026-07-18 21:10:46'),(1071,NULL,'2026-07-18 21:10:48','ACTUALIZACION_USUARIO','Usuario actualizado: ADMIN - Cambios: Actualización general del usuario','USUARIOS',1,'TBL_MS_USUARIO',NULL,NULL,'EXITO',NULL,'TRIGGER','2026-07-18 21:10:48'),(1072,1,'2026-07-18 21:10:49','LOGIN','Inicio de sesión exitoso','AUTENTICACIÓN',NULL,NULL,'127.0.0.1','Sistema','EXITO',NULL,'SISTEMA_WEB','2026-07-18 21:10:49'),(1073,1,'2026-07-18 21:14:38','ACCESO_CITAS','Acceso a la vista de citas','CITAS',NULL,'TBL_CITAS','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','EXITO',NULL,'SISTEMA_WEB','2026-07-18 21:14:38'),(1074,1,'2026-07-18 21:15:52','ACCESO_CITAS','Acceso a la vista de citas','CITAS',NULL,'TBL_CITAS','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','EXITO',NULL,'SISTEMA_WEB','2026-07-18 21:15:52'),(1075,1,'2026-07-18 21:19:06','ACCESO_CITAS','Acceso a la vista de citas','CITAS',NULL,'TBL_CITAS','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','EXITO',NULL,'SISTEMA_WEB','2026-07-18 21:19:06'),(1076,1,'2026-07-18 21:19:29','ACCESO_CITAS','Acceso a la vista de citas','CITAS',NULL,'TBL_CITAS','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','EXITO',NULL,'SISTEMA_WEB','2026-07-18 21:19:29'),(1077,1,'2026-07-18 21:19:57','ACCESO_CITAS','Acceso a la vista de citas','CITAS',NULL,'TBL_CITAS','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','EXITO',NULL,'SISTEMA_WEB','2026-07-18 21:19:57'),(1078,1,'2026-07-18 21:27:07','ACCESO_CITAS','Acceso a la vista de citas','CITAS',NULL,'TBL_CITAS','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','EXITO',NULL,'SISTEMA_WEB','2026-07-18 21:27:07'),(1079,1,'2026-07-18 21:32:58','ACCESO_CITAS','Acceso a la vista de citas','CITAS',NULL,'TBL_CITAS','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','EXITO',NULL,'SISTEMA_WEB','2026-07-18 21:32:58'),(1080,1,'2026-07-18 21:33:43','ACCESO_CITAS','Acceso a la vista de citas','CITAS',NULL,'TBL_CITAS','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','EXITO',NULL,'SISTEMA_WEB','2026-07-18 21:33:43'),(1081,1,'2026-07-18 21:34:08','ACCESO_PRECLINICA','Acceso a la vista de preclínica','PRECLINICA',NULL,'TBL_PRECLINICA','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','EXITO',NULL,'SISTEMA_WEB','2026-07-18 21:34:08'),(1082,1,'2026-07-18 21:34:46','ACCESO_PRECLINICA','Acceso a la vista de preclínica','PRECLINICA',NULL,'TBL_PRECLINICA','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','EXITO',NULL,'SISTEMA_WEB','2026-07-18 21:34:46'),(1083,1,'2026-07-18 21:35:19','ACCESO_PRECLINICA','Acceso a la vista de preclínica','PRECLINICA',NULL,'TBL_PRECLINICA','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','EXITO',NULL,'SISTEMA_WEB','2026-07-18 21:35:19'),(1084,1,'2026-07-18 21:35:40','ACCESO_CITAS','Acceso a la vista de citas','CITAS',NULL,'TBL_CITAS','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','EXITO',NULL,'SISTEMA_WEB','2026-07-18 21:35:40'),(1085,1,'2026-07-18 21:35:46','ACCESO_PRECLINICA','Acceso a la vista de preclínica','PRECLINICA',NULL,'TBL_PRECLINICA','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','EXITO',NULL,'SISTEMA_WEB','2026-07-18 21:35:46'),(1086,1,'2026-07-18 21:35:49','ACCESO_ESPECIALIDADES','Acceso a la vista de especialidades','ESPECIALIDADES',NULL,'TBL_ESPECIALIDADES','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','EXITO',NULL,'SISTEMA_WEB','2026-07-18 21:35:49'),(1087,1,'2026-07-18 21:37:25','ACCESO_ESPECIALIDADES','Acceso a la vista de especialidades','ESPECIALIDADES',NULL,'TBL_ESPECIALIDADES','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','EXITO',NULL,'SISTEMA_WEB','2026-07-18 21:37:25'),(1088,1,'2026-07-18 21:37:38','ACCESO_ESPECIALIDADES','Acceso a la vista de especialidades','ESPECIALIDADES',NULL,'TBL_ESPECIALIDADES','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','EXITO',NULL,'SISTEMA_WEB','2026-07-18 21:37:38'),(1089,1,'2026-07-18 21:37:50','ACCESO_ESPECIALIDADES','Acceso a la vista de especialidades','ESPECIALIDADES',NULL,'TBL_ESPECIALIDADES','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','EXITO',NULL,'SISTEMA_WEB','2026-07-18 21:37:50'),(1090,1,'2026-07-18 21:39:43','ACCESO_CITAS','Acceso a la vista de citas','CITAS',NULL,'TBL_CITAS','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','EXITO',NULL,'SISTEMA_WEB','2026-07-18 21:39:43'),(1091,1,'2026-07-18 21:42:38','ACCESO_CITAS','Acceso a la vista de citas','CITAS',NULL,'TBL_CITAS','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','EXITO',NULL,'SISTEMA_WEB','2026-07-18 21:42:38'),(1092,1,'2026-07-19 17:39:37','ACCESO_CITAS','Acceso a la vista de citas','CITAS',NULL,'TBL_CITAS','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','EXITO',NULL,'SISTEMA_WEB','2026-07-19 17:39:37'),(1093,NULL,'2026-07-19 17:39:46','ACTUALIZACION_USUARIO','Usuario actualizado: ADMIN - Cambios: Actualización general del usuario','USUARIOS',1,'TBL_MS_USUARIO',NULL,NULL,'EXITO',NULL,'TRIGGER','2026-07-19 17:39:46'),(1094,1,'2026-07-19 17:39:46','LOGIN','Inicio de sesión exitoso','AUTENTICACIÓN',NULL,NULL,'127.0.0.1','Sistema','EXITO',NULL,'SISTEMA_WEB','2026-07-19 17:39:46'),(1095,1,'2026-07-19 17:40:15','ACCESO_PRECLINICA','Acceso a la vista de preclínica','PRECLINICA',NULL,'TBL_PRECLINICA','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','EXITO',NULL,'SISTEMA_WEB','2026-07-19 17:40:15'),(1096,1,'2026-07-19 17:45:54','CREACION_PACIENTE','Nuevo paciente creado: MARIA ELENA GARCIA MARTINEZ (0801200214466)','PACIENTES',5,'TBL_PACIENTE',NULL,NULL,'EXITO',NULL,'TRIGGER','2026-07-19 17:45:54'),(1097,1,'2026-07-19 17:46:23','ACCESO_PRECLINICA','Acceso a la vista de preclínica','PRECLINICA',NULL,'TBL_PRECLINICA','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','EXITO',NULL,'SISTEMA_WEB','2026-07-19 17:46:23'),(1098,1,'2026-07-19 17:46:52','ACCESO_PRECLINICA','Acceso a la vista de preclínica','PRECLINICA',NULL,'TBL_PRECLINICA','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','EXITO',NULL,'SISTEMA_WEB','2026-07-19 17:46:52'),(1099,1,'2026-07-19 17:47:22','ACCESO_CITAS','Acceso a la vista de citas','CITAS',NULL,'TBL_CITAS','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','EXITO',NULL,'SISTEMA_WEB','2026-07-19 17:47:22'),(1100,1,'2026-07-19 17:47:44','CREACION_CITA','Cita creada para paciente ID: 5 con doctor ID: 7 - PROGRAMADA','CITAS',36,'TBL_CITAS',NULL,NULL,'EXITO',NULL,'TRIGGER','2026-07-19 17:47:44'),(1101,1,'2026-07-19 17:47:44','CREACION_CITA','Creada cita ID 36 paciente 5 doctor 7','CITAS',36,'TBL_CITAS','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','EXITO',NULL,'SISTEMA_WEB','2026-07-19 17:47:44'),(1102,1,'2026-07-19 17:47:45','ENVIO_EMAIL_CITA_PACIENTE','Email de confirmación enviado a e09800837@gmail.com para cita ID 36','CITAS',36,'TBL_PACIENTE','127.0.0.1','Sistema','EXITO',NULL,'SISTEMA_WEB','2026-07-19 17:47:45'),(1103,1,'2026-07-19 17:47:46','ENVIO_EMAIL_CITA_DOCTOR','Email de confirmación enviado al doctor dr.francisco.amaya@gmail.com para cita ID 36','CITAS',36,'TBL_MS_USUARIO','127.0.0.1','Sistema','EXITO',NULL,'SISTEMA_WEB','2026-07-19 17:47:46'),(1104,1,'2026-07-19 17:47:51','CAMBIO_ESTADO_CITA','Cita ID 36 cambió de PROGRAMADA a CONFIRMADA','CITAS',36,'TBL_CITAS',NULL,NULL,'EXITO',NULL,'TRIGGER','2026-07-19 17:47:51'),(1105,1,'2026-07-19 17:47:51','CAMBIO_ESTADO_CITA','Cita 36 -> CONFIRMADA','CITAS',36,'TBL_CITAS','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','EXITO',NULL,'SISTEMA_WEB','2026-07-19 17:47:51'),(1106,1,'2026-07-19 17:47:53','CAMBIO_ESTADO_CITA','Cita ID 35 cambió de CONFIRMADA a PRECLINICA','CITAS',35,'TBL_CITAS',NULL,NULL,'EXITO',NULL,'TRIGGER','2026-07-19 17:47:53'),(1107,1,'2026-07-19 17:47:53','CAMBIO_ESTADO_CITA','Cita 35 -> PRECLINICA','CITAS',35,'TBL_CITAS','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','EXITO',NULL,'SISTEMA_WEB','2026-07-19 17:47:53'),(1108,1,'2026-07-19 17:47:56','ACCESO_PRECLINICA','Acceso a la vista de preclínica','PRECLINICA',NULL,'TBL_PRECLINICA','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','EXITO',NULL,'SISTEMA_WEB','2026-07-19 17:47:56'),(1109,1,'2026-07-19 17:48:10','ACCESO_PRECLINICA','Acceso a la vista de preclínica','PRECLINICA',NULL,'TBL_PRECLINICA','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','EXITO',NULL,'SISTEMA_WEB','2026-07-19 17:48:10'),(1110,1,'2026-07-19 17:48:16','ACCESO_CITAS','Acceso a la vista de citas','CITAS',NULL,'TBL_CITAS','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','EXITO',NULL,'SISTEMA_WEB','2026-07-19 17:48:16'),(1111,1,'2026-07-19 17:48:19','CAMBIO_ESTADO_CITA','Cita ID 36 cambió de CONFIRMADA a PRECLINICA','CITAS',36,'TBL_CITAS',NULL,NULL,'EXITO',NULL,'TRIGGER','2026-07-19 17:48:19'),(1112,1,'2026-07-19 17:48:19','CAMBIO_ESTADO_CITA','Cita 36 -> PRECLINICA','CITAS',36,'TBL_CITAS','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','EXITO',NULL,'SISTEMA_WEB','2026-07-19 17:48:19'),(1113,1,'2026-07-19 17:48:21','ACCESO_PRECLINICA','Acceso a la vista de preclínica','PRECLINICA',NULL,'TBL_PRECLINICA','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','EXITO',NULL,'SISTEMA_WEB','2026-07-19 17:48:21'),(1114,1,'2026-07-19 17:53:28','ACCESO_PRECLINICA','Acceso a la vista de preclínica','PRECLINICA',NULL,'TBL_PRECLINICA','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','EXITO',NULL,'SISTEMA_WEB','2026-07-19 17:53:28'),(1115,1,'2026-07-19 17:53:32','ACCESO_CITAS','Acceso a la vista de citas','CITAS',NULL,'TBL_CITAS','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','EXITO',NULL,'SISTEMA_WEB','2026-07-19 17:53:32'),(1116,1,'2026-07-19 17:56:20','ACCESO_CITAS','Acceso a la vista de citas','CITAS',NULL,'TBL_CITAS','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','EXITO',NULL,'SISTEMA_WEB','2026-07-19 17:56:20'),(1117,1,'2026-07-19 17:56:26','ACCESO_ESPECIALIDADES','Acceso a la vista de especialidades','ESPECIALIDADES',NULL,'TBL_ESPECIALIDADES','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','EXITO',NULL,'SISTEMA_WEB','2026-07-19 17:56:26'),(1118,1,'2026-07-19 17:58:43','ACTUALIZACION_ESPECIALIDAD','Actualizada especialidad ID 4: CARDIOLOGÍA','ESPECIALIDADES',4,'TBL_ESPECIALIDADES','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','EXITO',NULL,'SISTEMA_WEB','2026-07-19 17:58:43'),(1119,1,'2026-07-19 17:58:46','ACCESO_ESPECIALIDADES','Acceso a la vista de especialidades','ESPECIALIDADES',NULL,'TBL_ESPECIALIDADES','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','EXITO',NULL,'SISTEMA_WEB','2026-07-19 17:58:46'),(1120,1,'2026-07-19 17:58:57','ACTUALIZACION_ESPECIALIDAD','Actualizada especialidad ID 5: DERMATOLOGÍA','ESPECIALIDADES',5,'TBL_ESPECIALIDADES','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','EXITO',NULL,'SISTEMA_WEB','2026-07-19 17:58:57'),(1121,1,'2026-07-19 18:03:56','ACCESO_ESPECIALIDADES','Acceso a la vista de especialidades','ESPECIALIDADES',NULL,'TBL_ESPECIALIDADES','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','EXITO',NULL,'SISTEMA_WEB','2026-07-19 18:03:56'),(1122,1,'2026-07-19 18:03:59','ACCESO_PRECLINICA','Acceso a la vista de preclínica','PRECLINICA',NULL,'TBL_PRECLINICA','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','EXITO',NULL,'SISTEMA_WEB','2026-07-19 18:03:59'),(1123,1,'2026-07-19 18:05:00','ACCESO_PRECLINICA','Acceso a la vista de preclínica','PRECLINICA',NULL,'TBL_PRECLINICA','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','EXITO',NULL,'SISTEMA_WEB','2026-07-19 18:05:00'),(1124,1,'2026-07-19 18:31:24','ACCESO_CITAS','Acceso a la vista de citas','CITAS',NULL,'TBL_CITAS','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','EXITO',NULL,'SISTEMA_WEB','2026-07-19 18:31:24'),(1125,1,'2026-07-19 18:31:46','EXPORTAR_EXCEL_PACIENTES','Exportados 2 pacientes a Excel','PACIENTES',NULL,'TBL_PACIENTE','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','EXITO',NULL,'SISTEMA_WEB','2026-07-19 18:31:46'),(1126,1,'2026-07-19 18:32:11','EXPORTAR_EXCEL_USUARIOS','Exportados 10 usuarios a Excel','USUARIOS',NULL,'TBL_MS_USUARIO','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','EXITO',NULL,'SISTEMA_WEB','2026-07-19 18:32:11'),(1127,1,'2026-07-19 18:37:51','ACCESO_PRECLINICA','Acceso a la vista de preclínica','PRECLINICA',NULL,'TBL_PRECLINICA','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','EXITO',NULL,'SISTEMA_WEB','2026-07-19 18:37:51'),(1128,1,'2026-07-19 18:43:44','ACCESO_PRECLINICA','Acceso a la vista de preclínica','PRECLINICA',NULL,'TBL_PRECLINICA','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','EXITO',NULL,'SISTEMA_WEB','2026-07-19 18:43:44'),(1129,1,'2026-07-19 18:46:25','ACCESO_PRECLINICA','Acceso a la vista de preclínica','PRECLINICA',NULL,'TBL_PRECLINICA','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','EXITO',NULL,'SISTEMA_WEB','2026-07-19 18:46:25'),(1130,1,'2026-07-19 18:47:12','ACCESO_PRECLINICA','Acceso a la vista de preclínica','PRECLINICA',NULL,'TBL_PRECLINICA','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','EXITO',NULL,'SISTEMA_WEB','2026-07-19 18:47:12'),(1131,1,'2026-07-19 18:49:28','CREACION_PRECLINICA','Creada preclínica ID 25 para cita 36','PRECLINICA',25,'TBL_PRECLINICA','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','EXITO',NULL,'SISTEMA_WEB','2026-07-19 18:49:28'),(1132,1,'2026-07-19 18:49:28','CAMBIO_ESTADO_CITA','Cita ID 36 cambió de PRECLINICA a CONSULTA_MEDICA','CITAS',36,'TBL_CITAS',NULL,NULL,'EXITO',NULL,'TRIGGER','2026-07-19 18:49:28'),(1133,1,'2026-07-19 18:49:28','CAMBIO_ESTADO_CITA_POR_PRECLINICA','Cita 36 -> CONSULTA_MEDICA tras crear preclínica 25','CITAS',36,'TBL_CITAS','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','EXITO',NULL,'SISTEMA_WEB','2026-07-19 18:49:28'),(1134,1,'2026-07-19 18:50:15','ACCESO_PRECLINICA','Acceso a la vista de preclínica','PRECLINICA',NULL,'TBL_PRECLINICA','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','EXITO',NULL,'SISTEMA_WEB','2026-07-19 18:50:15'),(1135,1,'2026-07-19 18:57:33','ACCESO_PRECLINICA','Acceso a la vista de preclínica','PRECLINICA',NULL,'TBL_PRECLINICA','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','EXITO',NULL,'SISTEMA_WEB','2026-07-19 18:57:33'),(1136,NULL,'2026-07-19 18:58:04','ACTUALIZACION_USUARIO','Usuario actualizado: ADMIN - Cambios: Actualización general del usuario','USUARIOS',1,'TBL_MS_USUARIO',NULL,NULL,'EXITO',NULL,'TRIGGER','2026-07-19 18:58:04'),(1137,1,'2026-07-19 18:58:04','LOGIN','Inicio de sesión exitoso','AUTENTICACIÓN',NULL,NULL,'127.0.0.1','Sistema','EXITO',NULL,'SISTEMA_WEB','2026-07-19 18:58:04'),(1138,1,'2026-07-19 18:58:06','ACCESO_PRECLINICA','Acceso a la vista de preclínica','PRECLINICA',NULL,'TBL_PRECLINICA','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','EXITO',NULL,'SISTEMA_WEB','2026-07-19 18:58:06'),(1139,1,'2026-07-19 18:59:10','ACCESO_PRECLINICA','Acceso a la vista de preclínica','PRECLINICA',NULL,'TBL_PRECLINICA','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','EXITO',NULL,'SISTEMA_WEB','2026-07-19 18:59:10'),(1140,1,'2026-07-19 19:00:09','ACCESO_PRECLINICA','Acceso a la vista de preclínica','PRECLINICA',NULL,'TBL_PRECLINICA','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','EXITO',NULL,'SISTEMA_WEB','2026-07-19 19:00:09'),(1141,1,'2026-07-19 19:02:31','ACCESO_PRECLINICA','Acceso a la vista de preclínica','PRECLINICA',NULL,'TBL_PRECLINICA','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','EXITO',NULL,'SISTEMA_WEB','2026-07-19 19:02:31'),(1142,1,'2026-07-19 19:10:04','ACCESO_PRECLINICA','Acceso a la vista de preclínica','PRECLINICA',NULL,'TBL_PRECLINICA','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','EXITO',NULL,'SISTEMA_WEB','2026-07-19 19:10:04'),(1143,1,'2026-07-19 19:11:05','ACCESO_CITAS','Acceso a la vista de citas','CITAS',NULL,'TBL_CITAS','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','EXITO',NULL,'SISTEMA_WEB','2026-07-19 19:11:05'),(1144,1,'2026-07-19 19:11:18','CREACION_CITA','Cita creada para paciente ID: 5 con doctor ID: 6 - PROGRAMADA','CITAS',37,'TBL_CITAS',NULL,NULL,'EXITO',NULL,'TRIGGER','2026-07-19 19:11:18'),(1145,1,'2026-07-19 19:11:18','CREACION_CITA','Creada cita ID 37 paciente 5 doctor 6','CITAS',37,'TBL_CITAS','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','EXITO',NULL,'SISTEMA_WEB','2026-07-19 19:11:18'),(1146,1,'2026-07-19 19:11:19','ENVIO_EMAIL_CITA_PACIENTE','Email de confirmación enviado a e09800837@gmail.com para cita ID 37','CITAS',37,'TBL_PACIENTE','127.0.0.1','Sistema','EXITO',NULL,'SISTEMA_WEB','2026-07-19 19:11:19'),(1147,1,'2026-07-19 19:11:20','ENVIO_EMAIL_CITA_DOCTOR','Email de confirmación enviado al doctor dr.victor.martinez@gmail.com para cita ID 37','CITAS',37,'TBL_MS_USUARIO','127.0.0.1','Sistema','EXITO',NULL,'SISTEMA_WEB','2026-07-19 19:11:20'),(1148,1,'2026-07-19 19:11:21','CAMBIO_ESTADO_CITA','Cita ID 37 cambió de PROGRAMADA a CONFIRMADA','CITAS',37,'TBL_CITAS',NULL,NULL,'EXITO',NULL,'TRIGGER','2026-07-19 19:11:21'),(1149,1,'2026-07-19 19:11:21','CAMBIO_ESTADO_CITA','Cita 37 -> CONFIRMADA','CITAS',37,'TBL_CITAS','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','EXITO',NULL,'SISTEMA_WEB','2026-07-19 19:11:21'),(1150,1,'2026-07-19 19:11:26','ACCESO_PRECLINICA','Acceso a la vista de preclínica','PRECLINICA',NULL,'TBL_PRECLINICA','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','EXITO',NULL,'SISTEMA_WEB','2026-07-19 19:11:26'),(1151,1,'2026-07-19 19:11:31','ACCESO_CITAS','Acceso a la vista de citas','CITAS',NULL,'TBL_CITAS','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','EXITO',NULL,'SISTEMA_WEB','2026-07-19 19:11:31'),(1152,1,'2026-07-19 19:11:34','CAMBIO_ESTADO_CITA','Cita ID 37 cambió de CONFIRMADA a PRECLINICA','CITAS',37,'TBL_CITAS',NULL,NULL,'EXITO',NULL,'TRIGGER','2026-07-19 19:11:34'),(1153,1,'2026-07-19 19:11:34','CAMBIO_ESTADO_CITA','Cita 37 -> PRECLINICA','CITAS',37,'TBL_CITAS','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','EXITO',NULL,'SISTEMA_WEB','2026-07-19 19:11:34'),(1154,1,'2026-07-19 19:11:36','ACCESO_PRECLINICA','Acceso a la vista de preclínica','PRECLINICA',NULL,'TBL_PRECLINICA','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','EXITO',NULL,'SISTEMA_WEB','2026-07-19 19:11:36'),(1155,1,'2026-07-19 19:12:16','ACCESO_PRECLINICA','Acceso a la vista de preclínica','PRECLINICA',NULL,'TBL_PRECLINICA','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','EXITO',NULL,'SISTEMA_WEB','2026-07-19 19:12:16'),(1156,1,'2026-07-19 19:18:01','ACCESO_PRECLINICA','Acceso a la vista de preclínica','PRECLINICA',NULL,'TBL_PRECLINICA','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','EXITO',NULL,'SISTEMA_WEB','2026-07-19 19:18:01'),(1157,1,'2026-07-19 19:18:14','ACCESO_CITAS','Acceso a la vista de citas','CITAS',NULL,'TBL_CITAS','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','EXITO',NULL,'SISTEMA_WEB','2026-07-19 19:18:14'),(1158,NULL,'2026-07-19 19:19:53','ACTUALIZACION_USUARIO','Usuario actualizado: Marpon - Cambios: Intentos: 1 → 0; ','USUARIOS',31,'TBL_MS_USUARIO',NULL,NULL,'EXITO',NULL,'TRIGGER','2026-07-19 19:19:53'),(1159,31,'2026-07-19 19:19:53','LOGIN','Inicio de sesión exitoso','AUTENTICACIÓN',NULL,NULL,'127.0.0.1','Sistema','EXITO',NULL,'SISTEMA_WEB','2026-07-19 19:19:53'),(1160,NULL,'2026-07-19 19:20:30','ACTUALIZACION_USUARIO','Usuario actualizado: ADMIN - Cambios: Actualización general del usuario','USUARIOS',1,'TBL_MS_USUARIO',NULL,NULL,'EXITO',NULL,'TRIGGER','2026-07-19 19:20:30'),(1161,1,'2026-07-19 19:20:30','LOGIN','Inicio de sesión exitoso','AUTENTICACIÓN',NULL,NULL,'127.0.0.1','Sistema','EXITO',NULL,'SISTEMA_WEB','2026-07-19 19:20:30'),(1162,NULL,'2026-07-19 19:25:08','ACTUALIZACION_USUARIO','Usuario actualizado: ADMIN - Cambios: Actualización general del usuario','USUARIOS',1,'TBL_MS_USUARIO',NULL,NULL,'EXITO',NULL,'TRIGGER','2026-07-19 19:25:08'),(1163,1,'2026-07-19 19:25:08','LOGIN','Inicio de sesión exitoso','AUTENTICACIÓN',NULL,NULL,'127.0.0.1','Sistema','EXITO',NULL,'SISTEMA_WEB','2026-07-19 19:25:08'),(1164,1,'2026-07-19 19:31:51','ACCESO_PRECLINICA','Acceso a la vista de preclínica','PRECLINICA',NULL,'TBL_PRECLINICA','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','EXITO',NULL,'SISTEMA_WEB','2026-07-19 19:31:51'),(1165,NULL,'2026-07-19 19:32:11','ACTUALIZACION_USUARIO','Usuario actualizado: ADMIN - Cambios: Actualización general del usuario','USUARIOS',1,'TBL_MS_USUARIO',NULL,NULL,'EXITO',NULL,'TRIGGER','2026-07-19 19:32:11'),(1166,1,'2026-07-19 19:32:11','LOGIN','Inicio de sesión exitoso','AUTENTICACIÓN',NULL,NULL,'127.0.0.1','Sistema','EXITO',NULL,'SISTEMA_WEB','2026-07-19 19:32:11'),(1167,NULL,'2026-07-19 19:32:25','ACTUALIZACION_USUARIO','Usuario actualizado: Marpon - Cambios: Actualización general del usuario','USUARIOS',31,'TBL_MS_USUARIO',NULL,NULL,'EXITO',NULL,'TRIGGER','2026-07-19 19:32:25'),(1168,31,'2026-07-19 19:32:25','LOGIN','Inicio de sesión exitoso','AUTENTICACIÓN',NULL,NULL,'127.0.0.1','Sistema','EXITO',NULL,'SISTEMA_WEB','2026-07-19 19:32:25'),(1169,NULL,'2026-07-19 19:57:15','ACTUALIZACION_USUARIO','Usuario actualizado: ADMIN - Cambios: Actualización general del usuario','USUARIOS',1,'TBL_MS_USUARIO',NULL,NULL,'EXITO',NULL,'TRIGGER','2026-07-19 19:57:15'),(1170,1,'2026-07-19 19:57:15','LOGIN','Inicio de sesión exitoso','AUTENTICACIÓN',NULL,NULL,'127.0.0.1','Sistema','EXITO',NULL,'SISTEMA_WEB','2026-07-19 19:57:15'),(1171,1,'2026-07-19 19:57:20','ACCESO_CITAS','Acceso a la vista de citas','CITAS',NULL,'TBL_CITAS','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','EXITO',NULL,'SISTEMA_WEB','2026-07-19 19:57:20'),(1172,1,'2026-07-19 19:58:12','ACCESO_PRECLINICA','Acceso a la vista de preclínica','PRECLINICA',NULL,'TBL_PRECLINICA','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','EXITO',NULL,'SISTEMA_WEB','2026-07-19 19:58:12'),(1173,1,'2026-07-19 20:00:44','ACCESO_PRECLINICA','Acceso a la vista de preclínica','PRECLINICA',NULL,'TBL_PRECLINICA','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','EXITO',NULL,'SISTEMA_WEB','2026-07-19 20:00:44'),(1174,1,'2026-07-19 20:00:48','ACCESO_PRECLINICA','Acceso a la vista de preclínica','PRECLINICA',NULL,'TBL_PRECLINICA','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','EXITO',NULL,'SISTEMA_WEB','2026-07-19 20:00:48'),(1175,1,'2026-07-19 20:01:45','ACCESO_PRECLINICA','Acceso a la vista de preclínica','PRECLINICA',NULL,'TBL_PRECLINICA','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','EXITO',NULL,'SISTEMA_WEB','2026-07-19 20:01:45'),(1176,1,'2026-07-19 20:20:24','ACCESO_PRECLINICA','Acceso a la vista de preclínica','PRECLINICA',NULL,'TBL_PRECLINICA','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','EXITO',NULL,'SISTEMA_WEB','2026-07-19 20:20:24'),(1177,1,'2026-07-19 20:20:47','ACCESO_PRECLINICA','Acceso a la vista de preclínica','PRECLINICA',NULL,'TBL_PRECLINICA','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','EXITO',NULL,'SISTEMA_WEB','2026-07-19 20:20:47'),(1178,1,'2026-07-19 20:26:31','ACCESO_PRECLINICA','Acceso a la vista de preclínica','PRECLINICA',NULL,'TBL_PRECLINICA','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','EXITO',NULL,'SISTEMA_WEB','2026-07-19 20:26:31'),(1179,1,'2026-07-19 20:36:21','ACCESO_PRECLINICA','Acceso a la vista de preclínica','PRECLINICA',NULL,'TBL_PRECLINICA','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','EXITO',NULL,'SISTEMA_WEB','2026-07-19 20:36:21'),(1180,1,'2026-07-19 20:40:52','ACCESO_PRECLINICA','Acceso a la vista de preclínica','PRECLINICA',NULL,'TBL_PRECLINICA','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','EXITO',NULL,'SISTEMA_WEB','2026-07-19 20:40:52'),(1181,1,'2026-07-19 20:40:53','EXPORTAR_EXCEL_PRECLINICA','Exportados 1 registros de preclínica a Excel con filtros','PRECLINICA',NULL,'TBL_PRECLINICA','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','EXITO',NULL,'SISTEMA_WEB','2026-07-19 20:40:53'),(1182,1,'2026-07-19 20:41:05','EXPORTAR_EXCEL_PRECLINICA','Exportados 1 registros de preclínica a Excel con filtros','PRECLINICA',NULL,'TBL_PRECLINICA','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','EXITO',NULL,'SISTEMA_WEB','2026-07-19 20:41:05'),(1183,1,'2026-07-19 20:41:59','ACCESO_CITAS','Acceso a la vista de citas','CITAS',NULL,'TBL_CITAS','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','EXITO',NULL,'SISTEMA_WEB','2026-07-19 20:41:59'),(1184,1,'2026-07-19 20:43:25','ACCESO_PRECLINICA','Acceso a la vista de preclínica','PRECLINICA',NULL,'TBL_PRECLINICA','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','EXITO',NULL,'SISTEMA_WEB','2026-07-19 20:43:25'),(1185,1,'2026-07-19 20:47:21','EXPORTAR_EXCEL_PRECLINICA','Exportados 1 registros de preclínica a Excel con filtros','PRECLINICA',NULL,'TBL_PRECLINICA','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','EXITO',NULL,'SISTEMA_WEB','2026-07-19 20:47:21'),(1186,1,'2026-07-19 20:47:36','ACCESO_PRECLINICA','Acceso a la vista de preclínica','PRECLINICA',NULL,'TBL_PRECLINICA','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','EXITO',NULL,'SISTEMA_WEB','2026-07-19 20:47:36'),(1187,NULL,'2026-07-19 21:09:20','ACTUALIZACION_USUARIO','Usuario actualizado: ADMIN - Cambios: Actualización general del usuario','USUARIOS',1,'TBL_MS_USUARIO',NULL,NULL,'EXITO',NULL,'TRIGGER','2026-07-19 21:09:20'),(1188,1,'2026-07-19 21:09:20','LOGIN','Inicio de sesión exitoso','AUTENTICACIÓN',NULL,NULL,'127.0.0.1','Sistema','EXITO',NULL,'SISTEMA_WEB','2026-07-19 21:09:20'),(1189,1,'2026-07-19 21:09:22','ACCESO_PRECLINICA','Acceso a la vista de preclínica','PRECLINICA',NULL,'TBL_PRECLINICA','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','EXITO',NULL,'SISTEMA_WEB','2026-07-19 21:09:22'),(1190,1,'2026-07-19 21:09:24','EXPORTAR_EXCEL_PRECLINICA','Exportados 1 registros de preclínica a Excel con filtros','PRECLINICA',NULL,'TBL_PRECLINICA','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','EXITO',NULL,'SISTEMA_WEB','2026-07-19 21:09:24'),(1191,1,'2026-07-19 21:11:01','CREACION_PRECLINICA','Creada preclínica ID 26 para cita 37','PRECLINICA',26,'TBL_PRECLINICA','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','EXITO',NULL,'SISTEMA_WEB','2026-07-19 21:11:01'),(1192,1,'2026-07-19 21:11:01','CAMBIO_ESTADO_CITA','Cita ID 37 cambió de PRECLINICA a CONSULTA_MEDICA','CITAS',37,'TBL_CITAS',NULL,NULL,'EXITO',NULL,'TRIGGER','2026-07-19 21:11:01'),(1193,1,'2026-07-19 21:11:01','CAMBIO_ESTADO_CITA_POR_PRECLINICA','Cita 37 -> CONSULTA_MEDICA tras crear preclínica 26','CITAS',37,'TBL_CITAS','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','EXITO',NULL,'SISTEMA_WEB','2026-07-19 21:11:01'),(1194,1,'2026-07-19 22:11:21','ACCESO_PRECLINICA','Acceso a la vista de preclínica','PRECLINICA',NULL,'TBL_PRECLINICA','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','EXITO',NULL,'SISTEMA_WEB','2026-07-19 22:11:21'),(1195,NULL,'2026-07-19 22:11:24','ACTUALIZACION_USUARIO','Usuario actualizado: ADMIN - Cambios: Actualización general del usuario','USUARIOS',1,'TBL_MS_USUARIO',NULL,NULL,'EXITO',NULL,'TRIGGER','2026-07-19 22:11:24'),(1196,1,'2026-07-19 22:11:24','LOGIN','Inicio de sesión exitoso','AUTENTICACIÓN',NULL,NULL,'127.0.0.1','Sistema','EXITO',NULL,'SISTEMA_WEB','2026-07-19 22:11:24'),(1197,1,'2026-07-19 22:34:31','ACCESO_PRECLINICA','Acceso a la vista de preclínica','PRECLINICA',NULL,'TBL_PRECLINICA','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','EXITO',NULL,'SISTEMA_WEB','2026-07-19 22:34:31'),(1198,1,'2026-07-19 22:35:12','EXPORTAR_EXCEL_CONSULTAS','Exportados 1 registros de consultas a Excel con filtros','CONSULTA_MEDICA',NULL,'TBL_CONSULTA_MEDICA','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','EXITO',NULL,'SISTEMA_WEB','2026-07-19 22:35:12'),(1199,1,'2026-07-19 22:35:33','EXPORTAR_EXCEL_CONSULTAS','Exportados 1 registros de consultas a Excel con filtros','CONSULTA_MEDICA',NULL,'TBL_CONSULTA_MEDICA','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','EXITO',NULL,'SISTEMA_WEB','2026-07-19 22:35:33'),(1200,1,'2026-07-19 22:36:18','EXPORTAR_EXCEL_CONSULTAS','Exportados 1 registros de consultas a Excel con filtros','CONSULTA_MEDICA',NULL,'TBL_CONSULTA_MEDICA','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','EXITO',NULL,'SISTEMA_WEB','2026-07-19 22:36:18'),(1201,1,'2026-07-19 22:43:36','EXPORTAR_EXCEL_CONSULTAS','Exportados 1 registros de consultas a Excel con filtros','CONSULTA_MEDICA',NULL,'TBL_CONSULTA_MEDICA','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','EXITO',NULL,'SISTEMA_WEB','2026-07-19 22:43:36'),(1202,NULL,'2026-07-19 22:44:50','ACTUALIZACION_USUARIO','Usuario actualizado: Marpon - Cambios: Actualización general del usuario','USUARIOS',31,'TBL_MS_USUARIO',NULL,NULL,'EXITO',NULL,'TRIGGER','2026-07-19 22:44:50'),(1203,31,'2026-07-19 22:44:50','LOGIN','Inicio de sesión exitoso','AUTENTICACIÓN',NULL,NULL,'127.0.0.1','Sistema','EXITO',NULL,'SISTEMA_WEB','2026-07-19 22:44:50'),(1204,31,'2026-07-19 22:50:27','EXPORTAR_EXCEL_CONSULTAS','Exportados 1 registros de consultas a Excel con filtros','CONSULTA_MEDICA',NULL,'TBL_CITAS','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','EXITO',NULL,'SISTEMA_WEB','2026-07-19 22:50:27'),(1205,NULL,'2026-07-19 22:50:44','ACTUALIZACION_USUARIO','Usuario actualizado: ADMIN - Cambios: Actualización general del usuario','USUARIOS',1,'TBL_MS_USUARIO',NULL,NULL,'EXITO',NULL,'TRIGGER','2026-07-19 22:50:44'),(1206,1,'2026-07-19 22:50:44','LOGIN','Inicio de sesión exitoso','AUTENTICACIÓN',NULL,NULL,'127.0.0.1','Sistema','EXITO',NULL,'SISTEMA_WEB','2026-07-19 22:50:44'),(1207,1,'2026-07-19 22:51:17','EXPORTAR_EXCEL_CONSULTAS','Exportados 5 registros de consultas a Excel con filtros','CONSULTA_MEDICA',NULL,'TBL_CITAS','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','EXITO',NULL,'SISTEMA_WEB','2026-07-19 22:51:17'),(1208,1,'2026-07-19 22:51:35','EXPORTAR_EXCEL_CONSULTAS','Exportados 2 registros de consultas a Excel con filtros','CONSULTA_MEDICA',NULL,'TBL_CITAS','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','EXITO',NULL,'SISTEMA_WEB','2026-07-19 22:51:35'),(1209,1,'2026-07-19 23:03:17','EXPORTAR_EXCEL_CONSULTAS','Exportados 2 registros de consultas a Excel con filtros','CONSULTA_MEDICA',NULL,'TBL_CITAS','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','EXITO',NULL,'SISTEMA_WEB','2026-07-19 23:03:17'),(1210,1,'2026-07-19 23:03:43','EXPORTAR_EXCEL_CONSULTAS','Exportados 2 registros de consultas a Excel con filtros. Archivo: Consultas_maria_20260720.xlsx','CONSULTA_MEDICA',NULL,'TBL_CITAS','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','EXITO',NULL,'SISTEMA_WEB','2026-07-19 23:03:43'),(1211,1,'2026-07-19 23:07:59','EXPORTAR_EXCEL_CONSULTAS','Exportados 2 registros de consultas a Excel con filtros. Archivo: Consultas_maria_20260720.xlsx','CONSULTA_MEDICA',NULL,'TBL_CITAS','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','EXITO',NULL,'SISTEMA_WEB','2026-07-19 23:07:59'),(1212,1,'2026-07-19 23:08:21','EXPORTAR_EXCEL_CONSULTAS','Exportados 3 registros de consultas a Excel con filtros. Archivo: Consultas_marlon_20260720.xlsx','CONSULTA_MEDICA',NULL,'TBL_CITAS','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','EXITO',NULL,'SISTEMA_WEB','2026-07-19 23:08:21'),(1213,1,'2026-07-19 23:08:32','EXPORTAR_EXCEL_CONSULTAS','Exportados 5 registros de consultas a Excel con filtros. Archivo: Consultas_20260720.xlsx','CONSULTA_MEDICA',NULL,'TBL_CITAS','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','EXITO',NULL,'SISTEMA_WEB','2026-07-19 23:08:32'),(1214,1,'2026-07-19 23:08:45','EXPORTAR_EXCEL_CONSULTAS','Exportados 3 registros de consultas a Excel con filtros. Archivo: Consultas_marlon_20260720.xlsx','CONSULTA_MEDICA',NULL,'TBL_CITAS','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','EXITO',NULL,'SISTEMA_WEB','2026-07-19 23:08:45'),(1215,NULL,'2026-07-19 23:09:42','ACTUALIZACION_USUARIO','Usuario actualizado: ADMIN - Cambios: Actualización general del usuario','USUARIOS',1,'TBL_MS_USUARIO',NULL,NULL,'EXITO',NULL,'TRIGGER','2026-07-19 23:09:42'),(1216,1,'2026-07-19 23:09:42','LOGIN','Inicio de sesión exitoso','AUTENTICACIÓN',NULL,NULL,'127.0.0.1','Sistema','EXITO',NULL,'SISTEMA_WEB','2026-07-19 23:09:42'),(1217,1,'2026-07-19 23:09:57','EXPORTAR_EXCEL_CONSULTAS','Exportados 2 registros de consultas a Excel con filtros. Archivo: Consultas_maria_20260720.xlsx','CONSULTA_MEDICA',NULL,'TBL_CITAS','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','EXITO',NULL,'SISTEMA_WEB','2026-07-19 23:09:57'),(1218,1,'2026-07-19 23:12:26','EXPORTAR_EXCEL_CONSULTAS','Exportados 2 registros de consultas a Excel con filtros. Archivo: Consultas_maria_20260720.xlsx','CONSULTA_MEDICA',NULL,'TBL_CITAS','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','EXITO',NULL,'SISTEMA_WEB','2026-07-19 23:12:26'),(1219,1,'2026-07-19 23:12:53','EXPORTAR_EXCEL_CONSULTAS','Exportados 2 registros de consultas a Excel con filtros. Archivo: Consultas_maria_20260720.xlsx','CONSULTA_MEDICA',NULL,'TBL_CITAS','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','EXITO',NULL,'SISTEMA_WEB','2026-07-19 23:12:53'),(1220,NULL,'2026-07-19 23:13:54','ACTUALIZACION_USUARIO','Usuario actualizado: ADMIN - Cambios: Actualización general del usuario','USUARIOS',1,'TBL_MS_USUARIO',NULL,NULL,'EXITO',NULL,'TRIGGER','2026-07-19 23:13:54'),(1221,1,'2026-07-19 23:13:54','LOGIN','Inicio de sesión exitoso','AUTENTICACIÓN',NULL,NULL,'127.0.0.1','Sistema','EXITO',NULL,'SISTEMA_WEB','2026-07-19 23:13:54'),(1222,1,'2026-07-19 23:14:07','EXPORTAR_EXCEL_CONSULTAS','Exportados 2 registros de consultas a Excel con filtros. Archivo: Consultas_maria_20260720.xlsx','CONSULTA_MEDICA',NULL,'TBL_CITAS','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','EXITO',NULL,'SISTEMA_WEB','2026-07-19 23:14:07'),(1223,1,'2026-07-19 23:19:23','EXPORTAR_EXCEL_CONSULTAS','Exportados 3 registros de consultas a Excel con filtros. Archivo: Consultas_marlo_20260720.xlsx','CONSULTA_MEDICA',NULL,'TBL_CITAS','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','EXITO',NULL,'SISTEMA_WEB','2026-07-19 23:19:23'),(1224,1,'2026-07-19 23:19:41','ACCESO_PRECLINICA','Acceso a la vista de preclínica','PRECLINICA',NULL,'TBL_PRECLINICA','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','EXITO',NULL,'SISTEMA_WEB','2026-07-19 23:19:41'),(1225,1,'2026-07-19 23:20:27','EXPORTAR_EXCEL_CONSULTAS','Exportados 2 registros de consultas a Excel con filtros. Archivo: Consultas_maria_20260720.xlsx','CONSULTA_MEDICA',NULL,'TBL_CITAS','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','EXITO',NULL,'SISTEMA_WEB','2026-07-19 23:20:27'),(1226,1,'2026-07-19 23:20:45','ACCESO_CITAS','Acceso a la vista de citas','CITAS',NULL,'TBL_CITAS','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','EXITO',NULL,'SISTEMA_WEB','2026-07-19 23:20:45'),(1227,1,'2026-07-19 23:21:45','EXPORTAR_EXCEL_USUARIOS','Exportados 10 usuarios a Excel','USUARIOS',NULL,'TBL_MS_USUARIO','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','EXITO',NULL,'SISTEMA_WEB','2026-07-19 23:21:45'),(1228,1,'2026-07-19 23:26:04','EXPORTAR_EXCEL_CONSULTAS','Exportados 2 registros de consultas a Excel con filtros. Archivo: Consultas_maria_20260720.xlsx','CONSULTA_MEDICA',NULL,'TBL_CITAS','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','EXITO',NULL,'SISTEMA_WEB','2026-07-19 23:26:04'),(1229,1,'2026-07-19 23:29:31','ACCESO_PRECLINICA','Acceso a la vista de preclínica','PRECLINICA',NULL,'TBL_PRECLINICA','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','EXITO',NULL,'SISTEMA_WEB','2026-07-19 23:29:31'),(1230,1,'2026-07-19 23:31:12','ACCESO_PRECLINICA','Acceso a la vista de preclínica','PRECLINICA',NULL,'TBL_PRECLINICA','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','EXITO',NULL,'SISTEMA_WEB','2026-07-19 23:31:12'),(1231,1,'2026-07-19 23:31:16','EXPORTAR_EXCEL_PRECLINICA','Exportados 2 registros de preclínica a Excel con filtros','PRECLINICA',NULL,'TBL_PRECLINICA','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','EXITO',NULL,'SISTEMA_WEB','2026-07-19 23:31:16'),(1232,1,'2026-07-19 23:31:34','ACCESO_PRECLINICA','Acceso a la vista de preclínica','PRECLINICA',NULL,'TBL_PRECLINICA','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','EXITO',NULL,'SISTEMA_WEB','2026-07-19 23:31:34'),(1233,1,'2026-07-19 23:31:42','EXPORTAR_EXCEL_CONSULTAS','Exportados 2 registros de consultas a Excel con filtros. Archivo: Consultas_mari_20260720.xlsx','CONSULTA_MEDICA',NULL,'TBL_CITAS','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','EXITO',NULL,'SISTEMA_WEB','2026-07-19 23:31:42'),(1234,1,'2026-07-19 23:35:21','ACCESO_PRECLINICA','Acceso a la vista de preclínica','PRECLINICA',NULL,'TBL_PRECLINICA','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','EXITO',NULL,'SISTEMA_WEB','2026-07-19 23:35:21'),(1235,1,'2026-07-19 23:35:34','ACCESO_CITAS','Acceso a la vista de citas','CITAS',NULL,'TBL_CITAS','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','EXITO',NULL,'SISTEMA_WEB','2026-07-19 23:35:34'),(1236,1,'2026-07-19 23:36:04','CREACION_CITA','Cita creada para paciente ID: 5 con doctor ID: 7 - PROGRAMADA','CITAS',38,'TBL_CITAS',NULL,NULL,'EXITO',NULL,'TRIGGER','2026-07-19 23:36:04'),(1237,1,'2026-07-19 23:36:04','CREACION_CITA','Creada cita ID 38 paciente 5 doctor 7','CITAS',38,'TBL_CITAS','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','EXITO',NULL,'SISTEMA_WEB','2026-07-19 23:36:04'),(1238,1,'2026-07-19 23:36:05','ENVIO_EMAIL_CITA_PACIENTE','Email de confirmación enviado a e09800837@gmail.com para cita ID 38','CITAS',38,'TBL_PACIENTE','127.0.0.1','Sistema','EXITO',NULL,'SISTEMA_WEB','2026-07-19 23:36:05'),(1239,1,'2026-07-19 23:36:07','ENVIO_EMAIL_CITA_DOCTOR','Email de confirmación enviado al doctor dr.francisco.amaya@gmail.com para cita ID 38','CITAS',38,'TBL_MS_USUARIO','127.0.0.1','Sistema','EXITO',NULL,'SISTEMA_WEB','2026-07-19 23:36:07'),(1240,1,'2026-07-19 23:36:51','ACCESO_CITAS','Acceso a la vista de citas','CITAS',NULL,'TBL_CITAS','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','EXITO',NULL,'SISTEMA_WEB','2026-07-19 23:36:51'),(1241,1,'2026-07-19 23:36:54','CAMBIO_ESTADO_CITA','Cita ID 38 cambió de PROGRAMADA a CONFIRMADA','CITAS',38,'TBL_CITAS',NULL,NULL,'EXITO',NULL,'TRIGGER','2026-07-19 23:36:54'),(1242,1,'2026-07-19 23:36:54','CAMBIO_ESTADO_CITA','Cita 38 -> CONFIRMADA','CITAS',38,'TBL_CITAS','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','EXITO',NULL,'SISTEMA_WEB','2026-07-19 23:36:54'),(1243,1,'2026-07-19 23:36:58','CAMBIO_ESTADO_CITA','Cita ID 38 cambió de CONFIRMADA a PRECLINICA','CITAS',38,'TBL_CITAS',NULL,NULL,'EXITO',NULL,'TRIGGER','2026-07-19 23:36:58'),(1244,1,'2026-07-19 23:36:58','CAMBIO_ESTADO_CITA','Cita 38 -> PRECLINICA','CITAS',38,'TBL_CITAS','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','EXITO',NULL,'SISTEMA_WEB','2026-07-19 23:36:58'),(1245,1,'2026-07-19 23:37:10','ACCESO_PRECLINICA','Acceso a la vista de preclínica','PRECLINICA',NULL,'TBL_PRECLINICA','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','EXITO',NULL,'SISTEMA_WEB','2026-07-19 23:37:10'),(1246,1,'2026-07-19 23:37:17','EXPORTAR_EXCEL_PRECLINICA','Exportados 2 registros de preclínica a Excel. Archivo: MARIA_ELENA_GARCIA_MARTINEZ_20260720.xlsx','PRECLINICA',NULL,'TBL_PRECLINICA','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','EXITO',NULL,'SISTEMA_WEB','2026-07-19 23:37:17'),(1247,1,'2026-07-19 23:37:39','EXPORTAR_EXCEL_PRECLINICA','Exportados 2 registros de preclínica a Excel. Archivo: MARIA_ELENA_GARCIA_MARTINEZ_20260720.xlsx','PRECLINICA',NULL,'TBL_PRECLINICA','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','EXITO',NULL,'SISTEMA_WEB','2026-07-19 23:37:39'),(1248,1,'2026-07-19 23:38:27','EXPORTAR_EXCEL_CONSULTAS','Exportados 3 registros de consultas a Excel. Archivo: MARLON_ENRIQUE_MARTINEZ_PONCE_20260720.xlsx','CONSULTA_MEDICA',NULL,'TBL_CITAS','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','EXITO',NULL,'SISTEMA_WEB','2026-07-19 23:38:27'),(1249,1,'2026-07-19 23:39:38','ACCESO_CITAS','Acceso a la vista de citas','CITAS',NULL,'TBL_CITAS','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','EXITO',NULL,'SISTEMA_WEB','2026-07-19 23:39:38'),(1250,1,'2026-07-19 23:49:15','ACCESO_PRECLINICA','Acceso a la vista de preclínica','PRECLINICA',NULL,'TBL_PRECLINICA','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','EXITO',NULL,'SISTEMA_WEB','2026-07-19 23:49:15'),(1251,NULL,'2026-07-21 18:51:26','ACTUALIZACION_USUARIO','Usuario actualizado: ADMIN - Cambios: Actualización general del usuario','USUARIOS',1,'TBL_MS_USUARIO',NULL,NULL,'EXITO',NULL,'TRIGGER','2026-07-21 18:51:26'),(1252,1,'2026-07-21 18:51:26','LOGIN','Inicio de sesión exitoso','AUTENTICACIÓN',NULL,NULL,'127.0.0.1','Sistema','EXITO',NULL,'SISTEMA_WEB','2026-07-21 18:51:26'),(1253,1,'2026-07-21 18:51:29','ACCESO_PRECLINICA','Acceso a la vista de preclínica','PRECLINICA',NULL,'TBL_PRECLINICA','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','EXITO',NULL,'SISTEMA_WEB','2026-07-21 18:51:29'),(1254,1,'2026-07-21 19:00:49','EXPORTAR_EXCEL_CONSULTAS','Exportados 6 registros de consultas a Excel. Archivo: Consultas_Varios_Pacientes_20260722.xlsx','CONSULTA_MEDICA',NULL,'TBL_CITAS','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','EXITO',NULL,'SISTEMA_WEB','2026-07-21 19:00:49'),(1255,1,'2026-07-21 19:03:12','ACCESO_PRECLINICA','Acceso a la vista de preclínica','PRECLINICA',NULL,'TBL_PRECLINICA','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','EXITO',NULL,'SISTEMA_WEB','2026-07-21 19:03:12'),(1256,1,'2026-07-21 19:03:27','CAMBIO_ESTADO_CITA','Cita ID 36 cambió de CONSULTA_MEDICA a NO_ASISTIO','CITAS',36,'TBL_CITAS',NULL,NULL,'EXITO',NULL,'TRIGGER','2026-07-21 19:03:27'),(1257,1,'2026-07-21 19:03:27','CAMBIO_ESTADO_CITA','Cita 36 -> NO_ASISTIO','CITAS',36,'TBL_CITAS','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','EXITO',NULL,'SISTEMA_WEB','2026-07-21 19:03:27'),(1258,1,'2026-07-21 19:03:33','CAMBIO_ESTADO_CITA','Cita ID 28 cambió de PRECLINICA a CANCELADA','CITAS',28,'TBL_CITAS',NULL,NULL,'EXITO',NULL,'TRIGGER','2026-07-21 19:03:33'),(1259,1,'2026-07-21 19:03:33','CAMBIO_ESTADO_CITA','Cita 28 -> CANCELADA','CITAS',28,'TBL_CITAS','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','EXITO',NULL,'SISTEMA_WEB','2026-07-21 19:03:33'),(1260,1,'2026-07-21 19:08:23','ACCESO_PRECLINICA','Acceso a la vista de preclínica','PRECLINICA',NULL,'TBL_PRECLINICA','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','EXITO',NULL,'SISTEMA_WEB','2026-07-21 19:08:23'),(1261,1,'2026-07-21 19:09:53','ACCESO_PRECLINICA','Acceso a la vista de preclínica','PRECLINICA',NULL,'TBL_PRECLINICA','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','EXITO',NULL,'SISTEMA_WEB','2026-07-21 19:09:53'),(1262,1,'2026-07-21 19:10:07','ACCESO_PRECLINICA','Acceso a la vista de preclínica','PRECLINICA',NULL,'TBL_PRECLINICA','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','EXITO',NULL,'SISTEMA_WEB','2026-07-21 19:10:07'),(1263,1,'2026-07-21 19:11:40','ACCESO_CITAS','Acceso a la vista de citas','CITAS',NULL,'TBL_CITAS','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','EXITO',NULL,'SISTEMA_WEB','2026-07-21 19:11:40'),(1264,1,'2026-07-21 19:14:27','ACCESO_PRECLINICA','Acceso a la vista de preclínica','PRECLINICA',NULL,'TBL_PRECLINICA','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','EXITO',NULL,'SISTEMA_WEB','2026-07-21 19:14:27'),(1265,1,'2026-07-21 19:16:23','ACCESO_PRECLINICA','Acceso a la vista de preclínica','PRECLINICA',NULL,'TBL_PRECLINICA','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','EXITO',NULL,'SISTEMA_WEB','2026-07-21 19:16:23'),(1266,1,'2026-07-21 19:20:10','ACCESO_CITAS','Acceso a la vista de citas','CITAS',NULL,'TBL_CITAS','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','EXITO',NULL,'SISTEMA_WEB','2026-07-21 19:20:10'),(1267,1,'2026-07-21 19:20:48','CREACION_CITA','Cita creada para paciente ID: 5 con doctor ID: 31 - PROGRAMADA','CITAS',39,'TBL_CITAS',NULL,NULL,'EXITO',NULL,'TRIGGER','2026-07-21 19:20:48'),(1268,1,'2026-07-21 19:20:48','CREACION_CITA','Creada cita ID 39 paciente 5 doctor 31','CITAS',39,'TBL_CITAS','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','EXITO',NULL,'SISTEMA_WEB','2026-07-21 19:20:48'),(1269,1,'2026-07-21 19:20:50','ENVIO_EMAIL_CITA_PACIENTE','Email de confirmación enviado a e09800837@gmail.com para cita ID 39','CITAS',39,'TBL_PACIENTE','127.0.0.1','Sistema','EXITO',NULL,'SISTEMA_WEB','2026-07-21 19:20:50'),(1270,1,'2026-07-21 19:20:51','ENVIO_EMAIL_CITA_DOCTOR','Email de confirmación enviado al doctor marlonmponce2002@gmail.com para cita ID 39','CITAS',39,'TBL_MS_USUARIO','127.0.0.1','Sistema','EXITO',NULL,'SISTEMA_WEB','2026-07-21 19:20:51'),(1271,1,'2026-07-21 19:21:13','CAMBIO_ESTADO_CITA','Cita ID 39 cambió de PROGRAMADA a CONFIRMADA','CITAS',39,'TBL_CITAS',NULL,NULL,'EXITO',NULL,'TRIGGER','2026-07-21 19:21:13'),(1272,1,'2026-07-21 19:21:14','CAMBIO_ESTADO_CITA','Cita 39 -> CONFIRMADA','CITAS',39,'TBL_CITAS','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','EXITO',NULL,'SISTEMA_WEB','2026-07-21 19:21:14'),(1273,1,'2026-07-21 19:21:19','ACCESO_PRECLINICA','Acceso a la vista de preclínica','PRECLINICA',NULL,'TBL_PRECLINICA','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','EXITO',NULL,'SISTEMA_WEB','2026-07-21 19:21:19'),(1274,1,'2026-07-21 19:22:21','ACCESO_CITAS','Acceso a la vista de citas','CITAS',NULL,'TBL_CITAS','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','EXITO',NULL,'SISTEMA_WEB','2026-07-21 19:22:21'),(1275,1,'2026-07-21 19:22:23','CAMBIO_ESTADO_CITA','Cita ID 39 cambió de CONFIRMADA a PRECLINICA','CITAS',39,'TBL_CITAS',NULL,NULL,'EXITO',NULL,'TRIGGER','2026-07-21 19:22:23'),(1276,1,'2026-07-21 19:22:23','CAMBIO_ESTADO_CITA','Cita 39 -> PRECLINICA','CITAS',39,'TBL_CITAS','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','EXITO',NULL,'SISTEMA_WEB','2026-07-21 19:22:23'),(1277,1,'2026-07-21 19:22:28','ACCESO_PRECLINICA','Acceso a la vista de preclínica','PRECLINICA',NULL,'TBL_PRECLINICA','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','EXITO',NULL,'SISTEMA_WEB','2026-07-21 19:22:28'),(1278,1,'2026-07-21 19:24:47','ACCESO_PRECLINICA','Acceso a la vista de preclínica','PRECLINICA',NULL,'TBL_PRECLINICA','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','EXITO',NULL,'SISTEMA_WEB','2026-07-21 19:24:47'),(1279,1,'2026-07-21 19:25:49','CREACION_PRECLINICA','Creada preclínica ID 27 para cita 39','PRECLINICA',27,'TBL_PRECLINICA','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','EXITO',NULL,'SISTEMA_WEB','2026-07-21 19:25:49'),(1280,1,'2026-07-21 19:25:49','CAMBIO_ESTADO_CITA','Cita ID 39 cambió de PRECLINICA a CONSULTA_MEDICA','CITAS',39,'TBL_CITAS',NULL,NULL,'EXITO',NULL,'TRIGGER','2026-07-21 19:25:49'),(1281,1,'2026-07-21 19:25:49','CAMBIO_ESTADO_CITA_POR_PRECLINICA','Cita 39 -> CONSULTA_MEDICA tras crear preclínica 27','CITAS',39,'TBL_CITAS','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','EXITO',NULL,'SISTEMA_WEB','2026-07-21 19:25:49'),(1282,1,'2026-07-21 19:29:58','ACCESO_PRECLINICA','Acceso a la vista de preclínica','PRECLINICA',NULL,'TBL_PRECLINICA','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','EXITO',NULL,'SISTEMA_WEB','2026-07-21 19:29:58'),(1283,NULL,'2026-07-21 19:31:35','ACTUALIZACION_USUARIO','Usuario actualizado: Marpon - Cambios: Actualización general del usuario','USUARIOS',31,'TBL_MS_USUARIO',NULL,NULL,'EXITO',NULL,'TRIGGER','2026-07-21 19:31:35'),(1284,31,'2026-07-21 19:31:35','LOGIN','Inicio de sesión exitoso','AUTENTICACIÓN',NULL,NULL,'127.0.0.1','Sistema','EXITO',NULL,'SISTEMA_WEB','2026-07-21 19:31:35'),(1285,NULL,'2026-07-21 20:09:39','ACTUALIZACION_USUARIO','Usuario actualizado: ADMIN - Cambios: Actualización general del usuario','USUARIOS',1,'TBL_MS_USUARIO',NULL,NULL,'EXITO',NULL,'TRIGGER','2026-07-21 20:09:39'),(1286,1,'2026-07-21 20:09:39','LOGIN','Inicio de sesión exitoso','AUTENTICACIÓN',NULL,NULL,'127.0.0.1','Sistema','EXITO',NULL,'SISTEMA_WEB','2026-07-21 20:09:39'),(1287,1,'2026-07-21 20:10:17','ACCESO_PRECLINICA','Acceso a la vista de preclínica','PRECLINICA',NULL,'TBL_PRECLINICA','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','EXITO',NULL,'SISTEMA_WEB','2026-07-21 20:10:17'),(1288,1,'2026-07-21 20:13:56','ACCESO_PRECLINICA','Acceso a la vista de preclínica','PRECLINICA',NULL,'TBL_PRECLINICA','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','EXITO',NULL,'SISTEMA_WEB','2026-07-21 20:13:56'),(1289,1,'2026-07-21 20:24:35','ACCESO_PRECLINICA','Acceso a la vista de preclínica','PRECLINICA',NULL,'TBL_PRECLINICA','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','EXITO',NULL,'SISTEMA_WEB','2026-07-21 20:24:35'),(1290,1,'2026-07-21 20:28:35','CREACION_ROL','Nuevo rol creado: MANTENIENTO','ROLES',46,'TBL_MS_ROLES',NULL,NULL,'EXITO',NULL,'TRIGGER','2026-07-21 20:28:35'),(1291,1,'2026-07-21 20:33:06','ACCESO_PRECLINICA','Acceso a la vista de preclínica','PRECLINICA',NULL,'TBL_PRECLINICA','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','EXITO',NULL,'SISTEMA_WEB','2026-07-21 20:33:06'),(1292,1,'2026-07-21 20:33:12','EXPORTAR_EXCEL_PRECLINICA','Exportados 3 registros de preclínica a Excel. Archivo: MARIA_ELENA_GARCIA_MARTINEZ_20260722.xlsx','PRECLINICA',NULL,'TBL_PRECLINICA','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','EXITO',NULL,'SISTEMA_WEB','2026-07-21 20:33:12'),(1293,1,'2026-07-21 20:33:30','EXPORTAR_EXCEL_PRECLINICA','Exportados 3 registros de preclínica a Excel. Archivo: MARIA_ELENA_GARCIA_MARTINEZ_20260722.xlsx','PRECLINICA',NULL,'TBL_PRECLINICA','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','EXITO',NULL,'SISTEMA_WEB','2026-07-21 20:33:30'),(1294,NULL,'2026-07-22 18:46:09','ACTUALIZACION_USUARIO','Usuario actualizado: ADMIN - Cambios: Actualización general del usuario','USUARIOS',1,'TBL_MS_USUARIO',NULL,NULL,'EXITO',NULL,'TRIGGER','2026-07-22 18:46:09'),(1295,1,'2026-07-22 18:46:09','LOGIN','Inicio de sesión exitoso','AUTENTICACIÓN',NULL,NULL,'127.0.0.1','Sistema','EXITO',NULL,'SISTEMA_WEB','2026-07-22 18:46:09'),(1296,1,'2026-07-22 18:47:51','CREACION_ROL','Nuevo rol creado: LOCA','ROLES',47,'TBL_MS_ROLES',NULL,NULL,'EXITO',NULL,'TRIGGER','2026-07-22 18:47:51'),(1297,NULL,'2026-07-22 18:47:55','CREACION_USUARIO','Nuevo usuario creado: asasfasf - gagasas','USUARIOS',32,'TBL_MS_USUARIO',NULL,NULL,'EXITO',NULL,'TRIGGER','2026-07-22 18:47:55'),(1298,NULL,'2026-07-22 18:48:01','REGISTRO_MODAL','Nuevo usuario registrado desde modal: asasfasf con rol 47','AUTENTICACION',32,'TBL_MS_USUARIO','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','EXITO',NULL,'SISTEMA_WEB','2026-07-22 18:48:01'),(1299,1,'2026-07-22 18:48:12','ELIMINACION_USUARIO','Usuario asasfasf (ID 32) eliminado permanentemente','USUARIOS',32,'TBL_MS_USUARIO','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','EXITO',NULL,'SISTEMA_WEB','2026-07-22 18:48:12'),(1300,NULL,'2026-07-23 18:40:08','ACTUALIZACION_USUARIO','Usuario actualizado: ADMIN - Cambios: Actualización general del usuario','USUARIOS',1,'TBL_MS_USUARIO',NULL,NULL,'EXITO',NULL,'TRIGGER','2026-07-23 18:40:08'),(1301,1,'2026-07-23 18:40:08','LOGIN','Inicio de sesión exitoso','AUTENTICACIÓN',NULL,NULL,'127.0.0.1','Sistema','EXITO',NULL,'SISTEMA_WEB','2026-07-23 18:40:08'),(1302,1,'2026-07-23 18:41:19','CREACION_ROL','Nuevo rol creado: MANTENIMIENTO','ROLES',48,'TBL_MS_ROLES',NULL,NULL,'EXITO',NULL,'TRIGGER','2026-07-23 18:41:19'),(1303,1,'2026-07-23 18:42:07','ACTUALIZACION_USUARIO','Usuario actualizado: Marpon - Cambios: Actualización general del usuario','USUARIOS',31,'TBL_MS_USUARIO',NULL,NULL,'EXITO',NULL,'TRIGGER','2026-07-23 18:42:07'),(1304,1,'2026-07-23 18:42:07','ACTUALIZACION_USUARIO','Usuario Marpon actualizado. Rol: 2. Especialidades: 3, 2','USUARIOS',31,'TBL_MS_USUARIO','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','EXITO',NULL,'SISTEMA_WEB','2026-07-23 18:42:07'),(1305,1,'2026-07-23 18:42:35','ELIMINACION_USUARIO','Usuario DRACelestePinto (ID 9) eliminado permanentemente','USUARIOS',9,'TBL_MS_USUARIO','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','EXITO',NULL,'SISTEMA_WEB','2026-07-23 18:42:35'),(1306,1,'2026-07-23 18:43:50','CREACION_ROL','Nuevo rol creado: LOCA','ROLES',49,'TBL_MS_ROLES',NULL,NULL,'EXITO',NULL,'TRIGGER','2026-07-23 18:43:50'),(1307,1,'2026-07-23 18:46:31','CREACION_ROL','Nuevo rol creado: DISEÑADORA','ROLES',50,'TBL_MS_ROLES',NULL,NULL,'EXITO',NULL,'TRIGGER','2026-07-23 18:46:31'),(1308,NULL,'2026-07-23 18:46:32','CREACION_USUARIO','Nuevo usuario creado: Perez1231@ - Eleonor Samira Nuñes Perez','USUARIOS',33,'TBL_MS_USUARIO',NULL,NULL,'EXITO',NULL,'TRIGGER','2026-07-23 18:46:32'),(1309,NULL,'2026-07-23 18:46:32','REGISTRO_MODAL','Nuevo usuario registrado desde modal: Perez1231@ con rol 50','AUTENTICACION',33,'TBL_MS_USUARIO','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','EXITO',NULL,'SISTEMA_WEB','2026-07-23 18:46:32'),(1310,1,'2026-07-23 19:04:23','ELIMINACION_USUARIO','Usuario Perez1231@ (ID 33) eliminado permanentemente','USUARIOS',33,'TBL_MS_USUARIO','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','EXITO',NULL,'SISTEMA_WEB','2026-07-23 19:04:23'),(1311,1,'2026-07-23 19:05:53','CREACION_ROL','Nuevo rol creado: PROFESOR','ROLES',51,'TBL_MS_ROLES',NULL,NULL,'EXITO',NULL,'TRIGGER','2026-07-23 19:05:53'),(1312,NULL,'2026-07-23 19:05:56','CREACION_USUARIO','Nuevo usuario creado: Profesor123 - Usuario Profesor','USUARIOS',34,'TBL_MS_USUARIO',NULL,NULL,'EXITO',NULL,'TRIGGER','2026-07-23 19:05:56'),(1313,NULL,'2026-07-23 19:05:56','REGISTRO_MODAL','Nuevo usuario registrado desde modal: Profesor123 con rol 51','AUTENTICACION',34,'TBL_MS_USUARIO','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','EXITO',NULL,'SISTEMA_WEB','2026-07-23 19:05:56'),(1314,1,'2026-07-23 19:07:36','ACTUALIZACION_USUARIO','Usuario actualizado: Profesor123 - Cambios: Actualización general del usuario','USUARIOS',34,'TBL_MS_USUARIO',NULL,NULL,'EXITO',NULL,'TRIGGER','2026-07-23 19:07:36'),(1315,1,'2026-07-23 19:07:36','ACTUALIZACION_USUARIO','Usuario Profesor123 actualizado. Rol: 51. Especialidades: ','USUARIOS',34,'TBL_MS_USUARIO','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','EXITO',NULL,'SISTEMA_WEB','2026-07-23 19:07:36'),(1316,1,'2026-07-23 19:09:11','ACTUALIZACION_USUARIO','Usuario actualizado: Profesor123 - Cambios: Actualización general del usuario','USUARIOS',34,'TBL_MS_USUARIO',NULL,NULL,'EXITO',NULL,'TRIGGER','2026-07-23 19:09:11'),(1317,NULL,'2026-07-23 19:09:11','LOGIN','Inicio de sesión exitoso','AUTENTICACIÓN',NULL,NULL,'127.0.0.1','Sistema','EXITO',NULL,'SISTEMA_WEB','2026-07-23 19:09:11'),(1318,NULL,'2026-07-23 19:12:52','ACTUALIZACION_USUARIO','Usuario actualizado: ADMIN - Cambios: Actualización general del usuario','USUARIOS',1,'TBL_MS_USUARIO',NULL,NULL,'EXITO',NULL,'TRIGGER','2026-07-23 19:12:52'),(1319,1,'2026-07-23 19:12:52','LOGIN','Inicio de sesión exitoso','AUTENTICACIÓN',NULL,NULL,'127.0.0.1','Sistema','EXITO',NULL,'SISTEMA_WEB','2026-07-23 19:12:52'),(1320,1,'2026-07-23 19:16:01','CREACION_ROL','Nuevo rol creado: EVALUADOR','ROLES',52,'TBL_MS_ROLES',NULL,NULL,'EXITO',NULL,'TRIGGER','2026-07-23 19:16:01'),(1321,1,'2026-07-23 19:19:47','ACTUALIZACION_USUARIO','Usuario actualizado: Marpon - Cambios: Actualización general del usuario','USUARIOS',31,'TBL_MS_USUARIO',NULL,NULL,'EXITO',NULL,'TRIGGER','2026-07-23 19:19:47'),(1322,31,'2026-07-23 19:19:47','LOGIN','Inicio de sesión exitoso','AUTENTICACIÓN',NULL,NULL,'127.0.0.1','Sistema','EXITO',NULL,'SISTEMA_WEB','2026-07-23 19:19:47'),(1323,NULL,'2026-07-23 19:24:42','ACTUALIZACION_USUARIO','Usuario actualizado: ADMIN - Cambios: Actualización general del usuario','USUARIOS',1,'TBL_MS_USUARIO',NULL,NULL,'EXITO',NULL,'TRIGGER','2026-07-23 19:24:42'),(1324,1,'2026-07-23 19:24:42','LOGIN','Inicio de sesión exitoso','AUTENTICACIÓN',NULL,NULL,'127.0.0.1','Sistema','EXITO',NULL,'SISTEMA_WEB','2026-07-23 19:24:42'),(1325,NULL,'2026-07-25 17:56:49','ACTUALIZACION_USUARIO','Usuario actualizado: ADMIN - Cambios: Actualización general del usuario','USUARIOS',1,'TBL_MS_USUARIO',NULL,NULL,'EXITO',NULL,'TRIGGER','2026-07-25 17:56:49'),(1326,1,'2026-07-25 17:56:49','LOGIN','Inicio de sesión exitoso','AUTENTICACIÓN',NULL,NULL,'127.0.0.1','Sistema','EXITO',NULL,'SISTEMA_WEB','2026-07-25 17:56:49'),(1327,1,'2026-07-25 18:19:29','ACTUALIZACION_USUARIO','Usuario actualizado: Marpon - Cambios: Actualización general del usuario','USUARIOS',31,'TBL_MS_USUARIO',NULL,NULL,'EXITO',NULL,'TRIGGER','2026-07-25 18:19:29'),(1328,31,'2026-07-25 18:19:29','LOGIN','Inicio de sesión exitoso','AUTENTICACIÓN',NULL,NULL,'127.0.0.1','Sistema','EXITO',NULL,'SISTEMA_WEB','2026-07-25 18:19:29'),(1329,31,'2026-07-25 18:24:05','ACTUALIZACION_USUARIO','Usuario actualizado: Marpon - Cambios: Actualización general del usuario','USUARIOS',31,'TBL_MS_USUARIO',NULL,NULL,'EXITO',NULL,'TRIGGER','2026-07-25 18:24:05'),(1330,31,'2026-07-25 18:28:14','ACTUALIZACION_USUARIO','Usuario actualizado: Marpon - Cambios: Intentos: 0 → 1; ','USUARIOS',31,'TBL_MS_USUARIO',NULL,NULL,'EXITO',NULL,'TRIGGER','2026-07-25 18:28:14'),(1331,31,'2026-07-25 18:28:22','ACTUALIZACION_USUARIO','Usuario actualizado: Marpon - Cambios: Intentos: 1 → 0; ','USUARIOS',31,'TBL_MS_USUARIO',NULL,NULL,'EXITO',NULL,'TRIGGER','2026-07-25 18:28:22'),(1332,31,'2026-07-25 18:28:22','LOGIN','Inicio de sesión exitoso','AUTENTICACIÓN',NULL,NULL,'127.0.0.1','Sistema','EXITO',NULL,'SISTEMA_WEB','2026-07-25 18:28:22'),(1333,31,'2026-07-25 18:28:56','ACTUALIZACION_USUARIO','Usuario actualizado: Marpon - Cambios: Actualización general del usuario','USUARIOS',31,'TBL_MS_USUARIO',NULL,NULL,'EXITO',NULL,'TRIGGER','2026-07-25 18:28:56'),(1334,31,'2026-07-25 18:31:20','ACTUALIZACION_USUARIO','Usuario actualizado: Marpon - Cambios: Intentos: 0 → 1; ','USUARIOS',31,'TBL_MS_USUARIO',NULL,NULL,'EXITO',NULL,'TRIGGER','2026-07-25 18:31:20'),(1335,31,'2026-07-25 18:31:26','ACTUALIZACION_USUARIO','Usuario actualizado: Marpon - Cambios: Intentos: 1 → 0; ','USUARIOS',31,'TBL_MS_USUARIO',NULL,NULL,'EXITO',NULL,'TRIGGER','2026-07-25 18:31:26'),(1336,31,'2026-07-25 18:31:26','LOGIN','Inicio de sesión exitoso','AUTENTICACIÓN',NULL,NULL,'127.0.0.1','Sistema','EXITO',NULL,'SISTEMA_WEB','2026-07-25 18:31:26'),(1337,31,'2026-07-25 18:33:32','ACTUALIZACION_USUARIO','Usuario actualizado: Marpon - Cambios: Actualización general del usuario','USUARIOS',31,'TBL_MS_USUARIO',NULL,NULL,'EXITO',NULL,'TRIGGER','2026-07-25 18:33:32'),(1338,31,'2026-07-25 18:33:32','LOGIN','Inicio de sesión exitoso','AUTENTICACIÓN',NULL,NULL,'127.0.0.1','Sistema','EXITO',NULL,'SISTEMA_WEB','2026-07-25 18:33:32'),(1339,31,'2026-07-25 18:33:56','ACTUALIZACION_USUARIO','Usuario actualizado: Marpon - Cambios: Actualización general del usuario','USUARIOS',31,'TBL_MS_USUARIO',NULL,NULL,'EXITO',NULL,'TRIGGER','2026-07-25 18:33:56'),(1340,31,'2026-07-25 18:36:24','ACTUALIZACION_USUARIO','Usuario actualizado: Marpon - Cambios: Actualización general del usuario','USUARIOS',31,'TBL_MS_USUARIO',NULL,NULL,'EXITO',NULL,'TRIGGER','2026-07-25 18:36:24'),(1341,31,'2026-07-25 18:36:24','CAMBIO_CONTRASENA','Usuario cambió su contraseña','SEGURIDAD',31,'TBL_MS_USUARIO','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','EXITO',NULL,'Marpon','2026-07-25 18:36:24'),(1342,31,'2026-07-25 18:36:35','ACTUALIZACION_USUARIO','Usuario actualizado: Marpon - Cambios: Actualización general del usuario','USUARIOS',31,'TBL_MS_USUARIO',NULL,NULL,'EXITO',NULL,'TRIGGER','2026-07-25 18:36:35'),(1343,31,'2026-07-25 18:36:35','LOGIN','Inicio de sesión exitoso','AUTENTICACIÓN',NULL,NULL,'127.0.0.1','Sistema','EXITO',NULL,'SISTEMA_WEB','2026-07-25 18:36:35'),(1344,NULL,'2026-07-25 18:41:29','ACTUALIZACION_USUARIO','Usuario actualizado: ADMIN - Cambios: Actualización general del usuario','USUARIOS',1,'TBL_MS_USUARIO',NULL,NULL,'EXITO',NULL,'TRIGGER','2026-07-25 18:41:29'),(1345,1,'2026-07-25 18:41:29','LOGIN','Inicio de sesión exitoso','AUTENTICACIÓN',NULL,NULL,'127.0.0.1','Sistema','EXITO',NULL,'SISTEMA_WEB','2026-07-25 18:41:29'),(1346,1,'2026-07-25 18:58:22','EXPORTAR_EXCEL_USUARIOS','Exportados 10 usuarios a Excel','USUARIOS',NULL,'TBL_MS_USUARIO','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','EXITO',NULL,'SISTEMA_WEB','2026-07-25 18:58:22'),(1347,1,'2026-07-25 18:58:35','EXPORTAR_EXCEL_USUARIOS','Exportados 10 usuarios a Excel','USUARIOS',NULL,'TBL_MS_USUARIO','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','EXITO',NULL,'SISTEMA_WEB','2026-07-25 18:58:35'),(1348,NULL,'2026-07-26 12:38:26','ACTUALIZACION_USUARIO','Usuario actualizado: ADMIN - Cambios: Actualización general del usuario','USUARIOS',1,'TBL_MS_USUARIO',NULL,NULL,'EXITO',NULL,'TRIGGER','2026-07-26 12:38:26'),(1349,1,'2026-07-26 12:38:26','LOGIN','Inicio de sesión exitoso','AUTENTICACIÓN',NULL,NULL,'127.0.0.1','Sistema','EXITO',NULL,'SISTEMA_WEB','2026-07-26 12:38:26'),(1350,NULL,'2026-07-26 12:46:11','ACTUALIZACION_USUARIO','Usuario actualizado: ADMIN - Cambios: Actualización general del usuario','USUARIOS',1,'TBL_MS_USUARIO',NULL,NULL,'EXITO',NULL,'TRIGGER','2026-07-26 12:46:11'),(1351,1,'2026-07-26 12:46:11','LOGIN','Inicio de sesión exitoso','AUTENTICACIÓN',NULL,NULL,'127.0.0.1','Sistema','EXITO',NULL,'SISTEMA_WEB','2026-07-26 12:46:11'),(1352,1,'2026-07-26 12:46:56','ACCESO_CITAS','Acceso a la vista de citas','CITAS',NULL,'TBL_CITAS','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','EXITO',NULL,'SISTEMA_WEB','2026-07-26 12:46:56'),(1353,1,'2026-07-26 12:55:58','ACCESO_CITAS','Acceso a la vista de citas','CITAS',NULL,'TBL_CITAS','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','EXITO',NULL,'SISTEMA_WEB','2026-07-26 12:55:58'),(1354,NULL,'2026-07-26 13:16:02','ACTUALIZACION_USUARIO','Usuario actualizado: ADMIN - Cambios: Actualización general del usuario','USUARIOS',1,'TBL_MS_USUARIO',NULL,NULL,'EXITO',NULL,'TRIGGER','2026-07-26 13:16:02'),(1355,1,'2026-07-26 13:16:02','LOGIN','Inicio de sesión exitoso','AUTENTICACIÓN',NULL,NULL,'127.0.0.1','Sistema','EXITO',NULL,'SISTEMA_WEB','2026-07-26 13:16:02'),(1356,NULL,'2026-07-26 13:20:25','ACTUALIZACION_USUARIO','Usuario actualizado: ADMIN - Cambios: Actualización general del usuario','USUARIOS',1,'TBL_MS_USUARIO',NULL,NULL,'EXITO',NULL,'TRIGGER','2026-07-26 13:20:25'),(1357,1,'2026-07-26 13:20:25','LOGIN','Inicio de sesión exitoso','AUTENTICACIÓN',NULL,NULL,'127.0.0.1','Sistema','EXITO',NULL,'SISTEMA_WEB','2026-07-26 13:20:25'),(1358,NULL,'2026-07-26 13:34:51','ACTUALIZACION_USUARIO','Usuario actualizado: ADMIN - Cambios: Actualización general del usuario','USUARIOS',1,'TBL_MS_USUARIO',NULL,NULL,'EXITO',NULL,'TRIGGER','2026-07-26 13:34:51'),(1359,1,'2026-07-26 13:34:51','LOGIN','Inicio de sesión exitoso','AUTENTICACIÓN',NULL,NULL,'127.0.0.1','Sistema','EXITO',NULL,'SISTEMA_WEB','2026-07-26 13:34:51'),(1360,1,'2026-07-26 13:34:56','ACCESO_PRECLINICA','Acceso a la vista de preclínica','PRECLINICA',NULL,'TBL_PRECLINICA','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','EXITO',NULL,'SISTEMA_WEB','2026-07-26 13:34:56'),(1361,NULL,'2026-07-26 13:38:00','CREACION_USUARIO','Nuevo usuario creado: Dennise22 - SUZANE DINNISE MARTINEZ PONCE','USUARIOS',35,'TBL_MS_USUARIO',NULL,NULL,'EXITO',NULL,'TRIGGER','2026-07-26 13:38:00'),(1362,NULL,'2026-07-26 13:38:00','REGISTRO_MODAL','Nuevo usuario registrado desde modal: Dennise22 con rol 3','AUTENTICACION',35,'TBL_MS_USUARIO','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','EXITO',NULL,'SISTEMA_WEB','2026-07-26 13:38:00'),(1363,NULL,'2026-07-26 13:38:42','ACTUALIZACION_USUARIO','Usuario actualizado: Dennise22 - Cambios: Actualización general del usuario','USUARIOS',35,'TBL_MS_USUARIO',NULL,NULL,'EXITO',NULL,'TRIGGER','2026-07-26 13:38:42'),(1364,NULL,'2026-07-26 13:38:42','LOGIN','Inicio de sesión exitoso','AUTENTICACIÓN',NULL,NULL,'127.0.0.1','Sistema','EXITO',NULL,'SISTEMA_WEB','2026-07-26 13:38:42'),(1365,NULL,'2026-07-26 13:41:14','ACTUALIZACION_USUARIO','Usuario actualizado: Dennise22 - Cambios: Actualización general del usuario','USUARIOS',35,'TBL_MS_USUARIO',NULL,NULL,'EXITO',NULL,'TRIGGER','2026-07-26 13:41:14'),(1366,NULL,'2026-07-26 13:41:14','CAMBIO_CONTRASENA','Usuario cambió su contraseña','SEGURIDAD',35,'TBL_MS_USUARIO','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','EXITO',NULL,'Dennise22','2026-07-26 13:41:14'),(1367,NULL,'2026-07-26 13:41:50','ACTUALIZACION_USUARIO','Usuario actualizado: Dennise22 - Cambios: Actualización general del usuario','USUARIOS',35,'TBL_MS_USUARIO',NULL,NULL,'EXITO',NULL,'TRIGGER','2026-07-26 13:41:50'),(1368,NULL,'2026-07-26 13:41:50','LOGIN','Inicio de sesión exitoso','AUTENTICACIÓN',NULL,NULL,'127.0.0.1','Sistema','EXITO',NULL,'SISTEMA_WEB','2026-07-26 13:41:50'),(1369,NULL,'2026-07-26 13:42:08','ACTUALIZACION_USUARIO','Usuario actualizado: Dennise22 - Cambios: Actualización general del usuario','USUARIOS',35,'TBL_MS_USUARIO',NULL,NULL,'EXITO',NULL,'TRIGGER','2026-07-26 13:42:08'),(1370,NULL,'2026-07-26 13:42:08','LOGIN','Inicio de sesión exitoso','AUTENTICACIÓN',NULL,NULL,'127.0.0.1','Sistema','EXITO',NULL,'SISTEMA_WEB','2026-07-26 13:42:08'),(1371,NULL,'2026-07-26 13:49:57','ACTUALIZACION_USUARIO','Usuario actualizado: Dennise22 - Cambios: Actualización general del usuario','USUARIOS',35,'TBL_MS_USUARIO',NULL,NULL,'EXITO',NULL,'TRIGGER','2026-07-26 13:49:57'),(1372,NULL,'2026-07-26 13:49:57','LOGIN','Inicio de sesión exitoso','AUTENTICACIÓN',NULL,NULL,'127.0.0.1','Sistema','EXITO',NULL,'SISTEMA_WEB','2026-07-26 13:49:57'),(1373,NULL,'2026-07-26 14:04:47','ACTUALIZACION_USUARIO','Usuario actualizado: ADMIN - Cambios: Actualización general del usuario','USUARIOS',1,'TBL_MS_USUARIO',NULL,NULL,'EXITO',NULL,'TRIGGER','2026-07-26 14:04:47'),(1374,1,'2026-07-26 14:04:47','LOGIN','Inicio de sesión exitoso','AUTENTICACIÓN',NULL,NULL,'127.0.0.1','Sistema','EXITO',NULL,'SISTEMA_WEB','2026-07-26 14:04:47'),(1375,NULL,'2026-07-26 14:23:30','ACTUALIZACION_USUARIO','Usuario actualizado: ADMIN - Cambios: Actualización general del usuario','USUARIOS',1,'TBL_MS_USUARIO',NULL,NULL,'EXITO',NULL,'TRIGGER','2026-07-26 14:23:30'),(1376,1,'2026-07-26 14:23:30','LOGIN','Inicio de sesión exitoso','AUTENTICACIÓN',NULL,NULL,'127.0.0.1','Sistema','EXITO',NULL,'SISTEMA_WEB','2026-07-26 14:23:30'),(1377,1,'2026-07-26 14:43:10','ACCESO_CITAS','Acceso a la vista de citas','CITAS',NULL,'TBL_CITAS','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','EXITO',NULL,'SISTEMA_WEB','2026-07-26 14:43:10'),(1378,1,'2026-07-26 14:43:18','ACCESO_PRECLINICA','Acceso a la vista de preclínica','PRECLINICA',NULL,'TBL_PRECLINICA','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','EXITO',NULL,'SISTEMA_WEB','2026-07-26 14:43:18'),(1379,1,'2026-07-26 14:43:22','ACCESO_ESPECIALIDADES','Acceso a la vista de especialidades','ESPECIALIDADES',NULL,'TBL_ESPECIALIDADES','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','EXITO',NULL,'SISTEMA_WEB','2026-07-26 14:43:22'),(1380,NULL,'2026-07-26 15:09:05','ACTUALIZACION_USUARIO','Usuario actualizado: ADMIN - Cambios: Actualización general del usuario','USUARIOS',1,'TBL_MS_USUARIO',NULL,NULL,'EXITO',NULL,'TRIGGER','2026-07-26 15:09:05'),(1381,1,'2026-07-26 15:09:05','LOGIN','Inicio de sesión exitoso','AUTENTICACIÓN',NULL,NULL,'127.0.0.1','Sistema','EXITO',NULL,'SISTEMA_WEB','2026-07-26 15:09:05'),(1382,1,'2026-07-26 15:29:38','ELIMINACION_USUARIO','Usuario Dennise22 (ID 35) eliminado permanentemente','USUARIOS',35,'TBL_MS_USUARIO','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','EXITO',NULL,'SISTEMA_WEB','2026-07-26 15:29:38'),(1383,NULL,'2026-07-26 15:30:53','CREACION_USUARIO','Nuevo usuario creado: Suzane22 - SUZANE DENISSE MARTINEZ PONCE','USUARIOS',36,'TBL_MS_USUARIO',NULL,NULL,'EXITO',NULL,'TRIGGER','2026-07-26 15:30:53'),(1384,NULL,'2026-07-26 15:30:53','REGISTRO_MODAL','Nuevo usuario registrado desde modal: Suzane22 con rol 3','AUTENTICACION',36,'TBL_MS_USUARIO','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','EXITO',NULL,'SISTEMA_WEB','2026-07-26 15:30:53'),(1385,NULL,'2026-07-26 15:32:46','ACTUALIZACION_USUARIO','Usuario actualizado: Suzane22 - Cambios: Actualización general del usuario','USUARIOS',36,'TBL_MS_USUARIO',NULL,NULL,'EXITO',NULL,'TRIGGER','2026-07-26 15:32:46'),(1386,NULL,'2026-07-26 15:32:46','LOGIN','Inicio de sesión exitoso','AUTENTICACIÓN',NULL,NULL,'127.0.0.1','Sistema','EXITO',NULL,'SISTEMA_WEB','2026-07-26 15:32:46'),(1387,NULL,'2026-07-26 15:33:38','ACTUALIZACION_USUARIO','Usuario actualizado: Suzane22 - Cambios: Actualización general del usuario','USUARIOS',36,'TBL_MS_USUARIO',NULL,NULL,'EXITO',NULL,'TRIGGER','2026-07-26 15:33:38'),(1388,NULL,'2026-07-26 15:33:38','CAMBIO_CONTRASENA','Usuario cambió su contraseña','SEGURIDAD',36,'TBL_MS_USUARIO','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','EXITO',NULL,'Suzane22','2026-07-26 15:33:38'),(1389,NULL,'2026-07-26 15:34:03','ACTUALIZACION_USUARIO','Usuario actualizado: Suzane22 - Cambios: Actualización general del usuario','USUARIOS',36,'TBL_MS_USUARIO',NULL,NULL,'EXITO',NULL,'TRIGGER','2026-07-26 15:34:03'),(1390,NULL,'2026-07-26 15:34:03','LOGIN','Inicio de sesión exitoso','AUTENTICACIÓN',NULL,NULL,'127.0.0.1','Sistema','EXITO',NULL,'SISTEMA_WEB','2026-07-26 15:34:03'),(1391,1,'2026-07-26 16:10:09','CREACION_PACIENTE','Nuevo paciente creado: SDAFSDBFDSGAFDSG FDNGHFHDH (0801445566677)','PACIENTES',6,'TBL_PACIENTE',NULL,NULL,'EXITO',NULL,'TRIGGER','2026-07-26 16:10:09'),(1392,NULL,'2026-07-26 16:11:05','ACTUALIZACION_USUARIO','Usuario actualizado: ADMIN - Cambios: Actualización general del usuario','USUARIOS',1,'TBL_MS_USUARIO',NULL,NULL,'EXITO',NULL,'TRIGGER','2026-07-26 16:11:05'),(1393,1,'2026-07-26 16:11:05','LOGIN','Inicio de sesión exitoso','AUTENTICACIÓN',NULL,NULL,'127.0.0.1','Sistema','EXITO',NULL,'SISTEMA_WEB','2026-07-26 16:11:05'),(1394,NULL,'2026-07-26 16:14:35','ACTUALIZACION_USUARIO','Usuario actualizado: Suzane22 - Cambios: Actualización general del usuario','USUARIOS',36,'TBL_MS_USUARIO',NULL,NULL,'EXITO',NULL,'TRIGGER','2026-07-26 16:14:35'),(1395,NULL,'2026-07-26 16:14:35','LOGIN','Inicio de sesión exitoso','AUTENTICACIÓN',NULL,NULL,'127.0.0.1','Sistema','EXITO',NULL,'SISTEMA_WEB','2026-07-26 16:14:35'),(1396,NULL,'2026-07-26 16:16:42','ACTUALIZACION_USUARIO','Usuario actualizado: ADMIN - Cambios: Actualización general del usuario','USUARIOS',1,'TBL_MS_USUARIO',NULL,NULL,'EXITO',NULL,'TRIGGER','2026-07-26 16:16:42'),(1397,1,'2026-07-26 16:16:42','LOGIN','Inicio de sesión exitoso','AUTENTICACIÓN',NULL,NULL,'127.0.0.1','Sistema','EXITO',NULL,'SISTEMA_WEB','2026-07-26 16:16:42'),(1398,NULL,'2026-07-26 16:35:39','ACTUALIZACION_USUARIO','Usuario actualizado: ADMIN - Cambios: Actualización general del usuario','USUARIOS',1,'TBL_MS_USUARIO',NULL,NULL,'EXITO',NULL,'TRIGGER','2026-07-26 16:35:39'),(1399,1,'2026-07-26 16:35:39','LOGIN','Inicio de sesión exitoso','AUTENTICACIÓN',NULL,NULL,'127.0.0.1','Sistema','EXITO',NULL,'SISTEMA_WEB','2026-07-26 16:35:39'),(1400,1,'2026-07-26 16:42:38','ACTUALIZACION_USUARIO','Usuario actualizado: Suzane22 - Cambios: Actualización general del usuario','USUARIOS',36,'TBL_MS_USUARIO',NULL,NULL,'EXITO',NULL,'TRIGGER','2026-07-26 16:42:38'),(1401,1,'2026-07-26 16:42:38','ACTUALIZACION_USUARIO','Usuario Suzane22 actualizado. Rol: 51. Especialidades: ','USUARIOS',36,'TBL_MS_USUARIO','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','EXITO',NULL,'SISTEMA_WEB','2026-07-26 16:42:38'),(1402,1,'2026-07-26 16:43:43','ACTUALIZACION_USUARIO','Usuario actualizado: Suzane22 - Cambios: Actualización general del usuario','USUARIOS',36,'TBL_MS_USUARIO',NULL,NULL,'EXITO',NULL,'TRIGGER','2026-07-26 16:43:43'),(1403,NULL,'2026-07-26 16:43:43','LOGIN','Inicio de sesión exitoso','AUTENTICACIÓN',NULL,NULL,'127.0.0.1','Sistema','EXITO',NULL,'SISTEMA_WEB','2026-07-26 16:43:43'),(1404,NULL,'2026-07-26 16:51:44','ACTUALIZACION_USUARIO','Usuario actualizado: ADMIN - Cambios: Actualización general del usuario','USUARIOS',1,'TBL_MS_USUARIO',NULL,NULL,'EXITO',NULL,'TRIGGER','2026-07-26 16:51:44'),(1405,1,'2026-07-26 16:51:44','LOGIN','Inicio de sesión exitoso','AUTENTICACIÓN',NULL,NULL,'127.0.0.1','Sistema','EXITO',NULL,'SISTEMA_WEB','2026-07-26 16:51:44'),(1406,NULL,'2026-07-26 16:59:57','ACTUALIZACION_USUARIO','Usuario actualizado: ADMIN - Cambios: Actualización general del usuario','USUARIOS',1,'TBL_MS_USUARIO',NULL,NULL,'EXITO',NULL,'TRIGGER','2026-07-26 16:59:57'),(1407,1,'2026-07-26 16:59:57','LOGIN','Inicio de sesión exitoso','AUTENTICACIÓN',NULL,NULL,'127.0.0.1','Sistema','EXITO',NULL,'SISTEMA_WEB','2026-07-26 16:59:57'),(1408,1,'2026-07-26 17:25:59','ACTUALIZACION_USUARIO','Usuario actualizado: Suzane22 - Cambios: Actualización general del usuario','USUARIOS',36,'TBL_MS_USUARIO',NULL,NULL,'EXITO',NULL,'TRIGGER','2026-07-26 17:25:59'),(1409,NULL,'2026-07-26 17:25:59','LOGIN','Inicio de sesión exitoso','AUTENTICACIÓN',NULL,NULL,'127.0.0.1','Sistema','EXITO',NULL,'SISTEMA_WEB','2026-07-26 17:25:59'),(1410,NULL,'2026-07-26 17:42:13','ACTUALIZACION_USUARIO','Usuario actualizado: ADMIN - Cambios: Actualización general del usuario','USUARIOS',1,'TBL_MS_USUARIO',NULL,NULL,'EXITO',NULL,'TRIGGER','2026-07-26 17:42:13'),(1411,1,'2026-07-26 17:42:14','LOGIN','Inicio de sesión exitoso','AUTENTICACIÓN',NULL,NULL,'127.0.0.1','Sistema','EXITO',NULL,'SISTEMA_WEB','2026-07-26 17:42:14'),(1412,1,'2026-07-26 17:43:27','ACTUALIZACION_USUARIO','Usuario actualizado: Suzane22 - Cambios: Actualización general del usuario','USUARIOS',36,'TBL_MS_USUARIO',NULL,NULL,'EXITO',NULL,'TRIGGER','2026-07-26 17:43:27'),(1413,NULL,'2026-07-26 17:43:27','LOGIN','Inicio de sesión exitoso','AUTENTICACIÓN',NULL,NULL,'127.0.0.1','Sistema','EXITO',NULL,'SISTEMA_WEB','2026-07-26 17:43:27'),(1414,NULL,'2026-07-26 17:49:37','ACTUALIZACION_USUARIO','Usuario actualizado: ADMIN - Cambios: Actualización general del usuario','USUARIOS',1,'TBL_MS_USUARIO',NULL,NULL,'EXITO',NULL,'TRIGGER','2026-07-26 17:49:37'),(1415,1,'2026-07-26 17:49:37','LOGIN','Inicio de sesión exitoso','AUTENTICACIÓN',NULL,NULL,'127.0.0.1','Sistema','EXITO',NULL,'SISTEMA_WEB','2026-07-26 17:49:37'),(1416,1,'2026-07-26 17:50:36','ACTUALIZACION_USUARIO','Usuario actualizado: Suzane22 - Cambios: Actualización general del usuario','USUARIOS',36,'TBL_MS_USUARIO',NULL,NULL,'EXITO',NULL,'TRIGGER','2026-07-26 17:50:36'),(1417,NULL,'2026-07-26 17:50:36','LOGIN','Inicio de sesión exitoso','AUTENTICACIÓN',NULL,NULL,'127.0.0.1','Sistema','EXITO',NULL,'SISTEMA_WEB','2026-07-26 17:50:36'),(1418,1,'2026-07-26 17:51:28','ACTUALIZACION_USUARIO','Usuario actualizado: Suzane22 - Cambios: Actualización general del usuario','USUARIOS',36,'TBL_MS_USUARIO',NULL,NULL,'EXITO',NULL,'TRIGGER','2026-07-26 17:51:28'),(1419,NULL,'2026-07-26 17:51:28','LOGIN','Inicio de sesión exitoso','AUTENTICACIÓN',NULL,NULL,'127.0.0.1','Sistema','EXITO',NULL,'SISTEMA_WEB','2026-07-26 17:51:28'),(1420,NULL,'2026-07-26 17:51:47','ACTUALIZACION_USUARIO','Usuario actualizado: Suzane22 - Cambios: Actualización general del usuario','USUARIOS',36,'TBL_MS_USUARIO',NULL,NULL,'EXITO',NULL,'TRIGGER','2026-07-26 17:51:47'),(1421,NULL,'2026-07-26 17:51:47','ACTUALIZACION_USUARIO','Usuario Suzane22 actualizado. Rol: 3. Especialidades: ','USUARIOS',36,'TBL_MS_USUARIO','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','EXITO',NULL,'SISTEMA_WEB','2026-07-26 17:51:47'),(1422,NULL,'2026-07-26 17:58:20','ACCESO_PRECLINICA','Acceso a la vista de preclínica','PRECLINICA',NULL,'TBL_PRECLINICA','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','EXITO',NULL,'SISTEMA_WEB','2026-07-26 17:58:20'),(1423,NULL,'2026-07-26 17:58:29','ACTUALIZACION_USUARIO','Usuario actualizado: ADMIN - Cambios: Actualización general del usuario','USUARIOS',1,'TBL_MS_USUARIO',NULL,NULL,'EXITO',NULL,'TRIGGER','2026-07-26 17:58:29'),(1424,1,'2026-07-26 17:58:29','LOGIN','Inicio de sesión exitoso','AUTENTICACIÓN',NULL,NULL,'127.0.0.1','Sistema','EXITO',NULL,'SISTEMA_WEB','2026-07-26 17:58:29'),(1425,1,'2026-07-26 17:58:49','ACTUALIZACION_USUARIO','Usuario actualizado: Suzane22 - Cambios: Actualización general del usuario','USUARIOS',36,'TBL_MS_USUARIO',NULL,NULL,'EXITO',NULL,'TRIGGER','2026-07-26 17:58:49'),(1426,1,'2026-07-26 17:58:49','ACTUALIZACION_USUARIO','Usuario Suzane22 actualizado. Rol: 51. Especialidades: ','USUARIOS',36,'TBL_MS_USUARIO','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','EXITO',NULL,'SISTEMA_WEB','2026-07-26 17:58:49'),(1427,1,'2026-07-26 17:59:12','ACTUALIZACION_USUARIO','Usuario actualizado: Suzane22 - Cambios: Actualización general del usuario','USUARIOS',36,'TBL_MS_USUARIO',NULL,NULL,'EXITO',NULL,'TRIGGER','2026-07-26 17:59:12'),(1428,NULL,'2026-07-26 17:59:12','LOGIN','Inicio de sesión exitoso','AUTENTICACIÓN',NULL,NULL,'127.0.0.1','Sistema','EXITO',NULL,'SISTEMA_WEB','2026-07-26 17:59:12'),(1429,NULL,'2026-07-26 18:00:09','ACTUALIZACION_USUARIO','Usuario actualizado: ADMIN - Cambios: Actualización general del usuario','USUARIOS',1,'TBL_MS_USUARIO',NULL,NULL,'EXITO',NULL,'TRIGGER','2026-07-26 18:00:09'),(1430,1,'2026-07-26 18:00:09','LOGIN','Inicio de sesión exitoso','AUTENTICACIÓN',NULL,NULL,'127.0.0.1','Sistema','EXITO',NULL,'SISTEMA_WEB','2026-07-26 18:00:09'),(1431,1,'2026-07-26 18:01:23','ACTUALIZACION_USUARIO','Usuario actualizado: Suzane22 - Cambios: Actualización general del usuario','USUARIOS',36,'TBL_MS_USUARIO',NULL,NULL,'EXITO',NULL,'TRIGGER','2026-07-26 18:01:23'),(1432,NULL,'2026-07-26 18:01:23','LOGIN','Inicio de sesión exitoso','AUTENTICACIÓN',NULL,NULL,'127.0.0.1','Sistema','EXITO',NULL,'SISTEMA_WEB','2026-07-26 18:01:23'),(1433,NULL,'2026-07-26 18:12:51','ACTUALIZACION_USUARIO','Usuario actualizado: ADMIN - Cambios: Actualización general del usuario','USUARIOS',1,'TBL_MS_USUARIO',NULL,NULL,'EXITO',NULL,'TRIGGER','2026-07-26 18:12:51'),(1434,1,'2026-07-26 18:12:51','LOGIN','Inicio de sesión exitoso','AUTENTICACIÓN',NULL,NULL,'127.0.0.1','Sistema','EXITO',NULL,'SISTEMA_WEB','2026-07-26 18:12:51'),(1435,1,'2026-07-26 18:13:46','ACTUALIZACION_USUARIO','Usuario actualizado: Suzane22 - Cambios: Actualización general del usuario','USUARIOS',36,'TBL_MS_USUARIO',NULL,NULL,'EXITO',NULL,'TRIGGER','2026-07-26 18:13:46'),(1436,NULL,'2026-07-26 18:13:46','LOGIN','Inicio de sesión exitoso','AUTENTICACIÓN',NULL,NULL,'127.0.0.1','Sistema','EXITO',NULL,'SISTEMA_WEB','2026-07-26 18:13:46'),(1437,NULL,'2026-07-26 18:15:51','ACTUALIZACION_USUARIO','Usuario actualizado: ADMIN - Cambios: Actualización general del usuario','USUARIOS',1,'TBL_MS_USUARIO',NULL,NULL,'EXITO',NULL,'TRIGGER','2026-07-26 18:15:51'),(1438,1,'2026-07-26 18:15:51','LOGIN','Inicio de sesión exitoso','AUTENTICACIÓN',NULL,NULL,'127.0.0.1','Sistema','EXITO',NULL,'SISTEMA_WEB','2026-07-26 18:15:51'),(1439,NULL,'2026-07-26 18:17:29','ACTUALIZACION_USUARIO','Usuario actualizado: ADMIN - Cambios: Actualización general del usuario','USUARIOS',1,'TBL_MS_USUARIO',NULL,NULL,'EXITO',NULL,'TRIGGER','2026-07-26 18:17:29'),(1440,1,'2026-07-26 18:17:29','LOGIN','Inicio de sesión exitoso','AUTENTICACIÓN',NULL,NULL,'127.0.0.1','Sistema','EXITO',NULL,'SISTEMA_WEB','2026-07-26 18:17:29'),(1441,1,'2026-07-26 18:17:37','ELIMINACION_USUARIO','Usuario Suzane22 (ID 36) eliminado permanentemente','USUARIOS',36,'TBL_MS_USUARIO','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','EXITO',NULL,'SISTEMA_WEB','2026-07-26 18:17:37'),(1442,1,'2026-07-26 18:17:42','ELIMINACION_USUARIO','Usuario Profesor123 (ID 34) eliminado permanentemente','USUARIOS',34,'TBL_MS_USUARIO','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','EXITO',NULL,'SISTEMA_WEB','2026-07-26 18:17:42'),(1443,1,'2026-07-26 18:18:10','CREACION_ROL','Nuevo rol creado: DISEÑADOR','ROLES',53,'TBL_MS_ROLES',NULL,NULL,'EXITO',NULL,'TRIGGER','2026-07-26 18:18:10'),(1444,NULL,'2026-07-26 18:20:19','CREACION_USUARIO','Nuevo usuario creado: Suzane22 - SUZANE DENNISE MARTINEZ PONCE','USUARIOS',37,'TBL_MS_USUARIO',NULL,NULL,'EXITO',NULL,'TRIGGER','2026-07-26 18:20:19'),(1445,37,'2026-07-26 18:20:19','REGISTRO_MODAL','Nuevo usuario registrado desde modal: Suzane22 con rol 53','AUTENTICACION',37,'TBL_MS_USUARIO','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','EXITO',NULL,'SISTEMA_WEB','2026-07-26 18:20:19'),(1446,NULL,'2026-07-26 18:21:19','ACTUALIZACION_USUARIO','Usuario actualizado: Suzane22 - Cambios: Actualización general del usuario','USUARIOS',37,'TBL_MS_USUARIO',NULL,NULL,'EXITO',NULL,'TRIGGER','2026-07-26 18:21:19'),(1447,37,'2026-07-26 18:21:19','LOGIN','Inicio de sesión exitoso','AUTENTICACIÓN',NULL,NULL,'127.0.0.1','Sistema','EXITO',NULL,'SISTEMA_WEB','2026-07-26 18:21:19'),(1448,NULL,'2026-07-26 18:21:34','ACTUALIZACION_USUARIO','Usuario actualizado: ADMIN - Cambios: Actualización general del usuario','USUARIOS',1,'TBL_MS_USUARIO',NULL,NULL,'EXITO',NULL,'TRIGGER','2026-07-26 18:21:34'),(1449,1,'2026-07-26 18:21:34','LOGIN','Inicio de sesión exitoso','AUTENTICACIÓN',NULL,NULL,'127.0.0.1','Sistema','EXITO',NULL,'SISTEMA_WEB','2026-07-26 18:21:34'),(1450,NULL,'2026-07-26 18:26:49','ACTUALIZACION_USUARIO','Usuario actualizado: ADMIN - Cambios: Actualización general del usuario','USUARIOS',1,'TBL_MS_USUARIO',NULL,NULL,'EXITO',NULL,'TRIGGER','2026-07-26 18:26:49'),(1451,1,'2026-07-26 18:26:49','LOGIN','Inicio de sesión exitoso','AUTENTICACIÓN',NULL,NULL,'127.0.0.1','Sistema','EXITO',NULL,'SISTEMA_WEB','2026-07-26 18:26:49'),(1452,NULL,'2026-07-26 18:31:32','ACTUALIZACION_USUARIO','Usuario actualizado: Suzane22 - Cambios: Actualización general del usuario','USUARIOS',37,'TBL_MS_USUARIO',NULL,NULL,'EXITO',NULL,'TRIGGER','2026-07-26 18:31:32'),(1453,37,'2026-07-26 18:31:32','LOGIN','Inicio de sesión exitoso','AUTENTICACIÓN',NULL,NULL,'127.0.0.1','Sistema','EXITO',NULL,'SISTEMA_WEB','2026-07-26 18:31:32'),(1454,NULL,'2026-07-26 18:32:46','ACTUALIZACION_USUARIO','Usuario actualizado: ADMIN - Cambios: Actualización general del usuario','USUARIOS',1,'TBL_MS_USUARIO',NULL,NULL,'EXITO',NULL,'TRIGGER','2026-07-26 18:32:46'),(1455,1,'2026-07-26 18:32:46','LOGIN','Inicio de sesión exitoso','AUTENTICACIÓN',NULL,NULL,'127.0.0.1','Sistema','EXITO',NULL,'SISTEMA_WEB','2026-07-26 18:32:46'),(1456,NULL,'2026-07-26 18:33:10','ACTUALIZACION_USUARIO','Usuario actualizado: ADMIN - Cambios: Actualización general del usuario','USUARIOS',1,'TBL_MS_USUARIO',NULL,NULL,'EXITO',NULL,'TRIGGER','2026-07-26 18:33:10'),(1457,1,'2026-07-26 18:33:10','LOGIN','Inicio de sesión exitoso','AUTENTICACIÓN',NULL,NULL,'127.0.0.1','Sistema','EXITO',NULL,'SISTEMA_WEB','2026-07-26 18:33:10'),(1458,NULL,'2026-07-26 18:33:34','ACTUALIZACION_USUARIO','Usuario actualizado: Suzane22 - Cambios: Actualización general del usuario','USUARIOS',37,'TBL_MS_USUARIO',NULL,NULL,'EXITO',NULL,'TRIGGER','2026-07-26 18:33:34'),(1459,37,'2026-07-26 18:33:34','LOGIN','Inicio de sesión exitoso','AUTENTICACIÓN',NULL,NULL,'127.0.0.1','Sistema','EXITO',NULL,'SISTEMA_WEB','2026-07-26 18:33:34'),(1460,NULL,'2026-07-26 18:40:32','ACTUALIZACION_USUARIO','Usuario actualizado: ADMIN - Cambios: Actualización general del usuario','USUARIOS',1,'TBL_MS_USUARIO',NULL,NULL,'EXITO',NULL,'TRIGGER','2026-07-26 18:40:32'),(1461,1,'2026-07-26 18:40:32','LOGIN','Inicio de sesión exitoso','AUTENTICACIÓN',NULL,NULL,'127.0.0.1','Sistema','EXITO',NULL,'SISTEMA_WEB','2026-07-26 18:40:32'),(1462,NULL,'2026-07-26 18:42:15','ACTUALIZACION_USUARIO','Usuario actualizado: ADMIN - Cambios: Actualización general del usuario','USUARIOS',1,'TBL_MS_USUARIO',NULL,NULL,'EXITO',NULL,'TRIGGER','2026-07-26 18:42:15'),(1463,1,'2026-07-26 18:42:15','LOGIN','Inicio de sesión exitoso','AUTENTICACIÓN',NULL,NULL,'127.0.0.1','Sistema','EXITO',NULL,'SISTEMA_WEB','2026-07-26 18:42:15'),(1464,NULL,'2026-07-26 18:42:33','ACTUALIZACION_USUARIO','Usuario actualizado: Suzane22 - Cambios: Actualización general del usuario','USUARIOS',37,'TBL_MS_USUARIO',NULL,NULL,'EXITO',NULL,'TRIGGER','2026-07-26 18:42:33'),(1465,37,'2026-07-26 18:42:33','LOGIN','Inicio de sesión exitoso','AUTENTICACIÓN',NULL,NULL,'127.0.0.1','Sistema','EXITO',NULL,'SISTEMA_WEB','2026-07-26 18:42:33'),(1466,1,'2026-07-26 18:42:47','ACTUALIZACION_PACIENTE','Paciente actualizado: SDAFSDBFDSG FDNGHFHDH','PACIENTES',6,'TBL_PACIENTE',NULL,NULL,'EXITO',NULL,'TRIGGER','2026-07-26 18:42:47'),(1467,1,'2026-07-26 18:42:47','ACTUALIZACION_PACIENTE','Paciente actualizado: SDAFSDBFDSG FDNGHFHDH','PACIENTES',6,'TBL_PACIENTE',NULL,NULL,'EXITO',NULL,'TRIGGER','2026-07-26 18:42:47'),(1468,NULL,'2026-07-26 18:43:42','ACTUALIZACION_USUARIO','Usuario actualizado: ADMIN - Cambios: Actualización general del usuario','USUARIOS',1,'TBL_MS_USUARIO',NULL,NULL,'EXITO',NULL,'TRIGGER','2026-07-26 18:43:42'),(1469,1,'2026-07-26 18:43:42','LOGIN','Inicio de sesión exitoso','AUTENTICACIÓN',NULL,NULL,'127.0.0.1','Sistema','EXITO',NULL,'SISTEMA_WEB','2026-07-26 18:43:42'),(1470,NULL,'2026-07-26 18:52:31','ACTUALIZACION_USUARIO','Usuario actualizado: Suzane22 - Cambios: Actualización general del usuario','USUARIOS',37,'TBL_MS_USUARIO',NULL,NULL,'EXITO',NULL,'TRIGGER','2026-07-26 18:52:31'),(1471,37,'2026-07-26 18:52:31','LOGIN','Inicio de sesión exitoso','AUTENTICACIÓN',NULL,NULL,'127.0.0.1','Sistema','EXITO',NULL,'SISTEMA_WEB','2026-07-26 18:52:31'),(1472,37,'2026-07-26 18:52:34','ACCESO_PRECLINICA','Acceso a la vista de preclínica','PRECLINICA',NULL,'TBL_PRECLINICA','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','EXITO',NULL,'SISTEMA_WEB','2026-07-26 18:52:34'),(1473,NULL,'2026-07-26 18:58:49','ACTUALIZACION_USUARIO','Usuario actualizado: ADMIN - Cambios: Actualización general del usuario','USUARIOS',1,'TBL_MS_USUARIO',NULL,NULL,'EXITO',NULL,'TRIGGER','2026-07-26 18:58:49'),(1474,1,'2026-07-26 18:58:49','LOGIN','Inicio de sesión exitoso','AUTENTICACIÓN',NULL,NULL,'127.0.0.1','Sistema','EXITO',NULL,'SISTEMA_WEB','2026-07-26 18:58:49'),(1475,1,'2026-07-26 19:11:34','ACCESO_CITAS','Acceso a la vista de citas','CITAS',NULL,'TBL_CITAS','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','EXITO',NULL,'SISTEMA_WEB','2026-07-26 19:11:34'),(1476,31,'2026-07-26 19:22:32','ACTUALIZACION_USUARIO','Usuario actualizado: Marpon - Cambios: Actualización general del usuario','USUARIOS',31,'TBL_MS_USUARIO',NULL,NULL,'EXITO',NULL,'TRIGGER','2026-07-26 19:22:32'),(1477,31,'2026-07-26 19:22:32','LOGIN','Inicio de sesión exitoso','AUTENTICACIÓN',NULL,NULL,'127.0.0.1','Sistema','EXITO',NULL,'SISTEMA_WEB','2026-07-26 19:22:32'),(1478,NULL,'2026-07-26 19:23:09','ACTUALIZACION_USUARIO','Usuario actualizado: ADMIN - Cambios: Actualización general del usuario','USUARIOS',1,'TBL_MS_USUARIO',NULL,NULL,'EXITO',NULL,'TRIGGER','2026-07-26 19:23:09'),(1479,1,'2026-07-26 19:23:09','LOGIN','Inicio de sesión exitoso','AUTENTICACIÓN',NULL,NULL,'127.0.0.1','Sistema','EXITO',NULL,'SISTEMA_WEB','2026-07-26 19:23:09'),(1480,1,'2026-07-26 19:23:13','ACCESO_PRECLINICA','Acceso a la vista de preclínica','PRECLINICA',NULL,'TBL_PRECLINICA','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','EXITO',NULL,'SISTEMA_WEB','2026-07-26 19:23:13'),(1481,NULL,'2026-07-26 19:37:49','ACTUALIZACION_USUARIO','Usuario actualizado: ADMIN - Cambios: Actualización general del usuario','USUARIOS',1,'TBL_MS_USUARIO',NULL,NULL,'EXITO',NULL,'TRIGGER','2026-07-26 19:37:49'),(1482,1,'2026-07-26 19:37:49','LOGIN','Inicio de sesión exitoso','AUTENTICACIÓN',NULL,NULL,'127.0.0.1','Sistema','EXITO',NULL,'SISTEMA_WEB','2026-07-26 19:37:49'),(1483,1,'2026-07-26 19:57:35','ACCESO_CITAS','Acceso a la vista de citas','CITAS',NULL,'TBL_CITAS','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','EXITO',NULL,'SISTEMA_WEB','2026-07-26 19:57:35'),(1484,1,'2026-07-26 21:29:11','ACCESO_CITAS','Acceso a la vista de citas','CITAS',NULL,'TBL_CITAS','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','EXITO',NULL,'SISTEMA_WEB','2026-07-26 21:29:11'),(1485,NULL,'2026-07-26 21:29:14','ACTUALIZACION_USUARIO','Usuario actualizado: ADMIN - Cambios: Actualización general del usuario','USUARIOS',1,'TBL_MS_USUARIO',NULL,NULL,'EXITO',NULL,'TRIGGER','2026-07-26 21:29:14'),(1486,1,'2026-07-26 21:29:14','LOGIN','Inicio de sesión exitoso','AUTENTICACIÓN',NULL,NULL,'127.0.0.1','Sistema','EXITO',NULL,'SISTEMA_WEB','2026-07-26 21:29:14'),(1487,1,'2026-07-26 21:40:33','ACCESO_CITAS','Acceso a la vista de citas','CITAS',NULL,'TBL_CITAS','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','EXITO',NULL,'SISTEMA_WEB','2026-07-26 21:40:33'),(1488,NULL,'2026-07-26 21:43:00','ACTUALIZACION_USUARIO','Usuario actualizado: ADMIN - Cambios: Actualización general del usuario','USUARIOS',1,'TBL_MS_USUARIO',NULL,NULL,'EXITO',NULL,'TRIGGER','2026-07-26 21:43:00'),(1489,1,'2026-07-26 21:43:00','LOGIN','Inicio de sesión exitoso','AUTENTICACIÓN',NULL,NULL,'127.0.0.1','Sistema','EXITO',NULL,'SISTEMA_WEB','2026-07-26 21:43:00');
/*!40000 ALTER TABLE `tbl_ms_bitacora` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tbl_ms_hist_contraseña`
--

DROP TABLE IF EXISTS `tbl_ms_hist_contraseña`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tbl_ms_hist_contraseña` (
  `ID_HIST` int NOT NULL AUTO_INCREMENT,
  `ID_USUARIO` int NOT NULL,
  `CONTRASENA` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `FECHA_CREACION` datetime DEFAULT CURRENT_TIMESTAMP,
  `USUARIO_CREACION` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `FECHA_MODIFICACION` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `USUARIO_MODIFICACION` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`ID_HIST`),
  KEY `idx_hist_usuario` (`ID_USUARIO`),
  CONSTRAINT `tbl_ms_hist_contraseña_ibfk_1` FOREIGN KEY (`ID_USUARIO`) REFERENCES `tbl_ms_usuario` (`ID_USUARIO`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tbl_ms_hist_contraseña`
--

LOCK TABLES `tbl_ms_hist_contraseña` WRITE;
/*!40000 ALTER TABLE `tbl_ms_hist_contraseña` DISABLE KEYS */;
/*!40000 ALTER TABLE `tbl_ms_hist_contraseña` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tbl_ms_parametros`
--

DROP TABLE IF EXISTS `tbl_ms_parametros`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tbl_ms_parametros` (
  `ID_PARAMETRO` int NOT NULL AUTO_INCREMENT,
  `PARAMETRO` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `VALOR` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `DESCRIPCION` varchar(500) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `FECHA_CREACION` datetime DEFAULT CURRENT_TIMESTAMP,
  `USUARIO_CREACION` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `FECHA_MODIFICACION` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `USUARIO_MODIFICACION` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`ID_PARAMETRO`),
  UNIQUE KEY `PARAMETRO` (`PARAMETRO`)
) ENGINE=InnoDB AUTO_INCREMENT=19 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tbl_ms_parametros`
--

LOCK TABLES `tbl_ms_parametros` WRITE;
/*!40000 ALTER TABLE `tbl_ms_parametros` DISABLE KEYS */;
INSERT INTO `tbl_ms_parametros` VALUES (1,'ADMIN_INTENTOS_INVALIDOS','3','NÚMERO MÁXIMO DE INTENTOS DE LOGIN FALLIDOS PERMITIDOS','2025-11-26 23:37:20','SISTEMA','2025-11-26 23:37:20',NULL),(2,'ADMIN_PREGUNTAS','3','NÚMERO DE PREGUNTAS DE SEGURIDAD REQUERIDAS','2025-11-26 23:37:20','SISTEMA','2025-11-26 23:37:20',NULL),(3,'ADMIN_CORREO','correo@dominio.com','CORREO ELECTRÓNICO PARA ENVÍO DE NOTIFICACIONES','2025-11-26 23:37:20','SISTEMA','2025-11-26 23:37:20',NULL),(4,'ADMIN_CPUERTO','9999','PUERTO PARA CONFIGURACIÓN DEL SERVIDOR','2025-11-26 23:37:20','SISTEMA','2025-11-26 23:37:20',NULL),(5,'ADMIN_CUSER','USUARIO','USUARIO PARA CONFIGURACIÓN DEL SERVIDOR','2025-11-26 23:37:20','SISTEMA','2025-11-26 23:37:20',NULL),(6,'ADMIN_CPASS','PASSWORD','CONTRASEÑA PARA CONFIGURACIÓN DEL SERVIDOR','2025-11-26 23:37:20','SISTEMA','2025-11-26 23:37:20',NULL),(7,'ADMIN_VIGENCIA','30','DÍAS DE VIGENCIA DE LA CONTRASEÑA','2025-11-26 23:37:20','SISTEMA','2025-11-26 23:37:20',NULL),(8,'ADMIN_DIAS_VIGENCIA','360','DÍAS DE VIGENCIA DE LA CUENTA DE USUARIO','2025-11-26 23:37:20','SISTEMA','2025-11-26 23:37:20',NULL),(9,'IMPUESTO','15','PORCENTAJE DE IMPUESTO APLICABLE','2025-11-26 23:37:20','SISTEMA','2025-11-26 23:37:20',NULL),(10,'SYS_NOMBRE','SISTEMA ROCA MAYA','NOMBRE DEL SISTEMA','2025-11-26 23:37:20','SISTEMA','2025-11-26 23:37:20',NULL),(11,'MIN_CONTRASEÑA','8','LONGITUD MÍNIMA DE LA CONTRASEÑA','2025-11-26 23:37:20','SISTEMA','2025-11-26 23:37:20',NULL),(12,'MAX_CONTRASEÑA','15','LONGITUD MÁXIMA DE LA CONTRASEÑA','2025-11-26 23:37:20','SISTEMA','2025-11-26 23:37:20',NULL),(13,'BITACORA_RETENCION_DIAS','365','DÍAS DE RETENCIÓN DE REGISTROS EN BITÁCORA','2025-11-26 23:37:20','SISTEMA','2025-11-26 23:37:20',NULL),(14,'BITACORA_LOG_ERRORS','SI','REGISTRAR ERRORES EN BITÁCORA (SI/NO)','2025-11-26 23:37:20','SISTEMA','2025-11-26 23:37:20',NULL),(15,'BITACORA_LOG_LOGINS','SI','REGISTRAR INICIOS DE SESIÓN EN BITÁCORA','2025-11-26 23:37:20','SISTEMA','2025-11-26 23:37:20',NULL),(16,'2FA_MAX_INTENTOS','3','MÁXIMO DE INTENTOS FALLIDOS DE CÓDIGO 2FA','2025-11-26 23:37:20','SISTEMA','2025-11-26 23:37:20',NULL),(17,'2FA_TIEMPO_BLOQUEO_MIN','30','MINUTOS DE BLOQUEO POR INTENTOS FALLIDOS 2FA','2025-11-26 23:37:20','SISTEMA','2025-11-26 23:37:20',NULL),(18,'2FA_OBLIGATORIO_ADMIN','SI','2FA OBLIGATORIO PARA USUARIOS ADMINISTRADORES','2025-11-26 23:37:20','SISTEMA','2025-11-26 23:37:20',NULL);
/*!40000 ALTER TABLE `tbl_ms_parametros` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_AUTO_VALUE_ON_ZERO' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `TR_AUDITORIA_PARAMETROS_UPDATE` AFTER UPDATE ON `tbl_ms_parametros` FOR EACH ROW BEGIN
    DECLARE v_id_usuario_modificador INT;
    
    IF OLD.VALOR != NEW.VALOR THEN
        -- Buscar ID del usuario modificador
        SELECT COALESCE(ID_USUARIO, 1) INTO v_id_usuario_modificador 
        FROM TBL_MS_USUARIO 
        WHERE USUARIO = COALESCE(NEW.USUARIO_MODIFICACION, 'SISTEMA')
        LIMIT 1;
        
        CALL SP_REGISTRAR_BITACORA(
            v_id_usuario_modificador,
            'ACTUALIZACION_PARAMETRO',
            CONCAT('Parámetro actualizado: ', NEW.PARAMETRO, ' - Valor: ', OLD.VALOR, ' → ', NEW.VALOR),
            'CONFIGURACION',
            NEW.ID_PARAMETRO,
            'TBL_MS_PARAMETROS',
            NULL, NULL, 'EXITO', NULL,
            'TRIGGER'
        );
    END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `tbl_ms_roles`
--

DROP TABLE IF EXISTS `tbl_ms_roles`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tbl_ms_roles` (
  `ID_ROL` int NOT NULL AUTO_INCREMENT,
  `ROL` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `DESCRIPCION` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `ESTADO` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT 'ACTIVO',
  `FECHA_CREACION` datetime DEFAULT CURRENT_TIMESTAMP,
  `USUARIO_CREACION` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `FECHA_MODIFICACION` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `USUARIO_MODIFICACION` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`ID_ROL`),
  UNIQUE KEY `ROL` (`ROL`)
) ENGINE=InnoDB AUTO_INCREMENT=54 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tbl_ms_roles`
--

LOCK TABLES `tbl_ms_roles` WRITE;
/*!40000 ALTER TABLE `tbl_ms_roles` DISABLE KEYS */;
INSERT INTO `tbl_ms_roles` VALUES (1,'ADMINISTRADOR','USUARIO CON ACCESO COMPLETO AL SISTEMA','ACTIVO','2025-11-26 23:37:20','SISTEMA','2025-11-26 23:37:20',NULL),(2,'DOCTOR','MÉDICO CON PERMISOS PARA CONSULTAS Y RECETAS','ACTIVO','2025-11-26 23:37:20','SISTEMA','2025-11-26 23:37:20',NULL),(3,'ENFERMERA','PERSONAL DE ENFERMERÍA PARA PRECLÍNICA','ACTIVO','2025-11-26 23:37:20','SISTEMA','2025-11-26 23:37:20',NULL),(4,'RECEPCIONISTA','PERSONAL DE RECEPCIÓN Y CITAS','ACTIVO','2025-11-26 23:37:20','SISTEMA','2025-11-26 23:37:20',NULL),(5,'PACIENTE','USUARIO PACIENTE DEL SISTEMA','ACTIVO','2025-11-26 23:37:20','SISTEMA','2025-11-26 23:37:20',NULL),(48,'MANTENIMIENTO','Usuario autorizado al mantenimiento','ACTIVO','2026-07-23 18:41:19','ADMIN','2026-07-23 18:41:19',NULL),(52,'EVALUADOR','Encargardo de evaluar','ACTIVO','2026-07-23 19:16:01','ADMIN','2026-07-23 19:16:01',NULL),(53,'DISEÑADOR','Ve el diseño de la pagina','ACTIVO','2026-07-26 18:18:10','ADMIN','2026-07-26 18:18:10',NULL);
/*!40000 ALTER TABLE `tbl_ms_roles` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_AUTO_VALUE_ON_ZERO' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `TR_AUDITORIA_ROLES_INSERT` AFTER INSERT ON `tbl_ms_roles` FOR EACH ROW BEGIN
    DECLARE v_id_usuario_creador INT;
    
    -- Buscar ID del usuario creador
    SELECT COALESCE(ID_USUARIO, 1) INTO v_id_usuario_creador 
    FROM TBL_MS_USUARIO 
    WHERE USUARIO = COALESCE(NEW.USUARIO_CREACION, 'SISTEMA')
    LIMIT 1;
    
    CALL SP_REGISTRAR_BITACORA(
        v_id_usuario_creador,
        'CREACION_ROL',
        CONCAT('Nuevo rol creado: ', NEW.ROL),
        'ROLES',
        NEW.ID_ROL,
        'TBL_MS_ROLES',
        NULL, NULL, 'EXITO', NULL,
        'TRIGGER'
    );
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `tbl_ms_usuario`
--

DROP TABLE IF EXISTS `tbl_ms_usuario`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tbl_ms_usuario` (
  `ID_USUARIO` int NOT NULL AUTO_INCREMENT,
  `USUARIO` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `NOMBRE_USUARIO` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `ESTADO` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'NUEVO',
  `CONTRASENA` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `ID_ROL` int NOT NULL,
  `FECHA_ULTIMA_CONEXION` datetime DEFAULT NULL,
  `FECHA_VENCIMIENTO` date DEFAULT NULL,
  `CORREO_ELECTRONICO` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `INTENTOS_FALLIDOS` int DEFAULT '0',
  `GOOGLE_ID` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `TWO_FACTOR_ENABLED` tinyint(1) DEFAULT '0',
  `TWO_FACTOR_SECRET` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `SECRET_2FA` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `ACTIVO_2FA` tinyint(1) NOT NULL DEFAULT '0',
  `FECHA_ACTIVACION_2FA` datetime DEFAULT NULL,
  `ULTIMO_CODIGO_2FA` varchar(10) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `INTENTOS_2FA_FALLIDOS` int DEFAULT '0',
  `BLOQUEO_2FA_HASTA` datetime DEFAULT NULL,
  `FECHA_CREACION` datetime DEFAULT CURRENT_TIMESTAMP,
  `USUARIO_CREACION` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `FECHA_MODIFICACION` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `USUARIO_MODIFICACION` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `CODIGO_RECUPERACION` int DEFAULT NULL,
  `EXPIRA_CODIGO` datetime DEFAULT NULL,
  PRIMARY KEY (`ID_USUARIO`),
  UNIQUE KEY `USUARIO` (`USUARIO`),
  UNIQUE KEY `GOOGLE_ID` (`GOOGLE_ID`),
  KEY `ID_ROL` (`ID_ROL`),
  KEY `idx_usuario_estado` (`ESTADO`),
  KEY `idx_usuario_fecha_vencimiento` (`FECHA_VENCIMIENTO`),
  KEY `idx_usuario_2fa` (`ACTIVO_2FA`),
  CONSTRAINT `tbl_ms_usuario_ibfk_1` FOREIGN KEY (`ID_ROL`) REFERENCES `tbl_ms_roles` (`ID_ROL`),
  CONSTRAINT `tbl_ms_usuario_chk_1` CHECK ((`ESTADO` in (_utf8mb4'ACTIVO',_utf8mb4'INACTIVO',_utf8mb4'BLOQUEADO',_utf8mb4'NUEVO')))
) ENGINE=InnoDB AUTO_INCREMENT=38 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tbl_ms_usuario`
--

LOCK TABLES `tbl_ms_usuario` WRITE;
/*!40000 ALTER TABLE `tbl_ms_usuario` DISABLE KEYS */;
INSERT INTO `tbl_ms_usuario` VALUES (1,'ADMIN','ADMINISTRADOR DEL SISTEMA','ACTIVO','$2b$10$KOIds/jUOwiHUMv0gVqFC.bRHcozW7ON1sbVNo0ldDNUFCfAdNyqq',1,'2026-07-26 21:43:00','2025-12-26','admin@rocamaya.com',0,NULL,0,NULL,NULL,1,NULL,NULL,0,NULL,'2025-11-26 23:37:20','SISTEMA','2026-07-26 21:43:00',NULL,NULL,NULL),(2,'DR.Denis','DENIS SANDOVAL','ACTIVO','Temp123!',2,NULL,'2025-12-26','dr.garcia@rocamaya.com',0,NULL,0,NULL,NULL,0,NULL,NULL,0,NULL,'2025-11-26 23:37:20','ADMIN','2025-11-28 14:47:16',NULL,NULL,NULL),(3,'ENF.ROSA','LIC. ROSA MARÍA HERNÁNDEZ','ACTIVO','Temp123!',3,NULL,'2025-12-26','enf.rosa@rocamaya.com',0,NULL,0,NULL,NULL,0,NULL,NULL,0,NULL,'2025-11-26 23:37:20','ADMIN','2025-11-26 23:37:20',NULL,NULL,NULL),(4,'RECEP.ANA','ANA LUCÍA GÓMEZ','ACTIVO','Temp123!',4,NULL,'2025-12-26','recepcion@rocamaya.com',0,NULL,0,NULL,NULL,0,NULL,NULL,0,NULL,'2025-11-26 23:37:20','ADMIN','2025-11-26 23:37:20',NULL,NULL,NULL),(5,'administrador','ADMINISTRADOR DEL SISTEMA','ACTIVO','$2b$10$2lGf2VHi/xXxoXtmFE0ACeU17ztJaApQoH25NSIehKC5BQpRaL6li',1,NULL,NULL,'eduar64.weebly.com@gmail.com',0,NULL,0,NULL,NULL,0,NULL,NULL,0,NULL,'2025-11-26 23:39:16',NULL,'2025-11-28 20:02:04',NULL,NULL,NULL),(6,'DR Victor Martinez','Victor Martinez Alvarado','ACTIVO','$2b$10$WCGbZMe/FEBzJ6GE1w684exdbuz8xk5cc8DVhadlzGHjlJ9kteobq',2,NULL,NULL,'dr.victor.martinez@gmail.com',0,NULL,0,NULL,NULL,0,NULL,NULL,0,NULL,'2025-11-28 15:08:14',NULL,'2025-11-28 15:17:20',NULL,NULL,NULL),(7,'DrFrancisco Amaya','Francisco Amaya','ACTIVO','$2b$10$U0yWp6hUfkAJB8qdfocgeepVsR1I01fUVWV4OLVl96Yg4ecpTEnjq',2,NULL,NULL,'dr.francisco.amaya@gmail.com',0,NULL,0,NULL,NULL,0,NULL,NULL,0,NULL,'2025-11-28 15:09:46',NULL,'2025-11-28 15:17:11',NULL,NULL,NULL),(8,'DRMoisésHenriquez','Moisés Henriquez','ACTIVO','$2b$10$5iZedLjMtuUBzBO9CnI5v.eR1xnR7nz7jS3egD2y/8yY.OGVd8qYi',2,NULL,NULL,'dr.moises.henriquez@gmail.com',0,NULL,0,NULL,NULL,0,NULL,NULL,0,NULL,'2025-11-28 15:12:01',NULL,'2026-07-17 20:29:17','SISTEMA',NULL,NULL),(31,'Marpon','Marlon Enrique Martinez Ponce','ACTIVO','$2b$10$piKCOqkMcRwnpL0R8yoGseron0Zzn9PNqGM.lhYGMFt3sfUpOe.ny',2,'2026-07-26 19:22:32',NULL,'marlonmponce2002@gmail.com',0,NULL,0,NULL,NULL,0,NULL,NULL,0,NULL,'2026-07-18 21:06:46',NULL,'2026-07-26 19:22:32','Marpon',NULL,NULL),(37,'Suzane22','SUZANE DENNISE MARTINEZ PONCE','ACTIVO','$2b$10$AsAx9S8C1DMMpOuB7y/YbeyPPIrLrW2Kf40zARHHVnF9JvInqLKce',53,'2026-07-26 18:52:31',NULL,'suzanemponce27@gmail.com',0,NULL,0,NULL,NULL,0,NULL,NULL,0,NULL,'2026-07-26 18:20:19',NULL,'2026-07-26 18:52:31',NULL,NULL,NULL);
/*!40000 ALTER TABLE `tbl_ms_usuario` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_AUTO_VALUE_ON_ZERO' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `TR_AUDITORIA_USUARIOS_INSERT` AFTER INSERT ON `tbl_ms_usuario` FOR EACH ROW BEGIN
    DECLARE v_id_usuario_creador INT;
    
    -- Buscar ID del usuario creador
    SELECT COALESCE(ID_USUARIO, 1) INTO v_id_usuario_creador 
    FROM TBL_MS_USUARIO 
    WHERE USUARIO = COALESCE(NEW.USUARIO_CREACION, 'SISTEMA')
    LIMIT 1;
    
    CALL SP_REGISTRAR_BITACORA(
        v_id_usuario_creador,
        'CREACION_USUARIO',
        CONCAT('Nuevo usuario creado: ', NEW.USUARIO, ' - ', NEW.NOMBRE_USUARIO),
        'USUARIOS',
        NEW.ID_USUARIO,
        'TBL_MS_USUARIO',
        NULL, NULL, 'EXITO', NULL,
        'TRIGGER'
    );
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_AUTO_VALUE_ON_ZERO' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `TR_AUDITORIA_2FA_UPDATE` AFTER UPDATE ON `tbl_ms_usuario` FOR EACH ROW BEGIN
    IF OLD.ACTIVO_2FA != NEW.ACTIVO_2FA THEN
        IF NEW.ACTIVO_2FA = 1 THEN
            CALL SP_REGISTRAR_BITACORA(
                NEW.ID_USUARIO,
                'ACTIVACION_2FA',
                'Usuario activó autenticación de dos factores',
                'SEGURIDAD',
                NEW.ID_USUARIO,
                'TBL_MS_USUARIO',
                NULL, NULL, 'EXITO', NULL,
                'TRIGGER'
            );
        ELSE
            CALL SP_REGISTRAR_BITACORA(
                NEW.ID_USUARIO,
                'DESACTIVACION_2FA',
                'Usuario desactivó autenticación de dos factores',
                'SEGURIDAD',
                NEW.ID_USUARIO,
                'TBL_MS_USUARIO',
                NULL, NULL, 'EXITO', NULL,
                'TRIGGER'
            );
        END IF;
    END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_AUTO_VALUE_ON_ZERO' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `TR_AUDITORIA_USUARIOS_UPDATE` AFTER UPDATE ON `tbl_ms_usuario` FOR EACH ROW BEGIN
    DECLARE v_cambios TEXT DEFAULT '';
    DECLARE v_id_usuario_modificador INT;
    
    -- Buscar ID del usuario modificador
    SELECT COALESCE(ID_USUARIO, 1) INTO v_id_usuario_modificador 
    FROM TBL_MS_USUARIO 
    WHERE USUARIO = COALESCE(NEW.USUARIO_MODIFICACION, 'SISTEMA')
    LIMIT 1;
    
    -- Detectar cambios específicos
    IF OLD.ESTADO != NEW.ESTADO THEN
        SET v_cambios = CONCAT(v_cambios, 'Estado: ', OLD.ESTADO, ' → ', NEW.ESTADO, '; ');
    END IF;
    
    IF OLD.INTENTOS_FALLIDOS != NEW.INTENTOS_FALLIDOS THEN
        SET v_cambios = CONCAT(v_cambios, 'Intentos: ', OLD.INTENTOS_FALLIDOS, ' → ', NEW.INTENTOS_FALLIDOS, '; ');
    END IF;
    
    IF OLD.ACTIVO_2FA != NEW.ACTIVO_2FA THEN
        SET v_cambios = CONCAT(v_cambios, '2FA: ', OLD.ACTIVO_2FA, ' → ', NEW.ACTIVO_2FA, '; ');
    END IF;
    
    IF v_cambios = '' THEN
        SET v_cambios = 'Actualización general del usuario';
    END IF;
    
    CALL SP_REGISTRAR_BITACORA(
        v_id_usuario_modificador,
        'ACTUALIZACION_USUARIO',
        CONCAT('Usuario actualizado: ', NEW.USUARIO, ' - Cambios: ', v_cambios),
        'USUARIOS',
        NEW.ID_USUARIO,
        'TBL_MS_USUARIO',
        NULL, NULL, 'EXITO', NULL,
        'TRIGGER'
    );
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `tbl_objetos`
--

DROP TABLE IF EXISTS `tbl_objetos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tbl_objetos` (
  `ID_OBJETO` int NOT NULL AUTO_INCREMENT,
  `OBJETO` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `DESCRIPCION` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `TIPO_OBJETO` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `FECHA_CREACION` datetime DEFAULT CURRENT_TIMESTAMP,
  `USUARIO_CREACION` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `FECHA_MODIFICACION` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `USUARIO_MODIFICACION` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`ID_OBJETO`),
  UNIQUE KEY `OBJETO` (`OBJETO`)
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tbl_objetos`
--

LOCK TABLES `tbl_objetos` WRITE;
/*!40000 ALTER TABLE `tbl_objetos` DISABLE KEYS */;
INSERT INTO `tbl_objetos` VALUES (1,'Citas médicas','Gestión de citas médicas','Servicio','2026-07-26 17:46:00','SISTEMA','2026-07-26 17:46:00',NULL),(2,'Consultas Médicas','Gestión de consultas médicas','Servicio','2026-07-26 17:46:00','SISTEMA','2026-07-26 17:46:00',NULL),(3,'Preclínica','Gestión de preclínica','Servicio','2026-07-26 17:46:00','SISTEMA','2026-07-26 17:46:00',NULL),(4,'Especialidades Médicas','Gestión de especialidades','Servicio','2026-07-26 17:46:00','SISTEMA','2026-07-26 17:46:00',NULL),(5,'Pacientes','Gestión de pacientes','Administración','2026-07-26 17:46:00','SISTEMA','2026-07-26 17:46:00',NULL),(6,'Historial médico','Gestión de historial médico','Administración','2026-07-26 17:46:00','SISTEMA','2026-07-26 17:46:00',NULL),(7,'Bitácora','Gestión de bitácora','Seguridad','2026-07-26 17:46:00','SISTEMA','2026-07-26 17:46:00',NULL),(8,'Usuarios','Gestión de usuarios','Seguridad','2026-07-26 17:46:00','SISTEMA','2026-07-26 17:46:00',NULL),(9,'Respaldo de Base de Datos','Descargar respaldo de la base de datos','Seguridad','2026-07-26 17:46:00','SISTEMA','2026-07-26 17:46:00',NULL),(10,'Restaurar Base de Datos','Restaurar base de datos desde archivo .sql','Seguridad','2026-07-26 17:46:00','SISTEMA','2026-07-26 17:46:00',NULL),(11,'Parámetros de Seguridad','Configuración de parámetros de seguridad','Seguridad','2026-07-26 17:46:00','SISTEMA','2026-07-26 17:46:00',NULL),(12,'Farmacia / Inventario','Gestión de inventario de medicamentos','Farmacia','2026-07-26 17:46:00','SISTEMA','2026-07-26 17:46:00',NULL);
/*!40000 ALTER TABLE `tbl_objetos` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tbl_paciente`
--

DROP TABLE IF EXISTS `tbl_paciente`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tbl_paciente` (
  `ID_PACIENTE` int NOT NULL AUTO_INCREMENT,
  `NOMBRES` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `APELLIDOS` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `FECHA_NACIMIENTO` date DEFAULT NULL,
  `GENERO` enum('MASCULINO','FEMENINO','OTRO','PREFIERO_NO_DECIR') COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `DIRECCION` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `TELEFONO` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `CORREO_ELECTRONICO` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `TIPO_DOCUMENTO_IDENTIDAD` enum('DNI','PASAPORTE','LICENCIA','OTRO') COLLATE utf8mb4_unicode_ci DEFAULT 'DNI',
  `NUMERO_DOCUMENTO_IDENTIDAD` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `RTN_PACIENTE` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `ESTADO_CIVIL` enum('SOLTERO','CASADO','DIVORCIADO','VIUDO','UNION_LIBRE') COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `OCUPACION` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `NOMBRE_CONTACTO_EMERGENCIA` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `TELEFONO_CONTACTO_EMERGENCIA` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `PARENTESCO_CONTACTO_EMERGENCIA` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `ESTADO` enum('ACTIVO','INACTIVO','BLOQUEADO') COLLATE utf8mb4_unicode_ci DEFAULT 'ACTIVO',
  `FECHA_REGISTRO` datetime DEFAULT CURRENT_TIMESTAMP,
  `ID_USUARIO_REGISTRO` int DEFAULT NULL,
  `FECHA_ACTUALIZACION` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `USUARIO_CREACION` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `USUARIO_MODIFICACION` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`ID_PACIENTE`),
  UNIQUE KEY `NUMERO_DOCUMENTO_IDENTIDAD` (`NUMERO_DOCUMENTO_IDENTIDAD`),
  KEY `ID_USUARIO_REGISTRO` (`ID_USUARIO_REGISTRO`),
  KEY `idx_paciente_documento` (`NUMERO_DOCUMENTO_IDENTIDAD`),
  KEY `idx_paciente_nombres` (`NOMBRES`,`APELLIDOS`),
  KEY `idx_paciente_estado` (`ESTADO`),
  CONSTRAINT `tbl_paciente_ibfk_1` FOREIGN KEY (`ID_USUARIO_REGISTRO`) REFERENCES `tbl_ms_usuario` (`ID_USUARIO`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tbl_paciente`
--

LOCK TABLES `tbl_paciente` WRITE;
/*!40000 ALTER TABLE `tbl_paciente` DISABLE KEYS */;
INSERT INTO `tbl_paciente` VALUES (3,'Marlon Enrique','Martinez Ponce','2002-07-22','MASCULINO','scvdsfbrwgefas','50422345678','marlonmponce2002@gmail.com','DNI','0801198518414',NULL,'DIVORCIADO',NULL,NULL,NULL,NULL,'ACTIVO','2026-07-15 18:45:25',NULL,'2026-07-17 17:16:51','ADMIN','ADMIN'),(5,'MARIA ELENA','GARCIA MARTINEZ','2002-07-22','FEMENINO','ffbgtgredertr4g34r','98975444','e09800837@gmail.com','DNI','0801200214466',NULL,'DIVORCIADO',NULL,NULL,NULL,NULL,'ACTIVO','2026-07-19 17:45:54',NULL,'2026-07-19 17:45:54','ADMIN',NULL),(6,'SDAFSDBFDSG','FDNGHFHDH','2003-10-15','MASCULINO','FDNHWEGHH','98776655','e09800837@gmail.com','DNI','0801445566677',NULL,'SOLTERO',NULL,NULL,NULL,NULL,'ACTIVO','2026-07-26 16:10:09',NULL,'2026-07-26 18:42:47','ADMIN','ADMIN');
/*!40000 ALTER TABLE `tbl_paciente` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_AUTO_VALUE_ON_ZERO' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `TR_AUDITORIA_PACIENTES_INSERT` AFTER INSERT ON `tbl_paciente` FOR EACH ROW BEGIN
    CALL SP_REGISTRAR_BITACORA(
        COALESCE(NEW.ID_USUARIO_REGISTRO, 1),
        'CREACION_PACIENTE',
        CONCAT('Nuevo paciente creado: ', NEW.NOMBRES, ' ', NEW.APELLIDOS, ' (', NEW.NUMERO_DOCUMENTO_IDENTIDAD, ')'),
        'PACIENTES',
        NEW.ID_PACIENTE,
        'TBL_PACIENTE',
        NULL, NULL, 'EXITO', NULL,
        'TRIGGER'
    );
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_AUTO_VALUE_ON_ZERO' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `TR_AUDITORIA_PACIENTES_UPDATE` AFTER UPDATE ON `tbl_paciente` FOR EACH ROW BEGIN
    CALL SP_REGISTRAR_BITACORA(
        COALESCE(NEW.ID_USUARIO_REGISTRO, 1),
        'ACTUALIZACION_PACIENTE',
        CONCAT('Paciente actualizado: ', NEW.NOMBRES, ' ', NEW.APELLIDOS),
        'PACIENTES',
        NEW.ID_PACIENTE,
        'TBL_PACIENTE',
        NULL, NULL, 'EXITO', NULL,
        'TRIGGER'
    );
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `tbl_permisos`
--

DROP TABLE IF EXISTS `tbl_permisos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tbl_permisos` (
  `ID_PERMISO` int NOT NULL AUTO_INCREMENT,
  `ID_ROL` int NOT NULL,
  `ID_OBJETO` int NOT NULL,
  `PERMISO_INSERCION` tinyint(1) DEFAULT '0',
  `PERMISO_ELIMINACION` tinyint(1) DEFAULT '0',
  `PERMISO_ACTUALIZACION` tinyint(1) DEFAULT '0',
  `PERMISO_CONSULTA` tinyint(1) DEFAULT '0',
  `FECHA_CREACION` datetime DEFAULT CURRENT_TIMESTAMP,
  `USUARIO_CREACION` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `FECHA_MODIFICACION` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `USUARIO_MODIFICACION` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`ID_PERMISO`),
  UNIQUE KEY `unique_rol_objeto` (`ID_ROL`,`ID_OBJETO`),
  KEY `ID_OBJETO` (`ID_OBJETO`),
  CONSTRAINT `tbl_permisos_ibfk_1` FOREIGN KEY (`ID_ROL`) REFERENCES `tbl_ms_roles` (`ID_ROL`),
  CONSTRAINT `tbl_permisos_ibfk_2` FOREIGN KEY (`ID_OBJETO`) REFERENCES `tbl_objetos` (`ID_OBJETO`)
) ENGINE=InnoDB AUTO_INCREMENT=89 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tbl_permisos`
--

LOCK TABLES `tbl_permisos` WRITE;
/*!40000 ALTER TABLE `tbl_permisos` DISABLE KEYS */;
INSERT INTO `tbl_permisos` VALUES (16,1,7,1,1,1,1,'2026-07-26 17:53:36','SISTEMA','2026-07-26 17:53:36',NULL),(17,1,1,1,1,1,1,'2026-07-26 17:53:36','SISTEMA','2026-07-26 17:53:36',NULL),(18,1,2,1,1,1,1,'2026-07-26 17:53:36','SISTEMA','2026-07-26 17:53:36',NULL),(19,1,4,1,1,1,1,'2026-07-26 17:53:36','SISTEMA','2026-07-26 17:53:36',NULL),(20,1,12,1,1,1,1,'2026-07-26 17:53:36','SISTEMA','2026-07-26 17:53:36',NULL),(21,1,6,1,1,1,1,'2026-07-26 17:53:36','SISTEMA','2026-07-26 17:53:36',NULL),(22,1,5,1,1,1,1,'2026-07-26 17:53:36','SISTEMA','2026-07-26 17:53:36',NULL),(23,1,11,1,1,1,1,'2026-07-26 17:53:36','SISTEMA','2026-07-26 17:53:36',NULL),(24,1,3,1,1,1,1,'2026-07-26 17:53:36','SISTEMA','2026-07-26 17:53:36',NULL),(25,1,9,1,1,1,1,'2026-07-26 17:53:36','SISTEMA','2026-07-26 17:53:36',NULL),(26,1,10,1,1,1,1,'2026-07-26 17:53:36','SISTEMA','2026-07-26 17:53:36',NULL),(27,1,8,1,1,1,1,'2026-07-26 17:53:36','SISTEMA','2026-07-26 17:53:36',NULL),(31,2,2,1,0,1,1,'2026-07-26 17:53:36','SISTEMA','2026-07-26 17:53:36',NULL),(32,2,6,1,0,1,1,'2026-07-26 17:53:36','SISTEMA','2026-07-26 17:53:36',NULL),(34,3,3,1,0,1,1,'2026-07-26 17:53:36','SISTEMA','2026-07-26 17:53:36',NULL),(35,3,5,1,0,1,1,'2026-07-26 17:53:36','SISTEMA','2026-07-26 17:53:36',NULL),(37,4,1,1,0,1,1,'2026-07-26 17:53:36','SISTEMA','2026-07-26 17:53:36',NULL),(38,4,5,1,0,1,1,'2026-07-26 17:53:36','SISTEMA','2026-07-26 17:53:36',NULL),(77,53,1,0,0,0,0,'2026-07-26 18:51:13','ADMIN','2026-07-26 18:51:13',NULL),(78,53,2,0,0,0,0,'2026-07-26 18:51:13','ADMIN','2026-07-26 18:51:13',NULL),(79,53,3,0,0,0,1,'2026-07-26 18:51:13','ADMIN','2026-07-26 18:51:13',NULL),(80,53,4,0,0,0,1,'2026-07-26 18:51:13','ADMIN','2026-07-26 18:51:13',NULL),(81,53,5,0,0,0,1,'2026-07-26 18:51:13','ADMIN','2026-07-26 18:51:13',NULL),(82,53,6,0,0,0,1,'2026-07-26 18:51:13','ADMIN','2026-07-26 18:51:13',NULL),(83,53,7,0,0,0,0,'2026-07-26 18:51:13','ADMIN','2026-07-26 18:51:13',NULL),(84,53,8,0,0,0,0,'2026-07-26 18:51:13','ADMIN','2026-07-26 18:51:13',NULL),(85,53,9,0,0,0,0,'2026-07-26 18:51:13','ADMIN','2026-07-26 18:51:13',NULL),(86,53,10,0,0,0,0,'2026-07-26 18:51:13','ADMIN','2026-07-26 18:51:13',NULL),(87,53,11,0,0,0,0,'2026-07-26 18:51:13','ADMIN','2026-07-26 18:51:13',NULL),(88,53,12,0,0,0,0,'2026-07-26 18:51:13','ADMIN','2026-07-26 18:51:13',NULL);
/*!40000 ALTER TABLE `tbl_permisos` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tbl_preclinica`
--

DROP TABLE IF EXISTS `tbl_preclinica`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tbl_preclinica` (
  `ID_PRECLINICA` int NOT NULL AUTO_INCREMENT,
  `ID_CITA` int NOT NULL,
  `ID_USUARIO_ENFERMERIA` int NOT NULL,
  `FECHA_REGISTRO` datetime DEFAULT CURRENT_TIMESTAMP,
  `TEMPERATURA` decimal(4,2) DEFAULT NULL,
  `PRESION_SISTOLICA` int DEFAULT NULL,
  `PRESION_DIASTOLICA` int DEFAULT NULL,
  `FRECUENCIA_CARDIACA` int DEFAULT NULL,
  `FRECUENCIA_RESPIRATORIA` int DEFAULT NULL,
  `SATURACION_OXIGENO` decimal(5,2) DEFAULT NULL,
  `PESO` decimal(5,2) DEFAULT NULL,
  `TALLA` decimal(5,2) DEFAULT NULL,
  `IMC` decimal(4,2) GENERATED ALWAYS AS ((`PESO` / (`TALLA` * `TALLA`))) STORED,
  `GLUCOSA` decimal(5,2) DEFAULT NULL,
  `PERIMETRO_ABDOMINAL` decimal(5,2) DEFAULT NULL,
  `OBSERVACIONES` text COLLATE utf8mb4_unicode_ci,
  `ESTADO_GENERAL` enum('BUENO','REGULAR','MALO') COLLATE utf8mb4_unicode_ci DEFAULT 'BUENO',
  `SIGNOS_VITALES_JSON` json DEFAULT NULL,
  `USUARIO_CREACION` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `USUARIO_MODIFICACION` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`ID_PRECLINICA`),
  UNIQUE KEY `ID_CITA` (`ID_CITA`),
  KEY `ID_USUARIO_ENFERMERIA` (`ID_USUARIO_ENFERMERIA`),
  KEY `idx_preclinica_cita` (`ID_CITA`),
  CONSTRAINT `tbl_preclinica_ibfk_1` FOREIGN KEY (`ID_CITA`) REFERENCES `tbl_citas` (`ID_CITA`) ON DELETE CASCADE,
  CONSTRAINT `tbl_preclinica_ibfk_2` FOREIGN KEY (`ID_USUARIO_ENFERMERIA`) REFERENCES `tbl_ms_usuario` (`ID_USUARIO`)
) ENGINE=InnoDB AUTO_INCREMENT=28 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tbl_preclinica`
--

LOCK TABLES `tbl_preclinica` WRITE;
/*!40000 ALTER TABLE `tbl_preclinica` DISABLE KEYS */;
INSERT INTO `tbl_preclinica` (`ID_PRECLINICA`, `ID_CITA`, `ID_USUARIO_ENFERMERIA`, `FECHA_REGISTRO`, `TEMPERATURA`, `PRESION_SISTOLICA`, `PRESION_DIASTOLICA`, `FRECUENCIA_CARDIACA`, `FRECUENCIA_RESPIRATORIA`, `SATURACION_OXIGENO`, `PESO`, `TALLA`, `GLUCOSA`, `PERIMETRO_ABDOMINAL`, `OBSERVACIONES`, `ESTADO_GENERAL`, `SIGNOS_VITALES_JSON`, `USUARIO_CREACION`, `USUARIO_MODIFICACION`) VALUES (1,1,3,'2025-11-26 23:37:20',36.80,140,90,78,16,98.50,65.50,1.62,95.00,85.00,'PACIENTE EN BUEN ESTADO GENERAL. REFIERE CEFALEA LEVE. PRESIÓN ARTERIAL ELEVADA.','REGULAR','{\"temperatura\": 36.8, \"presion_arterial\": \"140/90\", \"saturacion_oxigeno\": 98.5, \"frecuencia_cardiaca\": 78}','ENF.ROSA','ENF.ROSA'),(2,2,1,'2025-11-27 00:52:15',67.00,45,45,55,45,43.00,34.00,2.00,67.00,76.00,NULL,'BUENO','{\"peso\": \"34\", \"talla\": \"2\", \"temperatura\": \"67\"}','SISTEMA',NULL),(3,3,1,'2025-11-27 00:54:55',40.00,56,76,78,56,67.00,87.00,1.80,67.00,76.00,NULL,'BUENO','{\"peso\": \"87\", \"talla\": \"1.80\", \"temperatura\": \"40\"}','SISTEMA',NULL),(4,4,1,'2025-11-27 01:11:12',36.00,57,56,56,67,45.00,3.00,1.80,76.00,66.00,NULL,'BUENO','{\"peso\": \"3\", \"talla\": \"1.80\", \"temperatura\": \"36\"}','SISTEMA',NULL),(5,5,1,'2025-11-27 01:19:42',36.00,78,56,79,56,56.00,2.00,1.80,56.00,76.00,NULL,'BUENO','{\"peso\": \"2\", \"talla\": \"1.80\", \"temperatura\": \"36\"}','SISTEMA',NULL),(6,6,1,'2025-11-27 01:22:51',36.00,78,56,45,56,56.00,3.00,1.80,45.00,67.00,NULL,'BUENO','{\"peso\": \"3\", \"talla\": \"1.80\", \"temperatura\": \"36\"}','SISTEMA',NULL),(7,7,1,'2025-11-27 01:25:27',36.00,76,45,45,45,67.00,2.00,1.80,56.00,56.00,NULL,'BUENO','{\"peso\": \"2\", \"talla\": \"1.80\", \"temperatura\": \"36\"}','SISTEMA',NULL),(8,8,1,'2025-11-27 01:29:09',36.00,56,56,46,78,56.00,3.00,1.80,67.00,56.00,NULL,'BUENO','{\"peso\": \"3\", \"talla\": \"1.80\", \"temperatura\": \"36\"}','SISTEMA',NULL),(9,9,1,'2025-11-27 01:44:53',36.00,45,45,57,45,45.00,4.00,1.50,45.00,56.00,NULL,'BUENO','{\"peso\": \"4\", \"talla\": \"1.5\", \"temperatura\": \"36\"}','SISTEMA',NULL),(10,10,1,'2025-11-27 02:04:36',36.00,45,34,45,45,45.00,3.00,1.80,45.00,45.00,NULL,'BUENO','{\"peso\": \"3\", \"talla\": \"1.80\", \"temperatura\": \"36\"}','SISTEMA',NULL),(11,11,1,'2025-11-27 02:46:51',35.00,89,56,76,45,56.00,34.00,2.00,56.00,56.00,NULL,'BUENO','{\"peso\": \"34\", \"talla\": \"2\", \"temperatura\": \"35\"}','SISTEMA',NULL),(12,12,1,'2025-11-27 12:34:39',35.00,78,45,45,45,56.00,2.00,1.80,56.00,56.00,NULL,'BUENO','{\"peso\": \"2\", \"talla\": \"1.80\", \"temperatura\": \"35\"}','SISTEMA',NULL),(13,13,1,'2025-11-27 14:11:26',35.00,86,45,56,56,56.00,3.00,1.80,45.00,76.00,NULL,'BUENO','{\"peso\": \"3\", \"talla\": \"1.80\", \"temperatura\": \"35\"}','SISTEMA',NULL),(14,14,1,'2025-11-27 14:17:50',35.00,67,56,56,56,67.00,3.00,1.80,56.00,56.00,NULL,'BUENO','{\"peso\": \"3\", \"talla\": \"1.80\", \"temperatura\": \"35\"}','SISTEMA',NULL),(15,15,1,'2025-11-27 14:22:34',36.00,56,67,45,45,63.00,3.00,1.80,56.00,67.00,NULL,'BUENO','{\"peso\": \"3\", \"talla\": \"1.80\", \"temperatura\": \"36\"}','SISTEMA',NULL),(16,16,1,'2025-11-27 14:28:46',35.00,45,67,45,56,45.00,67.00,1.80,67.00,67.00,NULL,'BUENO','{\"peso\": \"67\", \"talla\": \"1.80\", \"temperatura\": \"35\"}','SISTEMA',NULL),(17,17,1,'2025-11-27 14:36:50',36.00,56,56,45,56,67.00,3.00,1.80,67.00,56.00,NULL,'BUENO','{\"peso\": \"3\", \"talla\": \"1.80\", \"temperatura\": \"36\"}','SISTEMA',NULL),(18,18,1,'2025-11-27 15:41:22',36.00,56,56,65,34,56.00,3.00,1.80,45.00,56.00,NULL,'BUENO','{\"peso\": \"3\", \"talla\": \"1.80\", \"temperatura\": \"36\"}','SISTEMA',NULL),(19,19,1,'2025-11-27 16:06:22',35.00,45,56,45,34,45.00,3.00,1.80,45.00,67.00,NULL,'BUENO','{\"peso\": \"3\", \"talla\": \"1.80\", \"temperatura\": \"35\"}','SISTEMA',NULL),(20,20,1,'2025-11-27 16:24:48',40.00,45,45,66,56,45.00,2.00,1.80,56.00,56.00,NULL,'BUENO','{\"peso\": \"2\", \"talla\": \"1.80\", \"temperatura\": \"40\"}','SISTEMA',NULL),(21,21,1,'2025-11-27 16:26:39',36.00,56,45,56,56,45.00,2.00,2.00,56.00,56.00,NULL,'BUENO','{\"peso\": \"2\", \"talla\": \"2\", \"temperatura\": \"36\"}','SISTEMA',NULL),(22,22,1,'2025-11-27 17:20:00',36.00,45,45,56,56,56.00,3.00,1.60,56.00,56.00,NULL,'BUENO','{\"peso\": \"3\", \"talla\": \"1.6\", \"temperatura\": \"36\"}','SISTEMA',NULL),(23,23,1,'2025-11-27 19:31:50',35.00,56,56,45,45,45.00,2.00,1.60,56.00,56.00,NULL,'BUENO','{\"peso\": \"2\", \"talla\": \"1.60\", \"temperatura\": \"35\"}','SISTEMA',NULL),(24,24,1,'2025-11-28 14:32:26',35.00,56,78,56,54,56.00,3.00,1.50,45.00,56.00,NULL,'REGULAR','{\"peso\": \"3\", \"talla\": \"1.50\", \"temperatura\": \"35\"}','SISTEMA',NULL),(25,36,1,'2026-07-19 18:49:28',38.00,120,69,80,50,90.00,120.00,1.89,NULL,NULL,NULL,'BUENO','{\"peso\": \"120\", \"talla\": \"1.89\", \"glucosa\": null, \"temperatura\": \"38\", \"presionSistolica\": \"120\", \"presionDiastolica\": \"69\", \"saturacionOxigeno\": \"90\", \"frecuenciaCardiaca\": \"80\", \"perimetroAbdominal\": null}','SISTEMA',NULL),(26,37,1,'2026-07-19 21:11:01',38.00,120,80,75,15,95.00,120.00,1.79,NULL,NULL,NULL,'BUENO','{\"peso\": \"120\", \"talla\": \"1.79\", \"glucosa\": null, \"temperatura\": \"38\", \"presionSistolica\": \"120\", \"presionDiastolica\": \"80\", \"saturacionOxigeno\": \"95\", \"frecuenciaCardiaca\": \"75\", \"perimetroAbdominal\": null, \"frecuenciaRespiratoria\": \"15\"}','ADMIN',NULL),(27,39,1,'2026-07-21 19:25:49',38.00,120,80,20,40,80.00,120.00,1.89,NULL,NULL,NULL,'BUENO','{\"peso\": \"120\", \"talla\": \"1.89\", \"glucosa\": null, \"temperatura\": \"38\", \"presionSistolica\": \"120\", \"presionDiastolica\": \"80\", \"saturacionOxigeno\": \"80\", \"frecuenciaCardiaca\": \"20\", \"perimetroAbdominal\": null, \"frecuenciaRespiratoria\": \"40\"}','ADMIN',NULL);
/*!40000 ALTER TABLE `tbl_preclinica` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tbl_prescripcion`
--

DROP TABLE IF EXISTS `tbl_prescripcion`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tbl_prescripcion` (
  `ID_PRESCRIPCION` int NOT NULL AUTO_INCREMENT,
  `ID_CONSULTA` int NOT NULL,
  `ID_MEDICAMENTO` int NOT NULL,
  `FECHA_PRESCRIPCION` datetime DEFAULT CURRENT_TIMESTAMP,
  `DOSIS` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `FRECUENCIA` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `DURACION` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `CANTIDAD_TOTAL` int DEFAULT NULL,
  `INSTRUCCIONES_ADICIONALES` text COLLATE utf8mb4_unicode_ci,
  `ESTADO` enum('ACTIVA','COMPLETADA','SUSPENDIDA') COLLATE utf8mb4_unicode_ci DEFAULT 'ACTIVA',
  `USUARIO_CREACION` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `USUARIO_MODIFICACION` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`ID_PRESCRIPCION`),
  KEY `ID_MEDICAMENTO` (`ID_MEDICAMENTO`),
  KEY `idx_prescripcion_consulta` (`ID_CONSULTA`),
  CONSTRAINT `tbl_prescripcion_ibfk_1` FOREIGN KEY (`ID_CONSULTA`) REFERENCES `tbl_consulta_medica` (`ID_CONSULTA`) ON DELETE CASCADE,
  CONSTRAINT `tbl_prescripcion_ibfk_2` FOREIGN KEY (`ID_MEDICAMENTO`) REFERENCES `tbl_inventario_medicamentos` (`ID_MEDICAMENTO`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tbl_prescripcion`
--

LOCK TABLES `tbl_prescripcion` WRITE;
/*!40000 ALTER TABLE `tbl_prescripcion` DISABLE KEYS */;
INSERT INTO `tbl_prescripcion` VALUES (1,1,1,'2025-11-26 23:37:20','100MG','1 VEZ AL DÍA','30 DÍAS',30,'TOMAR EN LA MAÑANA CON EL DESAYUNO','ACTIVA','DR.GARCIA','DR.GARCIA'),(2,1,2,'2025-11-26 23:37:20','12.5MG','1 VEZ AL DÍA','30 DÍAS',30,'TOMAR EN LA MAÑANA','ACTIVA','DR.GARCIA','DR.GARCIA');
/*!40000 ALTER TABLE `tbl_prescripcion` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_AUTO_VALUE_ON_ZERO' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `TR_AUDITORIA_PRESCRIPCIONES_INSERT` AFTER INSERT ON `tbl_prescripcion` FOR EACH ROW BEGIN
    DECLARE v_medicamento_nombre VARCHAR(255);
    DECLARE v_id_doctor INT;
    
    -- Obtener nombre del medicamento
    SELECT COALESCE(NOMBRE_MEDICAMENTO, 'MEDICAMENTO DESCONOCIDO') INTO v_medicamento_nombre 
    FROM TBL_INVENTARIO_MEDICAMENTO 
    WHERE ID_MEDICAMENTO = NEW.ID_MEDICAMENTO;
    
    -- Obtener ID del doctor
    SELECT COALESCE(ID_DOCTOR, 1) INTO v_id_doctor 
    FROM TBL_CONSULTA_MEDICA 
    WHERE ID_CONSULTA = NEW.ID_CONSULTA;
    
    CALL SP_REGISTRAR_BITACORA(
        v_id_doctor,
        'PRESCRIPCION_MEDICA',
        CONCAT('Prescripción de ', v_medicamento_nombre, ' - Dosis: ', NEW.DOSIS),
        'FARMACIA',
        NEW.ID_PRESCRIPCION,
        'TBL_PRESCRIPCION',
        NULL, NULL, 'EXITO', NULL,
        'TRIGGER'
    );
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `tbl_servicios_medicos`
--

DROP TABLE IF EXISTS `tbl_servicios_medicos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tbl_servicios_medicos` (
  `ID_SERVICIO` int NOT NULL AUTO_INCREMENT,
  `NOMBRE_SERVICIO` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL,
  `DESCRIPCION` text COLLATE utf8mb4_unicode_ci,
  `PRECIO_UNITARIO` decimal(10,2) NOT NULL,
  `CODIGO_CIEO_10` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `CODIGO_CUPS` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `TIPO_SERVICIO` enum('CONSULTA','EXAMEN','PROCEDIMIENTO','TERAPIA','HOSPITALIZACION') COLLATE utf8mb4_unicode_ci DEFAULT 'CONSULTA',
  `CATEGORIA` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `ESTADO` enum('ACTIVO','INACTIVO') COLLATE utf8mb4_unicode_ci DEFAULT 'ACTIVO',
  `FECHA_CREACION` datetime DEFAULT CURRENT_TIMESTAMP,
  `USUARIO_CREACION` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `USUARIO_MODIFICACION` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`ID_SERVICIO`),
  KEY `idx_servicio_tipo` (`TIPO_SERVICIO`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tbl_servicios_medicos`
--

LOCK TABLES `tbl_servicios_medicos` WRITE;
/*!40000 ALTER TABLE `tbl_servicios_medicos` DISABLE KEYS */;
INSERT INTO `tbl_servicios_medicos` VALUES (1,'CONSULTA GENERAL','CONSULTA MÉDICA GENERAL',500.00,NULL,NULL,'CONSULTA',NULL,'ACTIVO','2025-11-26 23:37:20','SISTEMA',NULL),(2,'CONSULTA ESPECIALIDAD','CONSULTA CON ESPECIALISTA',800.00,NULL,NULL,'CONSULTA',NULL,'ACTIVO','2025-11-26 23:37:20','SISTEMA',NULL),(3,'EXAMEN DE SANGRE','HEMOGRAMA COMPLETO',300.00,NULL,NULL,'EXAMEN',NULL,'ACTIVO','2025-11-26 23:37:20','SISTEMA',NULL),(4,'RAYOS X','RADIOGRAFÍA SIMPLE',450.00,NULL,NULL,'EXAMEN',NULL,'ACTIVO','2025-11-26 23:37:20','SISTEMA',NULL),(5,'ELECTROCARDIOGRAMA','ECG ESTÁNDAR',600.00,NULL,NULL,'EXAMEN',NULL,'ACTIVO','2025-11-26 23:37:20','SISTEMA',NULL);
/*!40000 ALTER TABLE `tbl_servicios_medicos` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Temporary view structure for view `vw_bitacora_completa`
--

DROP TABLE IF EXISTS `vw_bitacora_completa`;
/*!50001 DROP VIEW IF EXISTS `vw_bitacora_completa`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `vw_bitacora_completa` AS SELECT 
 1 AS `ID_BITACORA`,
 1 AS `FECHA_HORA`,
 1 AS `USUARIO`,
 1 AS `NOMBRE_USUARIO`,
 1 AS `ROL`,
 1 AS `ACCION`,
 1 AS `DESCRIPCION`,
 1 AS `MODULO`,
 1 AS `TABLA_AFECTADA`,
 1 AS `ID_REGISTRO_AFECTADO`,
 1 AS `IP_CLIENTE`,
 1 AS `ESTADO_OPERACION`,
 1 AS `DETALLE_ERROR`,
 1 AS `USER_AGENT`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `vw_citas_completas`
--

DROP TABLE IF EXISTS `vw_citas_completas`;
/*!50001 DROP VIEW IF EXISTS `vw_citas_completas`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `vw_citas_completas` AS SELECT 
 1 AS `ID_CITA`,
 1 AS `FECHA_CITA`,
 1 AS `FECHA_FIN_ESTIMADA`,
 1 AS `ESTADO_CITA`,
 1 AS `PRIORIDAD`,
 1 AS `TIPO_CITA`,
 1 AS `ID_PACIENTE`,
 1 AS `NOMBRE_PACIENTE`,
 1 AS `TELEFONO`,
 1 AS `CORREO_ELECTRONICO`,
 1 AS `ID_DOCTOR`,
 1 AS `NOMBRE_DOCTOR`,
 1 AS `NOMBRE_ESPECIALIDAD`,
 1 AS `MOTIVO_CONSULTA`,
 1 AS `OBSERVACIONES`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `vw_citas_recordatorio`
--

DROP TABLE IF EXISTS `vw_citas_recordatorio`;
