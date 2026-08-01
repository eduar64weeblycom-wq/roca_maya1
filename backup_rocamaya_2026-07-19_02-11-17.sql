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
) ENGINE=InnoDB AUTO_INCREMENT=34 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tbl_citas`
--

LOCK TABLES `tbl_citas` WRITE;
/*!40000 ALTER TABLE `tbl_citas` DISABLE KEYS */;
INSERT INTO `tbl_citas` VALUES (1,1,2,'2024-01-15 09:00:00','2024-01-15 09:30:00',30,'FINALIZADA','CONTROL DE HIPERTENSIÓN Y REVISIÓN DE MEDICACIÓN ACTUAL. PACIENTE REFIERE CEFALEA OCASIONAL.',4,'2025-11-26 23:37:20','RECEP.ANA','2025-11-26 23:37:20','DR.GARCIA','PACIENTE PUNTUAL, TRAE EXAMENES ANTERIORES','NORMAL','CONTROL','PRESENCIAL'),(2,2,2,'2025-11-28 03:51:00','2025-11-28 04:06:00',15,'FINALIZADA',NULL,1,'2025-11-27 00:51:38','SISTEMA','2025-11-27 00:52:35','SISTEMA',NULL,'NORMAL','PRIMERA_VEZ','PRESENCIAL'),(3,2,2,'2025-11-28 02:58:00','2025-11-28 03:13:00',15,'FINALIZADA',NULL,1,'2025-11-27 00:54:12','SISTEMA','2025-11-27 00:55:16','SISTEMA',NULL,'NORMAL','PRIMERA_VEZ','PRESENCIAL'),(4,1,2,'2025-11-27 01:14:00','2025-11-27 01:29:00',15,'FINALIZADA',NULL,1,'2025-11-27 01:10:20','SISTEMA','2025-11-27 01:11:32','SISTEMA',NULL,'NORMAL','PRIMERA_VEZ','PRESENCIAL'),(5,2,2,'2025-11-28 04:18:00','2025-11-28 04:33:00',15,'FINALIZADA',NULL,1,'2025-11-27 01:18:55','SISTEMA','2025-11-27 01:20:04','SISTEMA',NULL,'NORMAL','PRIMERA_VEZ','PRESENCIAL'),(6,2,2,'2025-11-28 05:25:00','2025-11-28 05:40:00',15,'FINALIZADA',NULL,1,'2025-11-27 01:21:47','SISTEMA','2025-11-27 01:23:14','SISTEMA',NULL,'NORMAL','PRIMERA_VEZ','PRESENCIAL'),(7,2,2,'2025-11-28 05:24:00','2025-11-28 05:39:00',15,'FINALIZADA',NULL,1,'2025-11-27 01:24:38','SISTEMA','2025-11-27 01:25:51','SISTEMA',NULL,'NORMAL','PRIMERA_VEZ','PRESENCIAL'),(8,2,2,'2025-11-28 04:28:00','2025-11-28 04:43:00',15,'FINALIZADA',NULL,1,'2025-11-27 01:28:32','SISTEMA','2025-11-27 01:29:30','SISTEMA',NULL,'NORMAL','PRIMERA_VEZ','PRESENCIAL'),(9,1,2,'2025-11-28 05:43:00','2025-11-28 05:58:00',15,'FINALIZADA',NULL,1,'2025-11-27 01:44:10','SISTEMA','2025-11-27 01:46:00','SISTEMA',NULL,'NORMAL','CONTROL','PRESENCIAL'),(10,1,2,'2025-11-28 05:59:00','2025-11-28 06:14:00',15,'FINALIZADA',NULL,1,'2025-11-27 01:59:39','SISTEMA','2025-11-27 02:05:59','SISTEMA',NULL,'NORMAL','PRIMERA_VEZ','PRESENCIAL'),(11,2,2,'2025-11-28 06:03:00','2025-11-28 06:18:00',15,'FINALIZADA',NULL,1,'2025-11-27 02:03:27','SISTEMA','2025-11-27 02:47:24','SISTEMA',NULL,'NORMAL','PRIMERA_VEZ','PRESENCIAL'),(12,1,2,'2025-11-28 16:33:00','2025-11-28 16:48:00',15,'FINALIZADA',NULL,1,'2025-11-27 12:33:55','SISTEMA','2025-11-27 12:35:31','SISTEMA',NULL,'NORMAL','PRIMERA_VEZ','PRESENCIAL'),(13,1,2,'2025-11-28 14:15:00','2025-11-28 14:30:00',15,'FINALIZADA',NULL,1,'2025-11-27 14:10:26','SISTEMA','2025-11-27 14:13:04','SISTEMA',NULL,'NORMAL','CONTROL','PRESENCIAL'),(14,1,2,'2025-11-28 18:17:00','2025-11-28 18:32:00',15,'FINALIZADA',NULL,1,'2025-11-27 14:17:09','SISTEMA','2025-11-27 14:18:15','SISTEMA',NULL,'NORMAL','PRIMERA_VEZ','PRESENCIAL'),(15,1,2,'2025-11-27 18:20:00','2025-11-27 18:35:00',15,'FINALIZADA',NULL,1,'2025-11-27 14:20:59','SISTEMA','2025-11-27 14:23:13','SISTEMA',NULL,'NORMAL','PRIMERA_VEZ','PRESENCIAL'),(16,1,2,'2025-11-28 17:28:00','2025-11-28 17:43:00',15,'FINALIZADA',NULL,1,'2025-11-27 14:28:09','SISTEMA','2025-11-27 14:29:13','SISTEMA',NULL,'NORMAL','PRIMERA_VEZ','PRESENCIAL'),(17,2,2,'2025-11-29 17:36:00','2025-11-29 17:51:00',15,'FINALIZADA',NULL,1,'2025-11-27 14:36:05','SISTEMA','2025-11-27 14:37:25','SISTEMA',NULL,'NORMAL','PRIMERA_VEZ','PRESENCIAL'),(18,2,2,'2025-11-30 19:40:00','2025-11-30 19:55:00',15,'FINALIZADA',NULL,1,'2025-11-27 15:40:48','SISTEMA','2025-11-27 15:41:59','SISTEMA',NULL,'NORMAL','PRIMERA_VEZ','PRESENCIAL'),(19,1,2,'2025-12-01 20:05:00','2025-12-01 20:20:00',15,'FINALIZADA',NULL,1,'2025-11-27 16:05:15','SISTEMA','2025-11-27 16:07:02','SISTEMA',NULL,'NORMAL','PRIMERA_VEZ','PRESENCIAL'),(20,1,2,'2025-12-01 17:24:00','2025-12-01 17:39:00',15,'FINALIZADA',NULL,1,'2025-11-27 16:24:04','SISTEMA','2025-11-27 16:25:11','SISTEMA',NULL,'NORMAL','PRIMERA_VEZ','PRESENCIAL'),(21,1,2,'2025-12-01 18:26:00','2025-12-01 18:41:00',15,'FINALIZADA',NULL,1,'2025-11-27 16:26:07','SISTEMA','2025-11-27 16:27:10','SISTEMA',NULL,'NORMAL','PRIMERA_VEZ','PRESENCIAL'),(22,2,2,'2025-11-30 20:19:00','2025-11-30 20:34:00',15,'FINALIZADA',NULL,1,'2025-11-27 17:19:11','SISTEMA','2025-11-27 17:20:35','SISTEMA',NULL,'NORMAL','PRIMERA_VEZ','PRESENCIAL'),(23,1,2,'2025-11-29 21:33:00','2025-11-29 21:48:00',15,'FINALIZADA',NULL,1,'2025-11-27 19:31:11','SISTEMA','2025-11-27 19:32:15','SISTEMA',NULL,'NORMAL','PRIMERA_VEZ','PRESENCIAL'),(24,1,2,'2025-11-29 18:31:00','2025-11-29 18:46:00',15,'FINALIZADA',NULL,1,'2025-11-28 14:31:44','SISTEMA','2025-11-28 14:32:52','SISTEMA',NULL,'NORMAL','PRIMERA_VEZ','PRESENCIAL'),(25,3,7,'2026-07-13 13:50:00','2026-07-13 14:05:00',15,'FINALIZADA',NULL,1,'2026-07-11 11:50:25','SISTEMA','2026-07-11 11:58:01','SISTEMA',NULL,'NORMAL','PRIMERA_VEZ','PRESENCIAL'),(26,3,2,'2026-07-12 15:51:00','2026-07-12 16:06:00',15,'NO_ASISTIO',NULL,1,'2026-07-11 13:51:58','SISTEMA','2026-07-12 18:44:01','ADMIN',NULL,'NORMAL','PRIMERA_VEZ','PRESENCIAL'),(27,3,6,'2026-07-23 19:01:00','2026-07-23 19:16:00',15,'CONSULTA_MEDICA',NULL,1,'2026-07-11 14:01:11','SISTEMA','2026-07-11 17:34:36','SISTEMA',NULL,'NORMAL','PRIMERA_VEZ','PRESENCIAL'),(28,3,7,'2026-07-13 16:11:00','2026-07-13 16:26:00',15,'PRECLINICA',NULL,1,'2026-07-11 14:11:30','SISTEMA','2026-07-12 09:59:21','SISTEMA',NULL,'NORMAL','PRIMERA_VEZ','PRESENCIAL'),(29,3,7,'2026-07-20 17:30:00','2026-07-20 17:45:00',15,'NO_ASISTIO',NULL,1,'2026-07-11 15:30:23','SISTEMA','2026-07-12 10:03:28','SISTEMA',NULL,'NORMAL','PRIMERA_VEZ','PRESENCIAL'),(30,3,10,'2026-07-13 08:00:00','2026-07-13 08:15:00',15,'CONSULTA_MEDICA',NULL,1,'2026-07-11 16:47:43','SISTEMA','2026-07-12 10:00:09','SISTEMA',NULL,'NORMAL','PRIMERA_VEZ','PRESENCIAL'),(31,3,10,'2026-07-15 05:14:00','2026-07-15 05:29:00',15,'NO_ASISTIO',NULL,1,'2026-07-12 18:14:35','ADMIN','2026-07-12 18:42:13','ADMIN',NULL,'NORMAL','PRIMERA_VEZ','PRESENCIAL'),(32,3,7,'2026-07-16 20:39:00','2026-07-16 20:54:00',15,'PROGRAMADA',NULL,1,'2026-07-12 18:39:10','ADMIN','2026-07-12 18:39:10',NULL,NULL,'NORMAL','EMERGENCIA','PRESENCIAL'),(33,3,10,'2026-07-14 20:40:00','2026-07-14 20:55:00',15,'PROGRAMADA',NULL,1,'2026-07-12 18:40:21','ADMIN','2026-07-12 18:40:21',NULL,NULL,'NORMAL','PRIMERA_VEZ','PRESENCIAL');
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
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tbl_doctor_especialidad`
--

LOCK TABLES `tbl_doctor_especialidad` WRITE;
/*!40000 ALTER TABLE `tbl_doctor_especialidad` DISABLE KEYS */;
INSERT INTO `tbl_doctor_especialidad` VALUES (1,6,5,'2026-07-11','ACTIVA',0,0,'2026-07-11 15:26:38',NULL,'2026-07-11 15:26:38',NULL),(2,7,4,'2026-07-11','ACTIVA',0,0,'2026-07-11 15:26:48',NULL,'2026-07-11 15:26:48',NULL),(4,9,3,'2026-07-11','ACTIVA',0,0,'2026-07-11 15:27:06',NULL,'2026-07-11 15:27:06',NULL),(5,9,1,'2026-07-11','ACTIVA',0,0,'2026-07-11 15:27:06',NULL,'2026-07-11 15:27:06',NULL),(6,10,4,'2026-07-11','ACTIVA',0,0,'2026-07-11 18:44:27',NULL,'2026-07-11 18:44:27',NULL),(7,10,3,'2026-07-11','ACTIVA',0,0,'2026-07-11 18:44:27',NULL,'2026-07-11 18:44:27',NULL),(8,10,1,'2026-07-11','ACTIVA',0,0,'2026-07-11 18:44:27',NULL,'2026-07-11 18:44:27',NULL),(9,10,2,'2026-07-11','ACTIVA',0,0,'2026-07-11 18:44:27',NULL,'2026-07-11 18:44:27',NULL),(10,8,1,'2026-07-17','ACTIVA',0,0,'2026-07-17 20:29:17',NULL,'2026-07-17 20:29:17',NULL);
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
INSERT INTO `tbl_especialidades` VALUES (1,'MEDICINA GENERAL','ATENCIÓN PRIMARIA Y GENERAL','#3498DB',NULL,'ACTIVA','2025-11-26 23:37:20','SISTEMA',NULL),(2,'PEDIATRÍA','ESPECIALIDAD EN NIÑOS','#3498DB',NULL,'ACTIVA','2025-11-26 23:37:20','SISTEMA',NULL),(3,'GINECOLOGÍA','SALUD FEMENINA','#3498DB',NULL,'ACTIVA','2025-11-26 23:37:20','SISTEMA',NULL),(4,'CARDIOLOGÍA','ESPECIALIDAD DEL CORAZÓN','#3498db','fas fa-heartbeat','ACTIVA','2025-11-26 23:37:20','SISTEMA','SISTEMA'),(5,'DERMATOLOGÍA','ESPECIALIDAD DE LA PIEL','#3498DB',NULL,'ACTIVA','2025-11-26 23:37:20','SISTEMA',NULL);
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
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tbl_historial_medico`
--

LOCK TABLES `tbl_historial_medico` WRITE;
/*!40000 ALTER TABLE `tbl_historial_medico` DISABLE KEYS */;
INSERT INTO `tbl_historial_medico` VALUES (1,1,'[\"PENICILINA\", \"MARISCOS\"]','[\"HIPERTENSIÓN ARTERIAL\"]','[\"APENDICECTOMÍA (2010)\"]','[\"LOSARTAN 100MG\", \"HIDROCLOROTIAZIDA 12.5MG\", \"ASPIRINA 100MG\"]','{\"MADRE\": \"HIPERTENSIÓN\", \"PADRE\": \"DIABETES\"}','{\"TABACO\": \"NO\", \"ALCOHOL\": \"OCASIONAL\", \"EJERCICIO\": \"3_VECES_POR_SEMANA\"}','[\"INFLUENZA_2023\", \"TÉTANOS_2018\"]','PACIENTE CON HIPERTENSIÓN CONTROLADA. REVISIONES CADA 6 MESES.','2025-11-26 23:37:20',2,'ADMIN','DR.GARCIA'),(2,2,'[]','[\"DIABETES TIPO 2\"]','[\"COLECISTECTOMÍA (2015)\"]','[\"METFORMINA 850MG\", \"GLIBENCLAMIDA 5MG\"]','{\"PADRE\": \"DIABETES\", \"HERMANO\": \"HIPERTENSIÓN\"}','{\"TABACO\": \"NO\", \"ALCOHOL\": \"MODERADO\", \"EJERCICIO\": \"CAMINATAS_DIARIAS\"}','[\"INFLUENZA_2023\", \"COVID-19_COMPLETA\"]','DIABÉTICO CONTROLADO. USO DE GLUCÓMETRO DIARIO.','2025-11-26 23:37:20',1,'ADMIN',NULL),(3,3,'[\"FDBGNRTHREFWDV\"]','[\"VFBGFNYJRYETWERG\"]','[\"YU5T4332FGBD\"]','[\"FDGNRYJT5YTWERG\"]','[]','[]','[\"FBGFNYRJEYTWRGH\"]','','2026-07-17 17:16:51',NULL,'ADMIN','ADMIN');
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
) ENGINE=InnoDB AUTO_INCREMENT=1035 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tbl_ms_bitacora`
--

LOCK TABLES `tbl_ms_bitacora` WRITE;
/*!40000 ALTER TABLE `tbl_ms_bitacora` DISABLE KEYS */;
INSERT INTO `tbl_ms_bitacora` VALUES (953,NULL,'2026-07-16 21:17:46','ACTUALIZACION_USUARIO','Usuario actualizado: ADMIN - Cambios: Actualización general del usuario','USUARIOS',1,'TBL_MS_USUARIO',NULL,NULL,'EXITO',NULL,'TRIGGER','2026-07-16 21:17:46'),(954,1,'2026-07-16 21:17:46','LOGIN','Inicio de sesión exitoso','AUTENTICACIÓN',NULL,NULL,'127.0.0.1','Sistema','EXITO',NULL,'SISTEMA_WEB','2026-07-16 21:17:46'),(955,1,'2026-07-16 21:18:18','CREACION_ROL','Nuevo rol creado: COSINERO','ROLES',28,'TBL_MS_ROLES',NULL,NULL,'EXITO',NULL,'TRIGGER','2026-07-16 21:18:18'),(956,NULL,'2026-07-17 06:50:44','CREACION_ROL','Nuevo rol creado: LOCA','ROLES',29,'TBL_MS_ROLES',NULL,NULL,'EXITO',NULL,'TRIGGER','2026-07-17 06:50:44'),(957,NULL,'2026-07-17 06:54:07','CREACION_ROL','Nuevo rol creado: LOCA','ROLES',30,'TBL_MS_ROLES',NULL,NULL,'EXITO',NULL,'TRIGGER','2026-07-17 06:54:07'),(958,NULL,'2026-07-17 17:01:03','ACTUALIZACION_USUARIO','Usuario actualizado: ADMIN - Cambios: Actualización general del usuario','USUARIOS',1,'TBL_MS_USUARIO',NULL,NULL,'EXITO',NULL,'TRIGGER','2026-07-17 17:01:03'),(959,1,'2026-07-17 17:01:03','LOGIN','Inicio de sesión exitoso','AUTENTICACIÓN',NULL,NULL,'127.0.0.1','Sistema','EXITO',NULL,'SISTEMA_WEB','2026-07-17 17:01:03'),(960,1,'2026-07-17 17:02:23','CREACION_ROL','Nuevo rol creado: COLERICOS','ROLES',31,'TBL_MS_ROLES',NULL,NULL,'EXITO',NULL,'TRIGGER','2026-07-17 17:02:23'),(961,1,'2026-07-17 17:16:51','ACTUALIZACION_PACIENTE','Paciente actualizado: Marlon Enrique Martinez Ponce','PACIENTES',3,'TBL_PACIENTE',NULL,NULL,'EXITO',NULL,'TRIGGER','2026-07-17 17:16:51'),(962,1,'2026-07-17 17:16:51','ACTUALIZACION_PACIENTE','Paciente actualizado: Marlon Enrique Martinez Ponce','PACIENTES',3,'TBL_PACIENTE',NULL,NULL,'EXITO',NULL,'TRIGGER','2026-07-17 17:16:51'),(963,1,'2026-07-17 17:18:43','CREACION_ROL','Nuevo rol creado: COLERICOSV','ROLES',32,'TBL_MS_ROLES',NULL,NULL,'EXITO',NULL,'TRIGGER','2026-07-17 17:18:43'),(964,NULL,'2026-07-17 17:27:42','ACTUALIZACION_USUARIO','Usuario actualizado: Marpon - Cambios: Actualización general del usuario','USUARIOS',21,'TBL_MS_USUARIO',NULL,NULL,'EXITO',NULL,'TRIGGER','2026-07-17 17:27:42'),(965,NULL,'2026-07-17 17:27:42','LOGIN','Inicio de sesión exitoso','AUTENTICACIÓN',NULL,NULL,'127.0.0.1','Sistema','EXITO',NULL,'SISTEMA_WEB','2026-07-17 17:27:42'),(966,NULL,'2026-07-17 17:28:37','ACTUALIZACION_USUARIO','Usuario actualizado: ADMIN - Cambios: Actualización general del usuario','USUARIOS',1,'TBL_MS_USUARIO',NULL,NULL,'EXITO',NULL,'TRIGGER','2026-07-17 17:28:37'),(967,1,'2026-07-17 17:28:37','LOGIN','Inicio de sesión exitoso','AUTENTICACIÓN',NULL,NULL,'127.0.0.1','Sistema','EXITO',NULL,'SISTEMA_WEB','2026-07-17 17:28:37'),(968,1,'2026-07-17 17:30:40','ACTUALIZACION_USUARIO','Usuario actualizado: Marpon - Cambios: Actualización general del usuario','USUARIOS',21,'TBL_MS_USUARIO',NULL,NULL,'EXITO',NULL,'TRIGGER','2026-07-17 17:30:40'),(969,1,'2026-07-17 17:30:40','ACTUALIZACION_USUARIO','Usuario Marpon actualizado. Rol: 27. Especialidades: ','USUARIOS',21,'TBL_MS_USUARIO','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','EXITO',NULL,'SISTEMA_WEB','2026-07-17 17:30:40'),(970,1,'2026-07-17 18:06:00','ACCESO_CITAS','Acceso a la vista de citas','CITAS',NULL,'TBL_CITAS','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','EXITO',NULL,'SISTEMA_WEB','2026-07-17 18:06:00'),(971,NULL,'2026-07-17 18:48:38','ACTUALIZACION_USUARIO','Usuario actualizado: ADMIN - Cambios: Actualización general del usuario','USUARIOS',1,'TBL_MS_USUARIO',NULL,NULL,'EXITO',NULL,'TRIGGER','2026-07-17 18:48:38'),(972,1,'2026-07-17 18:48:38','LOGIN','Inicio de sesión exitoso','AUTENTICACIÓN',NULL,NULL,'127.0.0.1','Sistema','EXITO',NULL,'SISTEMA_WEB','2026-07-17 18:48:38'),(973,1,'2026-07-17 18:48:46','ACCESO_CITAS','Acceso a la vista de citas','CITAS',NULL,'TBL_CITAS','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','EXITO',NULL,'SISTEMA_WEB','2026-07-17 18:48:46'),(974,1,'2026-07-17 18:49:08','ACCESO_CITAS','Acceso a la vista de citas','CITAS',NULL,'TBL_CITAS','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','EXITO',NULL,'SISTEMA_WEB','2026-07-17 18:49:08'),(975,NULL,'2026-07-17 19:00:19','ACTUALIZACION_USUARIO','Usuario actualizado: ADMIN - Cambios: Actualización general del usuario','USUARIOS',1,'TBL_MS_USUARIO',NULL,NULL,'EXITO',NULL,'TRIGGER','2026-07-17 19:00:19'),(976,1,'2026-07-17 19:00:20','LOGIN','Inicio de sesión exitoso','AUTENTICACIÓN',NULL,NULL,'127.0.0.1','Sistema','EXITO',NULL,'SISTEMA_WEB','2026-07-17 19:00:20'),(977,NULL,'2026-07-17 19:02:07','ACTUALIZACION_USUARIO','Usuario actualizado: ADMIN - Cambios: Actualización general del usuario','USUARIOS',1,'TBL_MS_USUARIO',NULL,NULL,'EXITO',NULL,'TRIGGER','2026-07-17 19:02:07'),(978,1,'2026-07-17 19:02:07','LOGIN','Inicio de sesión exitoso','AUTENTICACIÓN',NULL,NULL,'127.0.0.1','Sistema','EXITO',NULL,'SISTEMA_WEB','2026-07-17 19:02:07'),(979,NULL,'2026-07-17 19:10:22','ACTUALIZACION_USUARIO','Usuario actualizado: ADMIN - Cambios: Actualización general del usuario','USUARIOS',1,'TBL_MS_USUARIO',NULL,NULL,'EXITO',NULL,'TRIGGER','2026-07-17 19:10:22'),(980,1,'2026-07-17 19:10:22','LOGIN','Inicio de sesión exitoso','AUTENTICACIÓN',NULL,NULL,'127.0.0.1','Sistema','EXITO',NULL,'SISTEMA_WEB','2026-07-17 19:10:22'),(981,NULL,'2026-07-17 19:11:07','ACTUALIZACION_USUARIO','Usuario actualizado: ADMIN - Cambios: Actualización general del usuario','USUARIOS',1,'TBL_MS_USUARIO',NULL,NULL,'EXITO',NULL,'TRIGGER','2026-07-17 19:11:07'),(982,1,'2026-07-17 19:11:07','LOGIN','Inicio de sesión exitoso','AUTENTICACIÓN',NULL,NULL,'127.0.0.1','Sistema','EXITO',NULL,'SISTEMA_WEB','2026-07-17 19:11:07'),(983,NULL,'2026-07-17 19:18:53','ACTUALIZACION_USUARIO','Usuario actualizado: ADMIN - Cambios: Actualización general del usuario','USUARIOS',1,'TBL_MS_USUARIO',NULL,NULL,'EXITO',NULL,'TRIGGER','2026-07-17 19:18:53'),(984,1,'2026-07-17 19:18:53','LOGIN','Inicio de sesión exitoso','AUTENTICACIÓN',NULL,NULL,'127.0.0.1','Sistema','EXITO',NULL,'SISTEMA_WEB','2026-07-17 19:18:53'),(985,1,'2026-07-17 19:30:54','ELIMINACION_USUARIO','Usuario Marpon (ID 21) eliminado permanentemente','USUARIOS',21,'TBL_MS_USUARIO','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','EXITO',NULL,'SISTEMA_WEB','2026-07-17 19:30:54'),(986,1,'2026-07-17 19:31:16','CREACION_ROL','Nuevo rol creado: MANTENIMIENTO','ROLES',33,'TBL_MS_ROLES',NULL,NULL,'EXITO',NULL,'TRIGGER','2026-07-17 19:31:16'),(987,1,'2026-07-17 19:34:24','CREACION_ROL','Nuevo rol creado: lOCAS','ROLES',34,'TBL_MS_ROLES',NULL,NULL,'EXITO',NULL,'TRIGGER','2026-07-17 19:34:24'),(988,1,'2026-07-17 19:59:00','CREACION_ROL','Nuevo rol creado: loca','ROLES',35,'TBL_MS_ROLES',NULL,NULL,'EXITO',NULL,'TRIGGER','2026-07-17 19:59:00'),(989,1,'2026-07-17 20:01:12','CREACION_ROL','Nuevo rol creado: LOCO','ROLES',36,'TBL_MS_ROLES',NULL,NULL,'EXITO',NULL,'TRIGGER','2026-07-17 20:01:12'),(990,NULL,'2026-07-17 20:01:16','CREACION_USUARIO','Nuevo usuario creado: Marpon - Marlon Enrique Martinez Ponce','USUARIOS',22,'TBL_MS_USUARIO',NULL,NULL,'EXITO',NULL,'TRIGGER','2026-07-17 20:01:16'),(991,NULL,'2026-07-17 20:01:16','REGISTRO_MODAL','Nuevo usuario registrado desde modal: Marpon con rol 5','AUTENTICACION',22,'TBL_MS_USUARIO','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','EXITO',NULL,'SISTEMA_WEB','2026-07-17 20:01:16'),(992,1,'2026-07-17 20:12:52','ELIMINACION_USUARIO','Usuario Marpon (ID 22) eliminado permanentemente','USUARIOS',22,'TBL_MS_USUARIO','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','EXITO',NULL,'SISTEMA_WEB','2026-07-17 20:12:52'),(993,1,'2026-07-17 20:13:46','CREACION_ROL','Nuevo rol creado: MANTENIMIENTO','ROLES',37,'TBL_MS_ROLES',NULL,NULL,'EXITO',NULL,'TRIGGER','2026-07-17 20:13:46'),(994,NULL,'2026-07-17 20:13:48','CREACION_USUARIO','Nuevo usuario creado: Marpon - Marlon Enrique Martinez Ponce','USUARIOS',23,'TBL_MS_USUARIO',NULL,NULL,'EXITO',NULL,'TRIGGER','2026-07-17 20:13:48'),(995,NULL,'2026-07-17 20:13:48','REGISTRO_MODAL','Nuevo usuario registrado desde modal: Marpon con rol 5','AUTENTICACION',23,'TBL_MS_USUARIO','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','EXITO',NULL,'SISTEMA_WEB','2026-07-17 20:13:48'),(996,1,'2026-07-17 20:13:58','ACTUALIZACION_USUARIO','Usuario actualizado: Marpon - Cambios: Actualización general del usuario','USUARIOS',23,'TBL_MS_USUARIO',NULL,NULL,'EXITO',NULL,'TRIGGER','2026-07-17 20:13:58'),(997,1,'2026-07-17 20:13:58','ACTUALIZACION_USUARIO','Usuario Marpon actualizado. Rol: 37. Especialidades: ','USUARIOS',23,'TBL_MS_USUARIO','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','EXITO',NULL,'SISTEMA_WEB','2026-07-17 20:13:58'),(998,1,'2026-07-17 20:15:04','ELIMINACION_USUARIO','Usuario Marpon (ID 23) eliminado permanentemente','USUARIOS',23,'TBL_MS_USUARIO','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','EXITO',NULL,'SISTEMA_WEB','2026-07-17 20:15:04'),(999,NULL,'2026-07-17 20:16:12','CREACION_USUARIO','Nuevo usuario creado: Marpon - Marlon Enrique Martinez Ponce','USUARIOS',24,'TBL_MS_USUARIO',NULL,NULL,'EXITO',NULL,'TRIGGER','2026-07-17 20:16:12'),(1000,NULL,'2026-07-17 20:16:12','REGISTRO_MODAL','Nuevo usuario registrado desde modal: Marpon con rol 5','AUTENTICACION',24,'TBL_MS_USUARIO','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','EXITO',NULL,'SISTEMA_WEB','2026-07-17 20:16:12'),(1001,NULL,'2026-07-17 20:29:17','ACTUALIZACION_USUARIO','Usuario actualizado: DRMoisésHenriquez - Cambios: Actualización general del usuario','USUARIOS',8,'TBL_MS_USUARIO',NULL,NULL,'EXITO',NULL,'TRIGGER','2026-07-17 20:29:17'),(1002,1,'2026-07-17 20:29:17','ACTUALIZACION_USUARIO','Usuario DRMoisésHenriquez actualizado. Rol: 2. Especialidades: 1','USUARIOS',8,'TBL_MS_USUARIO','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','EXITO',NULL,'SISTEMA_WEB','2026-07-17 20:29:17'),(1003,NULL,'2026-07-17 20:29:27','ACTUALIZACION_USUARIO','Usuario actualizado: Marpon - Cambios: Actualización general del usuario','USUARIOS',24,'TBL_MS_USUARIO',NULL,NULL,'EXITO',NULL,'TRIGGER','2026-07-17 20:29:27'),(1004,1,'2026-07-17 20:29:27','ACTUALIZACION_USUARIO','Usuario Marpon actualizado. Rol: 2. Especialidades: 3, 2','USUARIOS',24,'TBL_MS_USUARIO','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','EXITO',NULL,'SISTEMA_WEB','2026-07-17 20:29:27'),(1005,NULL,'2026-07-17 20:30:39','CREACION_USUARIO','Nuevo usuario creado: Maeor0 - nghrgfasdbsfga','USUARIOS',25,'TBL_MS_USUARIO',NULL,NULL,'EXITO',NULL,'TRIGGER','2026-07-17 20:30:39'),(1006,NULL,'2026-07-17 20:30:39','REGISTRO_MODAL','Nuevo usuario registrado desde modal: Maeor0 con rol 1','AUTENTICACION',25,'TBL_MS_USUARIO','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','EXITO',NULL,'SISTEMA_WEB','2026-07-17 20:30:39'),(1007,NULL,'2026-07-17 20:31:07','CREACION_ROL','Nuevo rol creado: MANTENIMIENTO','ROLES',38,'TBL_MS_ROLES',NULL,NULL,'EXITO',NULL,'TRIGGER','2026-07-17 20:31:07'),(1008,1,'2026-07-17 20:31:29','ELIMINACION_USUARIO','Usuario Maeor0 (ID 25) eliminado permanentemente','USUARIOS',25,'TBL_MS_USUARIO','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','EXITO',NULL,'SISTEMA_WEB','2026-07-17 20:31:29'),(1009,NULL,'2026-07-17 20:32:14','CREACION_ROL','Nuevo rol creado: DISEÑADOR','ROLES',39,'TBL_MS_ROLES',NULL,NULL,'EXITO',NULL,'TRIGGER','2026-07-17 20:32:14'),(1010,NULL,'2026-07-17 20:33:06','CREACION_USUARIO','Nuevo usuario creado: dsgh55 - fdgjrtewgshf','USUARIOS',26,'TBL_MS_USUARIO',NULL,NULL,'EXITO',NULL,'TRIGGER','2026-07-17 20:33:06'),(1011,NULL,'2026-07-17 20:33:06','REGISTRO_MODAL','Nuevo usuario registrado desde modal: dsgh55 con rol 39','AUTENTICACION',26,'TBL_MS_USUARIO','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','EXITO',NULL,'SISTEMA_WEB','2026-07-17 20:33:06'),(1012,1,'2026-07-17 20:33:36','ELIMINACION_USUARIO','Usuario dsgh55 (ID 26) eliminado permanentemente','USUARIOS',26,'TBL_MS_USUARIO','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','EXITO',NULL,'SISTEMA_WEB','2026-07-17 20:33:36'),(1013,NULL,'2026-07-17 20:34:04','CREACION_ROL','Nuevo rol creado: DISEÑADOR','ROLES',40,'TBL_MS_ROLES',NULL,NULL,'EXITO',NULL,'TRIGGER','2026-07-17 20:34:04'),(1014,NULL,'2026-07-17 20:34:07','CREACION_USUARIO','Nuevo usuario creado: VDSDFAD33 - SADVFBGWEF','USUARIOS',27,'TBL_MS_USUARIO',NULL,NULL,'EXITO',NULL,'TRIGGER','2026-07-17 20:34:07'),(1015,NULL,'2026-07-17 20:34:07','REGISTRO_MODAL','Nuevo usuario registrado desde modal: VDSDFAD33 con rol 40','AUTENTICACION',27,'TBL_MS_USUARIO','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','EXITO',NULL,'SISTEMA_WEB','2026-07-17 20:34:07'),(1016,NULL,'2026-07-17 20:35:46','ACTUALIZACION_USUARIO','Usuario actualizado: DRACelestePinto - Cambios: Actualización general del usuario','USUARIOS',9,'TBL_MS_USUARIO',NULL,NULL,'EXITO',NULL,'TRIGGER','2026-07-17 20:35:46'),(1017,1,'2026-07-17 20:35:46','ACTUALIZACION_USUARIO','Usuario DRACelestePinto actualizado. Rol: 3. Especialidades: ','USUARIOS',9,'TBL_MS_USUARIO','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','EXITO',NULL,'SISTEMA_WEB','2026-07-17 20:35:46'),(1018,NULL,'2026-07-17 20:38:22','CREACION_ROL','Nuevo rol creado: UNIFICADOR','ROLES',41,'TBL_MS_ROLES',NULL,NULL,'EXITO',NULL,'TRIGGER','2026-07-17 20:38:22'),(1019,1,'2026-07-17 20:47:03','ELIMINACION_USUARIO','Usuario VDSDFAD33 (ID 27) eliminado permanentemente','USUARIOS',27,'TBL_MS_USUARIO','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','EXITO',NULL,'SISTEMA_WEB','2026-07-17 20:47:03'),(1020,NULL,'2026-07-17 20:47:44','CREACION_ROL','Nuevo rol creado: DISEÑADOR','ROLES',42,'TBL_MS_ROLES',NULL,NULL,'EXITO',NULL,'TRIGGER','2026-07-17 20:47:44'),(1021,1,'2026-07-17 20:51:24','ELIMINACION_USUARIO','Usuario Marpon (ID 24) eliminado permanentemente','USUARIOS',24,'TBL_MS_USUARIO','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','EXITO',NULL,'SISTEMA_WEB','2026-07-17 20:51:24'),(1022,1,'2026-07-17 20:51:36','ELIMINACION_USUARIO','Usuario Morales22 (ID 20) eliminado permanentemente','USUARIOS',20,'TBL_MS_USUARIO','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','EXITO',NULL,'SISTEMA_WEB','2026-07-17 20:51:36'),(1023,NULL,'2026-07-17 20:52:51','CREACION_ROL','Nuevo rol creado: MANTENIMIENTO','ROLES',43,'TBL_MS_ROLES',NULL,NULL,'EXITO',NULL,'TRIGGER','2026-07-17 20:52:51'),(1024,NULL,'2026-07-17 20:52:53','CREACION_USUARIO','Nuevo usuario creado: Marpon - Marlon Enrique Martinez Ponce','USUARIOS',28,'TBL_MS_USUARIO',NULL,NULL,'EXITO',NULL,'TRIGGER','2026-07-17 20:52:53'),(1025,28,'2026-07-17 20:52:53','REGISTRO_MODAL','Nuevo usuario registrado desde modal: Marpon con rol 43','AUTENTICACION',28,'TBL_MS_USUARIO','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','EXITO',NULL,'SISTEMA_WEB','2026-07-17 20:52:53'),(1026,NULL,'2026-07-17 21:13:25','CREACION_ROL','Nuevo rol creado: DISEÑADOR','ROLES',44,'TBL_MS_ROLES',NULL,NULL,'EXITO',NULL,'TRIGGER','2026-07-17 21:13:25'),(1027,NULL,'2026-07-17 21:13:39','CREACION_USUARIO','Nuevo usuario creado: Mapon22 - gsfdjtehweteghf','USUARIOS',29,'TBL_MS_USUARIO',NULL,NULL,'EXITO',NULL,'TRIGGER','2026-07-17 21:13:39'),(1028,29,'2026-07-17 21:13:39','REGISTRO_MODAL','Nuevo usuario registrado desde modal: Mapon22 con rol 44','AUTENTICACION',29,'TBL_MS_USUARIO','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','EXITO',NULL,'SISTEMA_WEB','2026-07-17 21:13:39'),(1029,NULL,'2026-07-17 21:15:05','ACTUALIZACION_USUARIO','Usuario actualizado: ADMIN - Cambios: Actualización general del usuario','USUARIOS',1,'TBL_MS_USUARIO',NULL,NULL,'EXITO',NULL,'TRIGGER','2026-07-17 21:15:05'),(1030,1,'2026-07-17 21:15:05','LOGIN','Inicio de sesión exitoso','AUTENTICACIÓN',NULL,NULL,'127.0.0.1','Sistema','EXITO',NULL,'SISTEMA_WEB','2026-07-17 21:15:05'),(1031,NULL,'2026-07-18 18:38:48','ACTUALIZACION_USUARIO','Usuario actualizado: ADMIN - Cambios: Actualización general del usuario','USUARIOS',1,'TBL_MS_USUARIO',NULL,NULL,'EXITO',NULL,'TRIGGER','2026-07-18 18:38:48'),(1032,1,'2026-07-18 18:38:48','LOGIN','Inicio de sesión exitoso','AUTENTICACIÓN',NULL,NULL,'127.0.0.1','Sistema','EXITO',NULL,'SISTEMA_WEB','2026-07-18 18:38:48'),(1033,NULL,'2026-07-18 20:09:19','ACTUALIZACION_USUARIO','Usuario actualizado: ADMIN - Cambios: Actualización general del usuario','USUARIOS',1,'TBL_MS_USUARIO',NULL,NULL,'EXITO',NULL,'TRIGGER','2026-07-18 20:09:19'),(1034,1,'2026-07-18 20:09:19','LOGIN','Inicio de sesión exitoso','AUTENTICACIÓN',NULL,NULL,'127.0.0.1','Sistema','EXITO',NULL,'SISTEMA_WEB','2026-07-18 20:09:19');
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
) ENGINE=InnoDB AUTO_INCREMENT=45 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tbl_ms_roles`
--

LOCK TABLES `tbl_ms_roles` WRITE;
/*!40000 ALTER TABLE `tbl_ms_roles` DISABLE KEYS */;
INSERT INTO `tbl_ms_roles` VALUES (1,'ADMINISTRADOR','USUARIO CON ACCESO COMPLETO AL SISTEMA','ACTIVO','2025-11-26 23:37:20','SISTEMA','2025-11-26 23:37:20',NULL),(2,'DOCTOR','MÉDICO CON PERMISOS PARA CONSULTAS Y RECETAS','ACTIVO','2025-11-26 23:37:20','SISTEMA','2025-11-26 23:37:20',NULL),(3,'ENFERMERA','PERSONAL DE ENFERMERÍA PARA PRECLÍNICA','ACTIVO','2025-11-26 23:37:20','SISTEMA','2025-11-26 23:37:20',NULL),(4,'RECEPCIONISTA','PERSONAL DE RECEPCIÓN Y CITAS','ACTIVO','2025-11-26 23:37:20','SISTEMA','2025-11-26 23:37:20',NULL),(5,'PACIENTE','USUARIO PACIENTE DEL SISTEMA','ACTIVO','2025-11-26 23:37:20','SISTEMA','2025-11-26 23:37:20',NULL),(43,'MANTENIMIENTO','Rol creado desde el modal de registro','ACTIVO','2026-07-17 20:52:51','SISTEMA','2026-07-17 20:52:51',NULL),(44,'DISEÑADOR','Rol creado desde el modal de registro','ACTIVO','2026-07-17 21:13:25','SISTEMA','2026-07-17 21:13:25',NULL);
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
) ENGINE=InnoDB AUTO_INCREMENT=30 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tbl_ms_usuario`
--

LOCK TABLES `tbl_ms_usuario` WRITE;
/*!40000 ALTER TABLE `tbl_ms_usuario` DISABLE KEYS */;
INSERT INTO `tbl_ms_usuario` VALUES (1,'ADMIN','ADMINISTRADOR DEL SISTEMA','ACTIVO','$2b$10$KOIds/jUOwiHUMv0gVqFC.bRHcozW7ON1sbVNo0ldDNUFCfAdNyqq',1,'2026-07-18 20:09:19','2025-12-26','admin@rocamaya.com',0,NULL,0,NULL,NULL,1,NULL,NULL,0,NULL,'2025-11-26 23:37:20','SISTEMA','2026-07-18 20:09:19',NULL,NULL,NULL),(2,'DR.Denis','DENIS SANDOVAL','ACTIVO','Temp123!',2,NULL,'2025-12-26','dr.garcia@rocamaya.com',0,NULL,0,NULL,NULL,0,NULL,NULL,0,NULL,'2025-11-26 23:37:20','ADMIN','2025-11-28 14:47:16',NULL,NULL,NULL),(3,'ENF.ROSA','LIC. ROSA MARÍA HERNÁNDEZ','ACTIVO','Temp123!',3,NULL,'2025-12-26','enf.rosa@rocamaya.com',0,NULL,0,NULL,NULL,0,NULL,NULL,0,NULL,'2025-11-26 23:37:20','ADMIN','2025-11-26 23:37:20',NULL,NULL,NULL),(4,'RECEP.ANA','ANA LUCÍA GÓMEZ','ACTIVO','Temp123!',4,NULL,'2025-12-26','recepcion@rocamaya.com',0,NULL,0,NULL,NULL,0,NULL,NULL,0,NULL,'2025-11-26 23:37:20','ADMIN','2025-11-26 23:37:20',NULL,NULL,NULL),(5,'administrador','ADMINISTRADOR DEL SISTEMA','ACTIVO','$2b$10$2lGf2VHi/xXxoXtmFE0ACeU17ztJaApQoH25NSIehKC5BQpRaL6li',1,NULL,NULL,'eduar64.weebly.com@gmail.com',0,NULL,0,NULL,NULL,0,NULL,NULL,0,NULL,'2025-11-26 23:39:16',NULL,'2025-11-28 20:02:04',NULL,NULL,NULL),(6,'DR Victor Martinez','Victor Martinez Alvarado','ACTIVO','$2b$10$WCGbZMe/FEBzJ6GE1w684exdbuz8xk5cc8DVhadlzGHjlJ9kteobq',2,NULL,NULL,'dr.victor.martinez@gmail.com',0,NULL,0,NULL,NULL,0,NULL,NULL,0,NULL,'2025-11-28 15:08:14',NULL,'2025-11-28 15:17:20',NULL,NULL,NULL),(7,'DrFrancisco Amaya','Francisco Amaya','ACTIVO','$2b$10$U0yWp6hUfkAJB8qdfocgeepVsR1I01fUVWV4OLVl96Yg4ecpTEnjq',2,NULL,NULL,'dr.francisco.amaya@gmail.com',0,NULL,0,NULL,NULL,0,NULL,NULL,0,NULL,'2025-11-28 15:09:46',NULL,'2025-11-28 15:17:11',NULL,NULL,NULL),(8,'DRMoisésHenriquez','Moisés Henriquez','ACTIVO','$2b$10$5iZedLjMtuUBzBO9CnI5v.eR1xnR7nz7jS3egD2y/8yY.OGVd8qYi',2,NULL,NULL,'dr.moises.henriquez@gmail.com',0,NULL,0,NULL,NULL,0,NULL,NULL,0,NULL,'2025-11-28 15:12:01',NULL,'2026-07-17 20:29:17','SISTEMA',NULL,NULL),(9,'DRACelestePinto','Celeste Pinto','ACTIVO','$2b$10$HXrDf8doUKRSigk1Il6z.ezYa327SiUwnLvgZgVivqJQw5vxd5KM6',3,NULL,NULL,'dra.celeste.pinto@gmail.com',0,NULL,0,NULL,NULL,0,NULL,NULL,0,NULL,'2025-11-28 15:13:54',NULL,'2026-07-17 20:35:46','SISTEMA',NULL,NULL),(28,'Marpon','Marlon Enrique Martinez Ponce','ACTIVO','$2b$10$uYyyd8TlRxknlkrCrbHAwukVQBoIWRduATJ8macJiYQOGJcZr2J3S',43,NULL,NULL,'marlonmponce2002@gmail.com',0,NULL,0,NULL,NULL,0,NULL,NULL,0,NULL,'2026-07-17 20:52:53',NULL,'2026-07-17 20:52:53',NULL,NULL,NULL),(29,'Mapon22','gsfdjtehweteghf','ACTIVO','$2b$10$8IcK4CsoFFSEKgFgLfWA.ePWVGkpOFEbdyxrIDX14qLpT/LkA633S',44,NULL,NULL,'Idalgo@gmail.com',0,NULL,0,NULL,NULL,0,NULL,NULL,0,NULL,'2026-07-17 21:13:39',NULL,'2026-07-17 21:13:39',NULL,NULL,NULL);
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
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tbl_objetos`
--

LOCK TABLES `tbl_objetos` WRITE;
/*!40000 ALTER TABLE `tbl_objetos` DISABLE KEYS */;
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
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tbl_paciente`
--

LOCK TABLES `tbl_paciente` WRITE;
/*!40000 ALTER TABLE `tbl_paciente` DISABLE KEYS */;
INSERT INTO `tbl_paciente` VALUES (3,'Marlon Enrique','Martinez Ponce','2002-07-22','MASCULINO','scvdsfbrwgefas','50422345678','marlonmponce2002@gmail.com','DNI','0801198518414',NULL,'DIVORCIADO',NULL,NULL,NULL,NULL,'ACTIVO','2026-07-15 18:45:25',NULL,'2026-07-17 17:16:51','ADMIN','ADMIN');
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
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tbl_permisos`
--

LOCK TABLES `tbl_permisos` WRITE;
/*!40000 ALTER TABLE `tbl_permisos` DISABLE KEYS */;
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
) ENGINE=InnoDB AUTO_INCREMENT=25 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tbl_preclinica`
--

LOCK TABLES `tbl_preclinica` WRITE;
/*!40000 ALTER TABLE `tbl_preclinica` DISABLE KEYS */;
INSERT INTO `tbl_preclinica` (`ID_PRECLINICA`, `ID_CITA`, `ID_USUARIO_ENFERMERIA`, `FECHA_REGISTRO`, `TEMPERATURA`, `PRESION_SISTOLICA`, `PRESION_DIASTOLICA`, `FRECUENCIA_CARDIACA`, `FRECUENCIA_RESPIRATORIA`, `SATURACION_OXIGENO`, `PESO`, `TALLA`, `GLUCOSA`, `PERIMETRO_ABDOMINAL`, `OBSERVACIONES`, `ESTADO_GENERAL`, `SIGNOS_VITALES_JSON`, `USUARIO_CREACION`, `USUARIO_MODIFICACION`) VALUES (1,1,3,'2025-11-26 23:37:20',36.80,140,90,78,16,98.50,65.50,1.62,95.00,85.00,'PACIENTE EN BUEN ESTADO GENERAL. REFIERE CEFALEA LEVE. PRESIÓN ARTERIAL ELEVADA.','REGULAR','{\"temperatura\": 36.8, \"presion_arterial\": \"140/90\", \"saturacion_oxigeno\": 98.5, \"frecuencia_cardiaca\": 78}','ENF.ROSA','ENF.ROSA'),(2,2,1,'2025-11-27 00:52:15',67.00,45,45,55,45,43.00,34.00,2.00,67.00,76.00,NULL,'BUENO','{\"peso\": \"34\", \"talla\": \"2\", \"temperatura\": \"67\"}','SISTEMA',NULL),(3,3,1,'2025-11-27 00:54:55',40.00,56,76,78,56,67.00,87.00,1.80,67.00,76.00,NULL,'BUENO','{\"peso\": \"87\", \"talla\": \"1.80\", \"temperatura\": \"40\"}','SISTEMA',NULL),(4,4,1,'2025-11-27 01:11:12',36.00,57,56,56,67,45.00,3.00,1.80,76.00,66.00,NULL,'BUENO','{\"peso\": \"3\", \"talla\": \"1.80\", \"temperatura\": \"36\"}','SISTEMA',NULL),(5,5,1,'2025-11-27 01:19:42',36.00,78,56,79,56,56.00,2.00,1.80,56.00,76.00,NULL,'BUENO','{\"peso\": \"2\", \"talla\": \"1.80\", \"temperatura\": \"36\"}','SISTEMA',NULL),(6,6,1,'2025-11-27 01:22:51',36.00,78,56,45,56,56.00,3.00,1.80,45.00,67.00,NULL,'BUENO','{\"peso\": \"3\", \"talla\": \"1.80\", \"temperatura\": \"36\"}','SISTEMA',NULL),(7,7,1,'2025-11-27 01:25:27',36.00,76,45,45,45,67.00,2.00,1.80,56.00,56.00,NULL,'BUENO','{\"peso\": \"2\", \"talla\": \"1.80\", \"temperatura\": \"36\"}','SISTEMA',NULL),(8,8,1,'2025-11-27 01:29:09',36.00,56,56,46,78,56.00,3.00,1.80,67.00,56.00,NULL,'BUENO','{\"peso\": \"3\", \"talla\": \"1.80\", \"temperatura\": \"36\"}','SISTEMA',NULL),(9,9,1,'2025-11-27 01:44:53',36.00,45,45,57,45,45.00,4.00,1.50,45.00,56.00,NULL,'BUENO','{\"peso\": \"4\", \"talla\": \"1.5\", \"temperatura\": \"36\"}','SISTEMA',NULL),(10,10,1,'2025-11-27 02:04:36',36.00,45,34,45,45,45.00,3.00,1.80,45.00,45.00,NULL,'BUENO','{\"peso\": \"3\", \"talla\": \"1.80\", \"temperatura\": \"36\"}','SISTEMA',NULL),(11,11,1,'2025-11-27 02:46:51',35.00,89,56,76,45,56.00,34.00,2.00,56.00,56.00,NULL,'BUENO','{\"peso\": \"34\", \"talla\": \"2\", \"temperatura\": \"35\"}','SISTEMA',NULL),(12,12,1,'2025-11-27 12:34:39',35.00,78,45,45,45,56.00,2.00,1.80,56.00,56.00,NULL,'BUENO','{\"peso\": \"2\", \"talla\": \"1.80\", \"temperatura\": \"35\"}','SISTEMA',NULL),(13,13,1,'2025-11-27 14:11:26',35.00,86,45,56,56,56.00,3.00,1.80,45.00,76.00,NULL,'BUENO','{\"peso\": \"3\", \"talla\": \"1.80\", \"temperatura\": \"35\"}','SISTEMA',NULL),(14,14,1,'2025-11-27 14:17:50',35.00,67,56,56,56,67.00,3.00,1.80,56.00,56.00,NULL,'BUENO','{\"peso\": \"3\", \"talla\": \"1.80\", \"temperatura\": \"35\"}','SISTEMA',NULL),(15,15,1,'2025-11-27 14:22:34',36.00,56,67,45,45,63.00,3.00,1.80,56.00,67.00,NULL,'BUENO','{\"peso\": \"3\", \"talla\": \"1.80\", \"temperatura\": \"36\"}','SISTEMA',NULL),(16,16,1,'2025-11-27 14:28:46',35.00,45,67,45,56,45.00,67.00,1.80,67.00,67.00,NULL,'BUENO','{\"peso\": \"67\", \"talla\": \"1.80\", \"temperatura\": \"35\"}','SISTEMA',NULL),(17,17,1,'2025-11-27 14:36:50',36.00,56,56,45,56,67.00,3.00,1.80,67.00,56.00,NULL,'BUENO','{\"peso\": \"3\", \"talla\": \"1.80\", \"temperatura\": \"36\"}','SISTEMA',NULL),(18,18,1,'2025-11-27 15:41:22',36.00,56,56,65,34,56.00,3.00,1.80,45.00,56.00,NULL,'BUENO','{\"peso\": \"3\", \"talla\": \"1.80\", \"temperatura\": \"36\"}','SISTEMA',NULL),(19,19,1,'2025-11-27 16:06:22',35.00,45,56,45,34,45.00,3.00,1.80,45.00,67.00,NULL,'BUENO','{\"peso\": \"3\", \"talla\": \"1.80\", \"temperatura\": \"35\"}','SISTEMA',NULL),(20,20,1,'2025-11-27 16:24:48',40.00,45,45,66,56,45.00,2.00,1.80,56.00,56.00,NULL,'BUENO','{\"peso\": \"2\", \"talla\": \"1.80\", \"temperatura\": \"40\"}','SISTEMA',NULL),(21,21,1,'2025-11-27 16:26:39',36.00,56,45,56,56,45.00,2.00,2.00,56.00,56.00,NULL,'BUENO','{\"peso\": \"2\", \"talla\": \"2\", \"temperatura\": \"36\"}','SISTEMA',NULL),(22,22,1,'2025-11-27 17:20:00',36.00,45,45,56,56,56.00,3.00,1.60,56.00,56.00,NULL,'BUENO','{\"peso\": \"3\", \"talla\": \"1.6\", \"temperatura\": \"36\"}','SISTEMA',NULL),(23,23,1,'2025-11-27 19:31:50',35.00,56,56,45,45,45.00,2.00,1.60,56.00,56.00,NULL,'BUENO','{\"peso\": \"2\", \"talla\": \"1.60\", \"temperatura\": \"35\"}','SISTEMA',NULL),(24,24,1,'2025-11-28 14:32:26',35.00,56,78,56,54,56.00,3.00,1.50,45.00,56.00,NULL,'REGULAR','{\"peso\": \"3\", \"talla\": \"1.50\", \"temperatura\": \"35\"}','SISTEMA',NULL);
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
